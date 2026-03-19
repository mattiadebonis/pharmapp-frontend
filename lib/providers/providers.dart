import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/models.dart';
import '../services/api_client.dart';

// ---------------------------------------------------------------------------
// API Client
// ---------------------------------------------------------------------------

final apiClientProvider = Provider<ApiClient>((ref) {
  // TODO: Read from config / env
  return ApiClient(baseUrl: 'http://localhost:8000');
});

// ---------------------------------------------------------------------------
// Active Profile
// ---------------------------------------------------------------------------

final activeProfileIdProvider = StateProvider<String?>((ref) => null);

// ---------------------------------------------------------------------------
// Profiles
// ---------------------------------------------------------------------------

final profilesProvider =
    StateNotifierProvider<ProfilesNotifier, AsyncValue<List<Profile>>>((ref) {
  return ProfilesNotifier(ref);
});

class ProfilesNotifier extends StateNotifier<AsyncValue<List<Profile>>> {
  final Ref _ref;

  ProfilesNotifier(this._ref) : super(const AsyncValue.loading());

  Future<void> load(List<dynamic> data) async {
    state = AsyncValue.data(
      data
          .map((e) => Profile.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Future<void> refresh() async {
    try {
      final api = _ref.read(apiClientProvider);
      final data = await api.getProfiles();
      await load(data);
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }
}

// ---------------------------------------------------------------------------
// Medications
// ---------------------------------------------------------------------------

final medicationsProvider =
    StateNotifierProvider<MedicationsNotifier, AsyncValue<List<Medication>>>(
        (ref) {
  return MedicationsNotifier(ref);
});

class MedicationsNotifier
    extends StateNotifier<AsyncValue<List<Medication>>> {
  final Ref _ref;

  MedicationsNotifier(this._ref) : super(const AsyncValue.loading());

  Future<void> load(List<dynamic> data) async {
    state = AsyncValue.data(
      data
          .map((e) => Medication.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Future<void> refresh() async {
    try {
      final api = _ref.read(apiClientProvider);
      final data = await api.getMedications();
      await load(data);
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }
}

// ---------------------------------------------------------------------------
// Doctors
// ---------------------------------------------------------------------------

final doctorsProvider =
    StateNotifierProvider<DoctorsNotifier, AsyncValue<List<Doctor>>>((ref) {
  return DoctorsNotifier(ref);
});

class DoctorsNotifier extends StateNotifier<AsyncValue<List<Doctor>>> {
  DoctorsNotifier(Ref ref) : super(const AsyncValue.loading());

  Future<void> load(List<dynamic> data) async {
    state = AsyncValue.data(
      data
          .map((e) => Doctor.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }
}

// ---------------------------------------------------------------------------
// Dose Events
// ---------------------------------------------------------------------------

final doseEventsProvider =
    StateNotifierProvider<DoseEventsNotifier, AsyncValue<List<DoseEvent>>>(
        (ref) {
  return DoseEventsNotifier(ref);
});

class DoseEventsNotifier
    extends StateNotifier<AsyncValue<List<DoseEvent>>> {
  DoseEventsNotifier(Ref ref) : super(const AsyncValue.loading());

  Future<void> load(List<dynamic> data) async {
    state = AsyncValue.data(
      data
          .map((e) => DoseEvent.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }
}

// ---------------------------------------------------------------------------
// Settings
// ---------------------------------------------------------------------------

final userSettingsProvider = StateProvider<UserSettings?>((ref) => null);

// ---------------------------------------------------------------------------
// Bootstrap (loads everything at startup)
// ---------------------------------------------------------------------------

final bootstrapProvider = FutureProvider<void>((ref) async {
  final api = ref.read(apiClientProvider);
  final data = await api.getBootstrap();

  ref.read(profilesProvider.notifier).load(data['profiles'] ?? []);
  ref.read(medicationsProvider.notifier).load(data['medications'] ?? []);
  ref.read(doctorsProvider.notifier).load(data['doctors'] ?? []);
  ref.read(doseEventsProvider.notifier).load(data['dose_events'] ?? []);

  if (data['settings'] != null) {
    ref.read(userSettingsProvider.notifier).state =
        UserSettings.fromJson(data['settings']);
  }

  // Set active profile to the "own" profile
  final profiles = ref.read(profilesProvider).valueOrNull ?? [];
  final ownProfile =
      profiles.where((p) => p.profileType == ProfileType.own).firstOrNull;
  if (ownProfile != null) {
    ref.read(activeProfileIdProvider.notifier).state = ownProfile.id;
  }
});

// ---------------------------------------------------------------------------
// Computed: Today View Data
// ---------------------------------------------------------------------------

final todayMedicationsProvider = Provider<List<Medication>>((ref) {
  final activeProfileId = ref.watch(activeProfileIdProvider);
  final meds = ref.watch(medicationsProvider).valueOrNull ?? [];
  if (activeProfileId == null) return [];
  return meds
      .where((m) =>
          m.profileId == activeProfileId && !m.isPaused && !m.isArchived)
      .toList();
});
