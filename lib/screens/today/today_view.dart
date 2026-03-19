import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:gap/gap.dart';

import '../../models/models.dart';
import '../../providers/providers.dart';
import '../../theme/app_theme.dart';

// ---------------------------------------------------------------------------
// Today View
// ---------------------------------------------------------------------------

class TodayView extends ConsumerWidget {
  const TodayView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final activeProfileId = ref.watch(activeProfileIdProvider);
    final medications = ref.watch(todayMedicationsProvider);
    final profilesAsync = ref.watch(profilesProvider);
    final doseEventsAsync = ref.watch(doseEventsProvider);

    final profiles = profilesAsync.valueOrNull ?? [];
    final doseEvents = doseEventsAsync.valueOrNull ?? [];
    final activeProfile = profiles
        .where((p) => p.id == activeProfileId)
        .firstOrNull;
    final managedProfiles = profiles
        .where((p) => p.profileType != ProfileType.own)
        .toList();

    // Split medications: active tracking vs passive
    final activeMeds = medications
        .where((m) => m.trackingMode == TrackingMode.active)
        .toList();
    final passiveMeds = medications
        .where((m) => m.trackingMode == TrackingMode.passive)
        .toList();

    // Today's dose events for active profile
    final now = DateTime.now();
    final todayStart = DateTime(now.year, now.month, now.day);
    final todayEnd = todayStart.add(const Duration(days: 1));
    final todayEvents = doseEvents.where((e) =>
        e.profileId == activeProfileId &&
        e.dueAt.isAfter(todayStart) &&
        e.dueAt.isBefore(todayEnd)).toList();

    final completedDoses =
        todayEvents.where((e) => e.status == DoseEventStatus.taken).length;
    final totalDoses = todayEvents.isNotEmpty
        ? todayEvents.length
        : medications.length; // fallback

    // Alerts: prescriptions expiring soon, low stock
    final expiringPrescriptions = <_AlertInfo>[];
    final lowStockMeds = <_AlertInfo>[];
    for (final med in medications) {
      // Check prescription expiry
      for (final rx in med.prescriptions) {
        if (rx.expiryDate.isBefore(now.add(const Duration(days: 14)))) {
          expiringPrescriptions.add(_AlertInfo(
            medication: med,
            message: 'Ricetta in scadenza per ${med.name}',
            isUrgent: rx.expiryDate.isBefore(now.add(const Duration(days: 3))),
          ));
        }
      }
      // Check low stock
      if (med.supply != null) {
        final dailyRate = _dailyPillsRate(med);
        final daysLeft = med.supply!.estimatedDaysRemaining(dailyRate);
        if (daysLeft < 7) {
          lowStockMeds.add(_AlertInfo(
            medication: med,
            message: '${med.name}: $daysLeft giorni rimanenti',
            isUrgent: daysLeft < 3,
          ));
        }
      }
    }

    // Future doses (after current hour + 2h window)
    final futureThreshold = now.add(const Duration(hours: 2));
    final futureDoses = todayEvents
        .where((e) =>
            e.status == DoseEventStatus.pending &&
            e.dueAt.isAfter(futureThreshold))
        .toList()
      ..sort((a, b) => a.dueAt.compareTo(b.dueAt));

