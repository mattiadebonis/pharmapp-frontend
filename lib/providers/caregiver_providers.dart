import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/models.dart';

// ---------------------------------------------------------------------------
// Caregiver Relations
// ---------------------------------------------------------------------------

/// Provider for caregiver relations list.
final caregiverRelationsProvider = StateNotifierProvider<
    CaregiverRelationsNotifier, AsyncValue<List<CaregiverRelation>>>((ref) {
  return CaregiverRelationsNotifier(ref);
});

class CaregiverRelationsNotifier
    extends StateNotifier<AsyncValue<List<CaregiverRelation>>> {
  // ignore: unused_field — will be used when API endpoint is ready
  final Ref _ref;

  CaregiverRelationsNotifier(this._ref) : super(const AsyncValue.loading());

  Future<void> load(List<dynamic> data) async {
    state = AsyncValue.data(
      data
          .map((e) =>
              CaregiverRelation.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Future<void> refresh() async {
    // The API doesn't have a dedicated caregivers list endpoint yet,
    // so we'll rely on bootstrap data for now.
    // ignore: no-op refresh placeholder
  }

  /// Revoke a caregiver relation by its [id].
  void revoke(String id) {
    final current = state.valueOrNull ?? [];
    state = AsyncValue.data(
      current
          .map((r) => r.id == id
              ? r.copyWith(status: CaregiverStatus.revoked)
              : r)
          .toList(),
    );
  }

  /// Add a newly created relation (e.g. after generating an invite).
  void add(CaregiverRelation relation) {
    final current = state.valueOrNull ?? [];
    state = AsyncValue.data([...current, relation]);
  }
}

// ---------------------------------------------------------------------------
// Pending Changes from Caregivers
// ---------------------------------------------------------------------------

/// Provider for pending changes submitted by caregivers.
final pendingChangesProvider =
    StateProvider<List<Map<String, dynamic>>>((ref) => []);
