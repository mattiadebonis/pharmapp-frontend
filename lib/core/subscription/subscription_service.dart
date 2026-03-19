import 'package:flutter_riverpod/flutter_riverpod.dart';

// ---------------------------------------------------------------------------
// Subscription tiers
// ---------------------------------------------------------------------------

enum SubscriptionTier { free, pro, family }

/// Feature matrix for each tier.
class SubscriptionFeatures {
  static const Map<SubscriptionTier, Set<Feature>> matrix = {
    SubscriptionTier.free: {
      Feature.basicTracking,
      Feature.threeProfiles,
      Feature.historyLast30Days,
      Feature.localNotifications,
    },
    SubscriptionTier.pro: {
      Feature.basicTracking,
      Feature.unlimitedProfiles,
      Feature.fullHistory,
      Feature.localNotifications,
      Feature.exportPdf,
      Feature.travelMode,
      Feature.nativeWidgets,
      Feature.caregiverPush,
    },
    SubscriptionTier.family: {
      Feature.basicTracking,
      Feature.unlimitedProfiles,
      Feature.fullHistory,
      Feature.localNotifications,
      Feature.exportPdf,
      Feature.travelMode,
      Feature.nativeWidgets,
      Feature.caregiverPush,
      Feature.familySharing,
      Feature.prioritySupport,
    },
  };
}

enum Feature {
  basicTracking,
  threeProfiles,
  unlimitedProfiles,
  historyLast30Days,
  fullHistory,
  localNotifications,
  exportPdf,
  travelMode,
  nativeWidgets,
  caregiverPush,
  familySharing,
  prioritySupport,
}

// ---------------------------------------------------------------------------
// Subscription state
// ---------------------------------------------------------------------------

class SubscriptionState {
  final SubscriptionTier tier;
  final DateTime? expiresAt;
  final bool isTrialActive;

  const SubscriptionState({
    this.tier = SubscriptionTier.free,
    this.expiresAt,
    this.isTrialActive = false,
  });

  bool get isActive => tier != SubscriptionTier.free;
  bool get isPro =>
      tier == SubscriptionTier.pro || tier == SubscriptionTier.family;
  bool get isFamily => tier == SubscriptionTier.family;

  bool hasFeature(Feature feature) {
    return SubscriptionFeatures.matrix[tier]?.contains(feature) ?? false;
  }

  SubscriptionState copyWith({
    SubscriptionTier? tier,
    DateTime? expiresAt,
    bool? isTrialActive,
  }) =>
      SubscriptionState(
        tier: tier ?? this.tier,
        expiresAt: expiresAt ?? this.expiresAt,
        isTrialActive: isTrialActive ?? this.isTrialActive,
      );
}

// ---------------------------------------------------------------------------
// Providers
// ---------------------------------------------------------------------------

/// Current subscription state.
final subscriptionProvider =
    StateNotifierProvider<SubscriptionNotifier, SubscriptionState>((ref) {
  return SubscriptionNotifier();
});

class SubscriptionNotifier extends StateNotifier<SubscriptionState> {
  SubscriptionNotifier() : super(const SubscriptionState());

  void updateTier(SubscriptionTier tier) {
    state = state.copyWith(tier: tier);
  }

  void startTrial() {
    state = state.copyWith(
      tier: SubscriptionTier.pro,
      isTrialActive: true,
      expiresAt: DateTime.now().add(const Duration(days: 7)),
    );
  }

  void restore(SubscriptionTier tier, DateTime expiresAt) {
    state = state.copyWith(
      tier: tier,
      expiresAt: expiresAt,
      isTrialActive: false,
    );
  }

  void reset() {
    state = const SubscriptionState();
  }
}

/// Convenience provider to check if a feature is available.
final hasFeatureProvider = Provider.family<bool, Feature>((ref, feature) {
  return ref.watch(subscriptionProvider).hasFeature(feature);
});