    return Scaffold(
      backgroundColor: AppColors.cream,
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            // 1. Profile Switcher Bar
            SliverToBoxAdapter(
              child: _ProfileSwitcherBar(
                profiles: profiles,
                activeProfileId: activeProfileId,
                onSelect: (id) {
                  ref.read(activeProfileIdProvider.notifier).state = id;
                },
              ),
            ),

            // 2. Header
            SliverToBoxAdapter(
              child: _TodayHeader(
                medicationCount: medications.length,
                profileName: activeProfile?.displayName,
              ),
            ),

            // 3. Dose Progress Bar
            if (totalDoses > 0)
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.lg,
                    vertical: AppSpacing.sm,
                  ),
                  child: _DoseProgressBar(
                    completed: completedDoses,
                    total: totalDoses,
                  ),
                ),
              ),

            // 4. Alert Banners
            if (expiringPrescriptions.isNotEmpty || lowStockMeds.isNotEmpty)
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.lg,
                    vertical: AppSpacing.sm,
                  ),
                  child: Column(
                    children: [
                      ...expiringPrescriptions.map((a) => _AlertBanner(
                            message: a.message,
                            icon: Icons.receipt_long,
                            isUrgent: a.isUrgent,
                          )),
                      ...lowStockMeds.map((a) => _AlertBanner(
                            message: a.message,
                            icon: Icons.inventory_2_outlined,
                            isUrgent: a.isUrgent,
                          )),
                    ],
                  ),
                ),
              ),

            // 5. Dependent profile doses (if any managed profiles)
            if (managedProfiles.isNotEmpty)
              ...managedProfiles.map((dep) {
                final depMeds = (ref.watch(medicationsProvider).valueOrNull ?? [])
                    .where((m) =>
                        m.profileId == dep.id && !m.isPaused && !m.isArchived)
                    .toList();
                if (depMeds.isEmpty) return const SliverToBoxAdapter(child: SizedBox.shrink());
                return SliverToBoxAdapter(
                  child: _MedicationSection(
                    title: 'Da fare per ${dep.displayName}',
                    icon: Icons.favorite_border,
                    medications: depMeds,
                    doseEvents: doseEvents
                        .where((e) =>
                            e.profileId == dep.id &&
                            e.dueAt.isAfter(todayStart) &&
                            e.dueAt.isBefore(todayEnd))
                        .toList(),
                  ),
                );
              }),

            // 6. "Le mie dosi" - Active tracking
            if (activeMeds.isNotEmpty)
              SliverToBoxAdapter(
                child: _MedicationSection(
                  title: 'Le mie dosi',
                  icon: Icons.check_circle_outline,
                  medications: activeMeds,
                  doseEvents: todayEvents,
                  isActiveTracking: true,
                ),
              ),

            // 6b. Passive tracking medications
            if (passiveMeds.isNotEmpty)
              SliverToBoxAdapter(
                child: _MedicationSection(
                  title: passiveMeds.isNotEmpty && activeMeds.isEmpty
                      ? 'Le mie dosi'
                      : 'Registrazione manuale',
                  icon: Icons.edit_note,
                  medications: passiveMeds,
                  doseEvents: todayEvents,
                  isActiveTracking: false,
                ),
              ),

            // 7. Future doses
            if (futureDoses.isNotEmpty)
              SliverToBoxAdapter(
                child: _FutureDosesSection(
                  futureDoses: futureDoses,
                  medications: medications,
                ),
              ),

            // 8. Family section
            if (managedProfiles.isNotEmpty)
              SliverToBoxAdapter(
                child: _FamilySection(
                  managedProfiles: managedProfiles,
                  allMedications:
                      ref.watch(medicationsProvider).valueOrNull ?? [],
                  doseEvents: doseEvents,
                ),
              ),

            // Empty state
            if (medications.isEmpty)
              SliverFillRemaining(
                hasScrollBody: false,
                child: _EmptyTodayState(),
              ),

            // Bottom spacing
            const SliverToBoxAdapter(
              child: Gap(AppSpacing.xxl),
            ),
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Helper: daily pills rate from schedules
// ---------------------------------------------------------------------------

double _dailyPillsRate(Medication med) {
  if (med.schedules.isEmpty) return 1.0;
  double total = 0;
  for (final s in med.schedules) {
    if (!s.isActive) continue;
    total += s.pillsPerDose * s.times.length;
  }
  return total > 0 ? total : 1.0;
}

// ---------------------------------------------------------------------------
// Alert Info helper
// ---------------------------------------------------------------------------

class _AlertInfo {
  final Medication medication;
  final String message;
  final bool isUrgent;

  _AlertInfo({
    required this.medication,
    required this.message,
    this.isUrgent = false,
  });
}

// ---------------------------------------------------------------------------
// Profile Switcher Bar
// ---------------------------------------------------------------------------

class _ProfileSwitcherBar extends StatelessWidget {
  final List<Profile> profiles;
  final String? activeProfileId;
  final ValueChanged<String> onSelect;

  const _ProfileSwitcherBar({
    required this.profiles,
    required this.activeProfileId,
    required this.onSelect,
  });

