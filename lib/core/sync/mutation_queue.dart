import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path_provider/path_provider.dart';
import 'package:uuid/uuid.dart';

/// A pending API mutation waiting to be flushed.
class PendingMutation {
  final String id;
  final String endpoint;
  final String method; // GET, POST, PUT, DELETE
  final Map<String, dynamic>? body;
  final String operationId; // dedup key
  final int retryCount;
  final DateTime createdAt;

  PendingMutation({
    required this.id,
    required this.endpoint,
    required this.method,
    this.body,
    required this.operationId,
    this.retryCount = 0,
    required this.createdAt,
  });

  PendingMutation copyWith({int? retryCount}) => PendingMutation(
        id: id,
        endpoint: endpoint,
        method: method,
        body: body,
        operationId: operationId,
        retryCount: retryCount ?? this.retryCount,
        createdAt: createdAt,
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'endpoint': endpoint,
        'method': method,
        'body': body,
        'operation_id': operationId,
        'retry_count': retryCount,
        'created_at': createdAt.toIso8601String(),
      };

  factory PendingMutation.fromJson(Map<String, dynamic> json) =>
      PendingMutation(
        id: json['id'] as String,
        endpoint: json['endpoint'] as String,
        method: json['method'] as String,
        body: json['body'] as Map<String, dynamic>?,
        operationId: json['operation_id'] as String,
        retryCount: json['retry_count'] as int? ?? 0,
        createdAt: DateTime.parse(json['created_at'] as String),
      );
}

/// FIFO queue of pending mutations, persisted to a local JSON file.
///
/// - Enqueue mutations optimistically (write to Drift first, then enqueue).
/// - Flush drains the queue in order, retrying up to [maxRetries].
/// - After [maxRetries] failures on a single mutation, the mutation is dropped
///   and a full bootstrap refresh is triggered (server wins).
class MutationQueue {
  static const int maxRetries = 5;
  static const String _fileName = 'pending_mutations.json';

  List<PendingMutation> _queue = [];
  File? _file;

  List<PendingMutation> get pending => List.unmodifiable(_queue);
  int get length => _queue.length;
  bool get isEmpty => _queue.isEmpty;
  bool get isNotEmpty => _queue.isNotEmpty;

  /// Load the queue from disk.
  Future<void> load() async {
    _file = await _getFile();
    if (await _file!.exists()) {
      try {
        final raw = await _file!.readAsString();
        final list = jsonDecode(raw) as List<dynamic>;
        _queue = list
            .map((e) =>
                PendingMutation.fromJson(e as Map<String, dynamic>))
            .toList();
      } catch (_) {
        _queue = [];
      }
    }
  }

  /// Enqueue a mutation. Deduplicates by [operationId].
  Future<void> enqueue(PendingMutation mutation) async {
    // Remove any existing mutation with the same operationId
    _queue.removeWhere((m) => m.operationId == mutation.operationId);
    _queue.add(mutation);
    await _persist();
  }

  /// Create and enqueue a new mutation.
  Future<void> add({
    required String endpoint,
    required String method,
    Map<String, dynamic>? body,
    String? operationId,
  }) async {
    final mutation = PendingMutation(
      id: const Uuid().v4(),
      endpoint: endpoint,
      method: method,
      body: body,
      operationId: operationId ?? const Uuid().v4(),
      createdAt: DateTime.now(),
    );
    await enqueue(mutation);
  }

  /// Remove the first mutation (after successful flush).
  Future<PendingMutation?> dequeue() async {
    if (_queue.isEmpty) return null;
    final mutation = _queue.removeAt(0);
    await _persist();
    return mutation;
  }

  /// Mark the front mutation as retried (increment count).
  Future<void> markRetried() async {
    if (_queue.isEmpty) return;
    _queue[0] = _queue[0].copyWith(retryCount: _queue[0].retryCount + 1);
    await _persist();
  }

  /// Drop the front mutation (max retries exceeded).
  Future<PendingMutation?> dropFront() async {
    if (_queue.isEmpty) return null;
    final dropped = _queue.removeAt(0);
    await _persist();
    return dropped;
  }

  /// Clear all pending mutations.
  Future<void> clear() async {
    _queue.clear();
    await _persist();
  }

  // ---- Persistence ----

  Future<void> _persist() async {
    _file ??= await _getFile();
    final json = jsonEncode(_queue.map((m) => m.toJson()).toList());
    await _file!.writeAsString(json);
  }

  Future<File> _getFile() async {
    final dir = await getApplicationDocumentsDirectory();
    return File('${dir.path}/$_fileName');
  }
}

/// Provider for the mutation queue singleton.
final mutationQueueProvider = Provider<MutationQueue>((ref) {
  return MutationQueue();
});
