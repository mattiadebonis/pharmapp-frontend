import 'dart:async';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Monitors network connectivity and exposes a stream + current state.
class ConnectivityMonitor {
  final Connectivity _connectivity = Connectivity();

  late final StreamController<bool> _controller;
  late final StreamSubscription<List<ConnectivityResult>> _subscription;
  bool _isOnline = true;

  ConnectivityMonitor() {
    _controller = StreamController<bool>.broadcast();
    _subscription = _connectivity.onConnectivityChanged.listen(_onChanged);
    // Check initial state
    _checkInitial();
  }

  bool get isOnline => _isOnline;
  Stream<bool> get onlineStream => _controller.stream;

  void _onChanged(List<ConnectivityResult> results) {
    final online = results.any((r) => r != ConnectivityResult.none);
    if (online != _isOnline) {
      _isOnline = online;
      _controller.add(online);
    }
  }

  Future<void> _checkInitial() async {
    final results = await _connectivity.checkConnectivity();
    _onChanged(results);
  }

  void dispose() {
    _subscription.cancel();
    _controller.close();
  }
}

/// Global provider for connectivity state.
final connectivityMonitorProvider = Provider<ConnectivityMonitor>((ref) {
  final monitor = ConnectivityMonitor();
  ref.onDispose(monitor.dispose);
  return monitor;
});

/// Stream provider for reactive connectivity status in widgets.
final isOnlineProvider = StreamProvider<bool>((ref) {
  final monitor = ref.watch(connectivityMonitorProvider);
  return monitor.onlineStream;
});