  @override
  Widget build(BuildContext context) {
    if (profiles.length <= 1) return const SizedBox.shrink();

    return Container(
      height: 56,
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: profiles.length,
        separatorBuilder: (_, i) => const Gap(AppSpacing.sm),
        itemBuilder: (context, index) {
          final profile = profiles[index];
          final isActive = profile.id == activeProfileId;
          return GestureDetector(
            onTap: () => onSelect(profile.id),
            child: Chip(
              avatar: CircleAvatar(
                radius: 12,
                backgroundColor: isActive
                    ? AppColors.teal
                    : AppColors.muted.withValues(alpha: 0.3),
                child: Text(
                  profile.displayName.isNotEmpty
                      ? profile.displayName[0].toUpperCase()
                      : '?',
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    color: isActive ? Colors.white : AppColors.ink,
                  ),
                ),
              ),
              label: Text(profile.displayName),
              backgroundColor:
                  isActive ? AppColors.teal.withValues(alpha: 0.1) : null,
              side: BorderSide(
                color: isActive ? AppColors.teal : AppColors.border,
                width: isActive ? 1.5 : 0.5,
              ),
            ),
          );
        },
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Today Header
// ---------------------------------------------------------------------------

class _TodayHeader extends StatelessWidget {
  final int medicationCount;
  final String? profileName;

  const _TodayHeader({required this.medicationCount, this.profileName});

  String _greeting() {
    final hour = DateTime.now().hour;
    if (hour < 12) return 'Buongiorno';
    if (hour < 18) return 'Buon pomeriggio';
    return 'Buonasera';
  }

  String _formattedDate() {
    final now = DateTime.now();
    final dayName = DateFormat('EEEE', 'it_IT').format(now);
    final day = now.day;
    final month = DateFormat('MMMM', 'it_IT').format(now);
    // Capitalize first letter
    final capitalizedDay =
        dayName[0].toUpperCase() + dayName.substring(1);
    return '$capitalizedDay $day $month';
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).textTheme;

    return Padding(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.lg,
        AppSpacing.lg,
        AppSpacing.lg,
        AppSpacing.sm,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            _formattedDate(),
            style: theme.bodyMedium?.copyWith(color: AppColors.muted),
          ),
          const Gap(AppSpacing.xs),
          Text(
            _greeting(),
            style: theme.displayMedium,
          ),
          const Gap(AppSpacing.xs),
          Text(
            '$medicationCount farmac${medicationCount == 1 ? 'o' : 'i'} oggi',
            style: theme.bodyLarge?.copyWith(color: AppColors.muted),
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Dose Progress Bar
// ---------------------------------------------------------------------------

class _DoseProgressBar extends StatelessWidget {
  final int completed;
  final int total;

  const _DoseProgressBar({required this.completed, required this.total});

  @override
  Widget build(BuildContext context) {
    final progress = total > 0 ? completed / total : 0.0;
    final theme = Theme.of(context).textTheme;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Progresso oggi',
                  style: theme.titleSmall,
                ),
                Text(
                  '$completed/$total',
                  style: theme.titleSmall?.copyWith(
                    color: completed == total && total > 0
                        ? AppColors.supplyOk
                        : AppColors.muted,
                  ),
                ),
              ],
            ),
            const Gap(AppSpacing.sm),
            ClipRRect(
              borderRadius: BorderRadius.circular(AppRadius.chip),
              child: LinearProgressIndicator(
                value: progress,
                minHeight: 8,
                backgroundColor: AppColors.border,
                valueColor: AlwaysStoppedAnimation<Color>(
                  completed == total && total > 0
                      ? AppColors.supplyOk
                      : AppColors.teal,
                ),
              ),
            ),
            if (completed == total && total > 0) ...[
              const Gap(AppSpacing.sm),
              Row(
                children: [
                  const Icon(
                    Icons.check_circle,
                    size: 16,
                    color: AppColors.supplyOk,
                  ),
                  const Gap(AppSpacing.xs),
                  Text(
                    'Tutte le dosi completate!',
                    style: theme.bodySmall?.copyWith(
                      color: AppColors.supplyOk,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Alert Banner
// ---------------------------------------------------------------------------

class _AlertBanner extends StatelessWidget {
  final String message;
  final IconData icon;
  final bool isUrgent;

  const _AlertBanner({
    required this.message,
    required this.icon,
    this.isUrgent = false,
  });

  @override
  Widget build(BuildContext context) {
    final color = isUrgent ? AppColors.supplyCritical : AppColors.supplyWarn;
    final bgColor = isUrgent
        ? AppColors.supplyCritical.withValues(alpha: 0.08)
        : AppColors.supplyWarn.withValues(alpha: 0.08);

    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.sm),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(AppSpacing.md),
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(AppRadius.button),
          border: Border.all(color: color.withValues(alpha: 0.3)),
        ),
        child: Row(
          children: [
            Icon(icon, size: 18, color: color),
            const Gap(AppSpacing.sm),
            Expanded(
              child: Text(
                message,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: color,
                      fontWeight: FontWeight.w500,
                    ),
              ),
            ),
            Icon(Icons.chevron_right, size: 18, color: color),
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Medication Section
// ---------------------------------------------------------------------------

class _MedicationSection extends StatelessWidget {
  final String title;
  final IconData icon;
  final List<Medication> medications;
  final List<DoseEvent> doseEvents;
  final bool isActiveTracking;

  const _MedicationSection({
    required this.title,
    required this.icon,
    required this.medications,
    required this.doseEvents,
    this.isActiveTracking = true,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).textTheme;

    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.lg,
        vertical: AppSpacing.sm,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, size: 18, color: AppColors.muted),
              const Gap(AppSpacing.sm),
              Text(
                title,
                style: theme.titleSmall?.copyWith(color: AppColors.muted),
              ),
            ],
          ),
          const Gap(AppSpacing.sm),
          ...medications.map((med) {
            // Find today's dose event for this medication
            final event = doseEvents
                .where((e) => e.medicationId == med.id)
                .firstOrNull;
            if (isActiveTracking) {
              return Padding(
                padding: const EdgeInsets.only(bottom: AppSpacing.sm),
                child: _ActiveDoseCard(medication: med, doseEvent: event),
              );
            } else {
              return Padding(
                padding: const EdgeInsets.only(bottom: AppSpacing.sm),
                child: _PassiveDoseCard(medication: med, doseEvent: event),
              );
            }
          }),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Active Dose Card
// ---------------------------------------------------------------------------

class _ActiveDoseCard extends StatelessWidget {
  final Medication medication;
  final DoseEvent? doseEvent;

  const _ActiveDoseCard({
    required this.medication,
    this.doseEvent,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).textTheme;
    final isTaken = doseEvent?.status == DoseEventStatus.taken;
    final isMissed = doseEvent?.status == DoseEventStatus.missed;
    final dueTime = doseEvent != null
        ? DateFormat('HH:mm').format(doseEvent!.dueAt)
        : null;
    final medColor = _parseMedColor(medication.color);

    return Card(
      child: InkWell(
        borderRadius: BorderRadius.circular(AppRadius.card),
        onTap: () {
          context.push('/medication/${medication.id}');
        },
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: Row(
            children: [
              // Colored indicator dot
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: isTaken
                      ? AppColors.supplyOk.withValues(alpha: 0.12)
                      : medColor.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(AppRadius.button),
                ),
                child: Icon(
                  isTaken
                      ? Icons.check_circle
                      : isMissed
                          ? Icons.cancel
                          : Icons.medication,
                  color: isTaken
                      ? AppColors.supplyOk
                      : isMissed
                          ? AppColors.supplyCritical
                          : medColor,
                  size: 22,
                ),
              ),
              const Gap(AppSpacing.md),
              // Info
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      medication.name,
                      style: theme.titleSmall?.copyWith(
                        decoration: isTaken
                            ? TextDecoration.lineThrough
                            : null,
                        color: isTaken ? AppColors.muted : AppColors.ink,
                      ),
                    ),
                    if (medication.principle != null) ...[
                      const Gap(2),
                      Text(
                        medication.principle!,
                        style: theme.bodySmall,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                    if (dueTime != null) ...[
                      const Gap(2),
                      Row(
                        children: [
                          Icon(
                            Icons.schedule,
                            size: 13,
                            color: isMissed
                                ? AppColors.supplyCritical
                                : AppColors.muted,
                          ),
                          const Gap(AppSpacing.xs),
                          Text(
                            dueTime,
                            style: theme.bodySmall?.copyWith(
                              color: isMissed
                                  ? AppColors.supplyCritical
                                  : null,
                            ),
                          ),
                          if (medication.schedules.isNotEmpty) ...[
                            const Gap(AppSpacing.sm),
                            Text(
                              '${medication.schedules.first.pillsPerDose.toStringAsFixed(medication.schedules.first.pillsPerDose.truncateToDouble() == medication.schedules.first.pillsPerDose ? 0 : 1)} cp',
                              style: theme.bodySmall,
                            ),
                          ],
                        ],
                      ),
                    ],
                  ],
                ),
              ),
              // Action button
              if (!isTaken)
                FilledButton.tonal(
                  onPressed: () {
                    // TODO: mark dose as taken
                  },
                  style: FilledButton.styleFrom(
                    backgroundColor: AppColors.teal.withValues(alpha: 0.1),
                    foregroundColor: AppColors.teal,
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.md,
                      vertical: AppSpacing.sm,
                    ),
                    minimumSize: Size.zero,
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  ),
                  child: const Text('Prendi'),
                )
              else
                Icon(
                  Icons.check_circle,
                  color: AppColors.supplyOk,
                  size: 28,
                ),
            ],
          ),
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Passive Dose Card
// ---------------------------------------------------------------------------

class _PassiveDoseCard extends StatelessWidget {
  final Medication medication;
  final DoseEvent? doseEvent;

  const _PassiveDoseCard({
    required this.medication,
    this.doseEvent,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).textTheme;
    final isTaken = doseEvent?.status == DoseEventStatus.taken;
    final medColor = _parseMedColor(medication.color);

    return Card(
      child: InkWell(
        borderRadius: BorderRadius.circular(AppRadius.card),
        onTap: () {
          context.push('/medication/${medication.id}');
        },
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.lg,
            vertical: AppSpacing.md,
          ),
          child: Row(
            children: [
              Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: medColor.withValues(alpha: 0.12),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.edit_note,
                  color: medColor,
                  size: 18,
                ),
              ),
              const Gap(AppSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      medication.name,
                      style: theme.titleSmall?.copyWith(
                        color: isTaken ? AppColors.muted : AppColors.ink,
                      ),
                    ),
                    Text(
                      'Registrazione manuale',
                      style: theme.bodySmall,
                    ),
                  ],
                ),
              ),
              OutlinedButton(
                onPressed: () {
                  // TODO: log dose manually
                },
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.md,
                    vertical: AppSpacing.sm,
                  ),
                  minimumSize: Size.zero,
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                ),
                child: const Text('Registra'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Future Doses Section
// ---------------------------------------------------------------------------

class _FutureDosesSection extends StatelessWidget {
  final List<DoseEvent> futureDoses;
  final List<Medication> medications;

  const _FutureDosesSection({
    required this.futureDoses,
    required this.medications,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).textTheme;

    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.lg,
        vertical: AppSpacing.sm,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.schedule, size: 18, color: AppColors.muted),
              const Gap(AppSpacing.sm),
              Text(
                'Piu tardi oggi',
                style: theme.titleSmall?.copyWith(color: AppColors.muted),
              ),
            ],
          ),
          const Gap(AppSpacing.sm),
          Card(
            child: Column(
              children: futureDoses.asMap().entries.map((entry) {
                final index = entry.key;
                final event = entry.value;
                final med = medications
                    .where((m) => m.id == event.medicationId)
                    .firstOrNull;
                final time = DateFormat('HH:mm').format(event.dueAt);
                final medColor = _parseMedColor(med?.color);

                return Column(
                  children: [
                    ListTile(
                      dense: true,
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: AppSpacing.lg,
                        vertical: 0,
                      ),
                      leading: Container(
                        width: 8,
                        height: 8,
                        decoration: BoxDecoration(
                          color: medColor,
                          shape: BoxShape.circle,
                        ),
                      ),
                      title: Text(
                        med?.name ?? 'Farmaco',
                        style: theme.bodyMedium,
                      ),
                      trailing: Text(
                        time,
                        style: theme.bodySmall,
                      ),
                    ),
                    if (index < futureDoses.length - 1)
                      const Divider(indent: AppSpacing.xl),
                  ],
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Family Section
// ---------------------------------------------------------------------------

class _FamilySection extends StatelessWidget {
  final List<Profile> managedProfiles;
  final List<Medication> allMedications;
  final List<DoseEvent> doseEvents;

  const _FamilySection({
    required this.managedProfiles,
    required this.allMedications,
    required this.doseEvents,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).textTheme;
    final now = DateTime.now();
    final todayStart = DateTime(now.year, now.month, now.day);
    final todayEnd = todayStart.add(const Duration(days: 1));

    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.lg,
        vertical: AppSpacing.sm,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'FAMIGLIA',
            style: theme.labelSmall?.copyWith(
              letterSpacing: 1.2,
              fontWeight: FontWeight.w600,
            ),
          ),
          const Gap(AppSpacing.sm),
          Card(
            child: Column(
              children: managedProfiles.asMap().entries.map((entry) {
                final index = entry.key;
                final profile = entry.value;
                final profileMeds = allMedications
                    .where((m) =>
                        m.profileId == profile.id &&
                        !m.isPaused &&
                        !m.isArchived)
                    .toList();
                final profileEvents = doseEvents
                    .where((e) =>
                        e.profileId == profile.id &&
                        e.dueAt.isAfter(todayStart) &&
                        e.dueAt.isBefore(todayEnd))
                    .toList();
                final completed = profileEvents
                    .where((e) => e.status == DoseEventStatus.taken)
                    .length;
                final total = profileEvents.isNotEmpty
                    ? profileEvents.length
                    : profileMeds.length;

                return Column(
                  children: [
                    ListTile(
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: AppSpacing.lg,
                        vertical: AppSpacing.xs,
                      ),
                      leading: CircleAvatar(
                        radius: 18,
                        backgroundColor:
                            AppColors.teal.withValues(alpha: 0.12),
                        child: Text(
                          profile.displayName.isNotEmpty
                              ? profile.displayName[0].toUpperCase()
                              : '?',
                          style: theme.titleSmall?.copyWith(
                            color: AppColors.teal,
                          ),
                        ),
                      ),
                      title: Text(
                        profile.displayName,
                        style: theme.titleSmall,
                      ),
                      subtitle: Text(
                        '${profileMeds.length} farmac${profileMeds.length == 1 ? 'o' : 'i'}',
                        style: theme.bodySmall,
                      ),
                      trailing: total > 0
                          ? _CompactProgress(
                              completed: completed, total: total)
                          : null,
                    ),
                    if (index < managedProfiles.length - 1)
                      const Divider(indent: AppSpacing.xl),
                  ],
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Compact Progress Indicator (for family section)
// ---------------------------------------------------------------------------

class _CompactProgress extends StatelessWidget {
  final int completed;
  final int total;

  const _CompactProgress({required this.completed, required this.total});

  @override
  Widget build(BuildContext context) {
    final allDone = completed == total && total > 0;
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.sm,
        vertical: AppSpacing.xs,
      ),
      decoration: BoxDecoration(
        color: allDone
            ? AppColors.supplyOk.withValues(alpha: 0.1)
            : AppColors.border.withValues(alpha: 0.5),
        borderRadius: BorderRadius.circular(AppRadius.chip),
      ),
      child: Text(
        allDone ? 'Tutto fatto' : '$completed/$total',
        style: Theme.of(context).textTheme.labelSmall?.copyWith(
              color: allDone ? AppColors.supplyOk : AppColors.muted,
              fontWeight: FontWeight.w600,
            ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Empty State
// ---------------------------------------------------------------------------

class _EmptyTodayState extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).textTheme;

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.xxl),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 72,
              height: 72,
              decoration: BoxDecoration(
                color: AppColors.teal.withValues(alpha: 0.1),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.medication_outlined,
                size: 36,
                color: AppColors.teal,
              ),
            ),
            const Gap(AppSpacing.lg),
            Text(
              'Nessun farmaco per oggi',
              style: theme.titleMedium,
            ),
            const Gap(AppSpacing.sm),
            Text(
              'Aggiungi il tuo primo farmaco per iniziare a monitorare le dosi.',
              style: theme.bodyMedium?.copyWith(color: AppColors.muted),
              textAlign: TextAlign.center,
            ),
            const Gap(AppSpacing.xl),
            ElevatedButton.icon(
              onPressed: () {
                // TODO: navigate to add medication
              },
              icon: const Icon(Icons.add, size: 18),
              label: const Text('Aggiungi farmaco'),
            ),
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Color helper
// ---------------------------------------------------------------------------

Color _parseMedColor(String? colorStr) {
  if (colorStr == null || colorStr.isEmpty) return AppColors.teal;
  try {
    final hex = colorStr.replaceFirst('#', '');
    if (hex.length == 6) {
      return Color(int.parse('FF$hex', radix: 16));
    }
    if (hex.length == 8) {
      return Color(int.parse(hex, radix: 16));
    }
  } catch (_) {}
  return AppColors.teal;
}
