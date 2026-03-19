import 'dart:async';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../models/models.dart';
import '../../providers/providers.dart';
import '../../services/api_client.dart';
import 'connectivity_monitor.dart';
import 'mutation_queue.dart';

/// Sync status exposed to the UI.
enum SyncStatus { idle, syncing, offline, error }

/// Orchestrates data synchronization between Drift (local) and the API.
///
/// Pattern:
/// 1. **Write**: optimistic write to Drift -> enqueue mutation in queue.
/// 2. **Flush**: when online, drain the queue FIFO. Each mutation is sent
///    to the API. On success -> dequeue. On failure -> retry (up to 5).
///    After 5 failures -> drop the mutation and trigger bootstrap refresh
///    (server wins).
/// 3. **Bootstrap**: GET /bootstrap -> clear Drift -> bulk insert all data.
///    Triggered on first launch, connectivity restore, or fatal sync error.
class SyncCoordinator {
  final Ref _ref;
  final MutationQueue _queue;
  final ConnectivityMonitor _connectivity;

  SyncStatus _status = SyncStatus.idle;
  SyncStatus get status => _status;

  StreamSubscription<bool>? _connectivitySub;
  bool _isFlushing = false;

  SyncCoordinator(this._ref, this._queue, this._connectivity);

  /// Initialize: load persisted queue, listen for connectivity changes.
  Future<void> init() async {
    await _queue.load();

    _connectivitySub = _connectivity.onlineStream.listen((online) {
      if (online && _queue.isNotEmpty) {
        flushQueue();
      }
      if (!online) {
        _status = SyncStatus.offline;
      }
    });

    // Set initial status
    _status = _connectivity.isOnline ? SyncStatus.idle : SyncStatus.offline;
  }

  /// Enqueue a mutation for later sync.
  Future<void> write({
    required String endpoint,
    required String method,
    Map<String, dynamic>? body,
    String? operationId,
  }) async {
    await _queue.add(
      endpoint: endpoint,
      method: method,
      body: body,
      operationId: operationId,
    );

    // If online, flush immediately
    if (_connectivity.isOnline) {
      await flushQueue();
    }
  }

  /// Drain the mutation queue, sending each to the API.
  Future<void> flushQueue() async {
    if (_isFlushing) return;
    if (!_connectivity.isOnline) return;

    _isFlushing = true;
    _status = SyncStatus.syncing;

    final api = _ref.read(apiClientProvider);

    try {
      while (_queue.isNotEmpty) {
        final mutation = _queue.pending.first;

        if (mutation.retryCount >= MutationQueue.maxRetries) {
          // Too many retries — drop and bootstrap
          await _queue.dropFront();
          debugPrint('[Sync] Dropped mutation after ${MutationQueue.maxRetries} '
              'retries: ${mutation.endpoint}. Triggering bootstrap.');
          await bootstrap();
          return;
        }

        try {
          await _executeMutation(api, mutation);
          await _queue.dequeue();
        } on DioException catch (e) {
          if (e.type == DioExceptionType.connectionError ||
              e.type == DioExceptionType.connectionTimeout) {
            // Lost connectivity mid-flush
            _status = SyncStatus.offline;
            _isFlushing = false;
            return;
          }

          final statusCode = e.response?.statusCode;
          if (statusCode != null && statusCode >= 400 && statusCode < 500) {
            // Client error (4xx) — won't fix itself on retry, drop it
            debugPrint('[Sync] Client error $statusCode on ${mutation.endpoint}. '
                'Dropping mutation.');
            await _queue.dropFront();
          } else {
            // Server error or other — retry
            await _queue.markRetried();
            _isFlushing = false;
            _status = SyncStatus.error;
            return;
          }
        }
      }

      _status = SyncStatus.idle;
    } finally {
      _isFlushing = false;
    }
  }

  /// Full bootstrap: fetch all data from server, replace local DB.
  Future<void> bootstrap() async {
    _status = SyncStatus.syncing;

    try {
      final api = _ref.read(apiClientProvider);
      final data = await api.getBootstrap();

      // Load data into Riverpod providers (later: also into Drift).
      _ref.read(profilesProvider.notifier).load(data['profiles'] ?? []);
      _ref.read(medicationsProvider.notifier).load(data['medications'] ?? []);
      _ref.read(doctorsProvider.notifier).load(data['doctors'] ?? []);
      _ref.read(doseEventsProvider.notifier).load(data['dose_events'] ?? []);

      if (data['settings'] != null) {
        _ref.read(userSettingsProvider.notifier).state =
            UserSettings.fromJson(data['settings']);
      }

      // Set active profile
      final profiles = _ref.read(profilesProvider).valueOrNull ?? [];
      final ownProfile =
          profiles.where((p) => p.profileType == ProfileType.own).firstOrNull;
      if (ownProfile != null) {
        _ref.read(activeProfileIdProvider.notifier).state = ownProfile.id;
      }

      // Clear the mutation queue (server wins)
      await _queue.clear();

      _status = SyncStatus.idle;
    } catch (e) {
      debugPrint('[Sync] Bootstrap failed: $e');
      _status = SyncStatus.error;
    }
  }

  /// Execute a single mutation against the API.
  Future<void> _executeMutation(ApiClient api, PendingMutation mutation) async {
    switch (mutation.method.toUpperCase()) {
      case 'POST':
        await api.rawPost(mutation.endpoint, mutation.body);
      case 'PUT':
        await api.rawPut(mutation.endpoint, mutation.body);
      case 'DELETE':
        await api.rawDelete(mutation.endpoint);
      default:
        debugPrint('[Sync] Unknown method: ${mutation.method}');
    }
  }

  void dispose() {
    _connectivitySub?.cancel();
  }
}

/// Provider for the SyncCoordinator.
final syncCoordinatorProvider = Provider<SyncCoordinator>((ref) {
  final queue = ref.read(mutationQueueProvider);
  final connectivity = ref.read(connectivityMonitorProvider);
  final coordinator = SyncCoordinator(ref, queue, connectivity);
  ref.onDispose(coordinator.dispose);
  return coordinator;
});

/// Provider to track sync status reactively.
final syncStatusProvider = StateProvider<SyncStatus>((ref) => SyncStatus.idle);
