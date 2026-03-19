import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';

import '../../models/models.dart';
import '../../providers/providers.dart';
import '../../theme/app_theme.dart';

// ---------------------------------------------------------------------------
// Cabinet View
// ---------------------------------------------------------------------------

class CabinetView extends ConsumerStatefulWidget {
  const CabinetView({super.key});

  @override
  ConsumerState<CabinetView> createState() => _CabinetViewState();
}

class _CabinetViewState extends ConsumerState<CabinetView> {
  _CabinetFilter _activeFilter = _CabinetFilter.tutti;

  @override
  Widget build(BuildContext context) {
    final activeProfileId = ref.watch(activeProfileIdProvider);
    final profilesAsync = ref.watch(profilesProvider);
    final medicationsAsync = ref.watch(medicationsProvider);
    final profiles = profilesAsync.valueOrNull ?? [];
    final allMeds = medicationsAsync.valueOrNull ?? [];

    // Filter medications for active profile, not archived
    final profileMeds = allMeds
        .where((m) => m.profileId == activeProfileId && !m.isArchived)
        .toList();

    // Apply category filter
    final filteredMeds = _applyFilter(profileMeds, _activeFilter);

    // Sort by urgency
    filteredMeds.sort((a, b) => _sortScore(a).compareTo(_sortScore(b)));

    // Group: active, paused, terminated (no supply and no schedule)
    final activeMeds =
        filteredMeds.where((m) => !m.isPaused).toList();
    final pausedMeds =
        filteredMeds.where((m) => m.isPaused).toList();

    // Summary counts
    final okCount =
        profileMeds.where((m) => !m.isPaused && _supplyStatus(m) == SupplyLevel.ok).length;
    final warningCount =
        profileMeds.where((m) => !m.isPaused && _supplyStatus(m) == SupplyLevel.warning).length;
    final criticalCount =
        profileMeds.where((m) => !m.isPaused && _supplyStatus(m) == SupplyLevel.critical).length;
    final pausedCount = profileMeds.where((m) => m.isPaused).length;

    final theme = Theme.of(context).textTheme;

    return Scaffold(
      backgroundColor: AppColors.cream,
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          context.push('/search');
        },
        child: const Icon(Icons.add),
      ),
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
              child: Padding(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.lg,
                  AppSpacing.lg,
                  AppSpacing.lg,
                  AppSpacing.sm,
                ),
                child: Text(
                  'Armadietto',
                  style: theme.displayMedium,
                ),
              ),
            ),

            // 3. Summary row
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.lg,
                  vertical: AppSpacing.xs,
                ),
                child: Wrap(
                  spacing: AppSpacing.sm,
                  runSpacing: AppSpacing.xs,
                  children: [
                    if (okCount > 0)
                      _StatusChip(
                        label: '$okCount ok',
                        color: AppColors.supplyOk,
                      ),
                    if (warningCount > 0)
                      _StatusChip(
                        label: '$warningCount in esaur.',
                        color: AppColors.supplyWarn,
                      ),
                    if (criticalCount > 0)
                      _StatusChip(
                        label: '$criticalCount critici',
                        color: AppColors.supplyCritical,
                      ),
                    if (pausedCount > 0)
                      _StatusChip(
                        label: '$pausedCount in pausa',
                        color: AppColors.muted,
                      ),
                  ],
                ),
              ),
            ),

            // 4. Filter chips
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.lg,
                  vertical: AppSpacing.sm,
                ),
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: _CabinetFilter.values.map((filter) {
                      final isSelected = filter == _activeFilter;
                      return Padding(
                        padding:
                            const EdgeInsets.only(right: AppSpacing.sm),
                        child: FilterChip(
                          selected: isSelected,
                          label: Text(filter.label),
                          onSelected: (_) {
                            setState(() => _activeFilter = filter);
                          },
                          selectedColor:
                              AppColors.teal.withValues(alpha: 0.12),
                          checkmarkColor: AppColors.teal,
                          side: BorderSide(
                            color: isSelected
                                ? AppColors.teal
                                : AppColors.border,
                            width: isSelected ? 1.5 : 0.5,
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ),
              ),
            ),

            // 5. Active medications section
            if (activeMeds.isNotEmpty) ...[
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(
                    AppSpacing.lg,
                    AppSpacing.lg,
                    AppSpacing.lg,
                    AppSpacing.sm,
                  ),
                  child: Text(
                    'Farmaci attivi',
                    style: theme.titleSmall?.copyWith(
                      color: AppColors.muted,
                    ),
                  ),
                ),
              ),
              SliverToBoxAdapter(
                child: Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
                  child: Card(
                    child: SlidableAutoCloseBehavior(
                      child: Column(
                        children: activeMeds.asMap().entries.map((entry) {
                          final index = entry.key;
                          final med = entry.value;
                          return Column(
                            children: [
                              _MedicationRow(
                                medication: med,
                                onTap: () =>
                                    context.push('/medication/${med.id}'),
                                onPause: () {
                                  // TODO: pause medication
                                },
                                onDelete: () {
                                  // TODO: delete medication
                                },
                              ),
                              if (index < activeMeds.length - 1)
                                const Divider(
                                  indent: 56,
                                  endIndent: AppSpacing.lg,
                                ),
                            ],
                          );
                        }).toList(),
                      ),
                    ),
                  ),
                ),
              ),
            ],

            // 6. Paused medications section
            if (pausedMeds.isNotEmpty) ...[
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(
                    AppSpacing.lg,
                    AppSpacing.xl,
                    AppSpacing.lg,
                    AppSpacing.sm,
                  ),
                  child: Text(
                    'In pausa',
                    style: theme.titleSmall?.copyWith(
                      color: AppColors.muted,
                    ),
                  ),
                ),
              ),
              SliverToBoxAdapter(
                child: Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
                  child: Card(
                    child: SlidableAutoCloseBehavior(
                      child: Column(
                        children: pausedMeds.asMap().entries.map((entry) {
                          final index = entry.key;
                          final med = entry.value;
                          return Column(
                            children: [
                              _MedicationRow(
                                medication: med,
                                onTap: () =>
                                    context.push('/medication/${med.id}'),
                                onPause: () {
                                  // TODO: resume medication
                                },
                                onDelete: () {
                                  // TODO: delete medication
                                },
                              ),
                              if (index < pausedMeds.length - 1)
                                const Divider(
                                  indent: 56,
                                  endIndent: AppSpacing.lg,
                                ),
                            ],
                          );
                        }).toList(),
                      ),
                    ),
                  ),
                ),
              ),
            ],

            // Empty state
            if (filteredMeds.isEmpty)
              SliverFillRemaining(
                hasScrollBody: false,
                child: _EmptyCabinetState(
                  isFiltered: _activeFilter != _CabinetFilter.tutti,
                ),
              ),

            // Bottom spacing for FAB
            const SliverToBoxAdapter(
              child: Gap(80),
            ),
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Filter enum
// ---------------------------------------------------------------------------

enum _CabinetFilter {
  tutti('Tutti'),
  farmaci('Farmaci'),
  integratori('Integratori'),
  otc('OTC');

  final String label;
  const _CabinetFilter(this.label);
}

List<Medication> _applyFilter(
    List<Medication> meds, _CabinetFilter filter) {
  switch (filter) {
    case _CabinetFilter.tutti:
      return List.from(meds);
    case _CabinetFilter.farmaci:
      return meds
          .where((m) => m.category == MedicationCategory.farmaco)
          .toList();
    case _CabinetFilter.integratori:
      return meds
          .where((m) => m.category == MedicationCategory.integratore)
          .toList();
    case _CabinetFilter.otc:
      return meds
          .where((m) => m.category == MedicationCategory.otc)
          .toList();
  }
}

// ---------------------------------------------------------------------------
// Sorting
// ---------------------------------------------------------------------------

int _sortScore(Medication med) {
  if (med.isPaused) return 999999;
  final dailyRate = _dailyPillsRate(med);
  final daysLeft =
      med.supply?.estimatedDaysRemaining(dailyRate) ?? 9999;
  final supplyScore = daysLeft * 1000;
  final categoryScore =
      (med.category == MedicationCategory.otc ||
              med.category == MedicationCategory.integratore)
          ? 500
          : 0;
  return supplyScore + categoryScore;
}

double _dailyPillsRate(Medication med) {
  if (med.schedules.isEmpty) return 1.0;
  double total = 0;
  for (final s in med.schedules) {
    if (!s.isActive) continue;
    total += s.pillsPerDose * s.times.length;
  }
  return total > 0 ? total : 1.0;
}

SupplyLevel _supplyStatus(Medication med) {
  if (med.supply == null) return SupplyLevel.ok;
  final dailyRate = _dailyPillsRate(med);
  return med.supply!.level(dailyRate);
}

// ---------------------------------------------------------------------------
// Days remaining color
// ---------------------------------------------------------------------------

Color _daysColor(int days) {
  if (days >= 15) return const Color(0xFF0F6E56);
  if (days >= 7) return const Color(0xFF854F0B);
  return const Color(0xFFA32D2D);
}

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

// ---------------------------------------------------------------------------
// Status Chip
// ---------------------------------------------------------------------------

class _StatusChip extends StatelessWidget {
  final String label;
  final Color color;

  const _StatusChip({required this.label, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.sm + 2,
        vertical: AppSpacing.xs,
      ),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(AppRadius.chip),
      ),
      child: Text(
        label,
        style: Theme.of(context).textTheme.labelSmall?.copyWith(
              color: color,
              fontWeight: FontWeight.w600,
            ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Profile Switcher Bar (shared with TodayView - could be extracted later)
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
// Medication Row (with Slidable)
// ---------------------------------------------------------------------------

class _MedicationRow extends StatelessWidget {
  final Medication medication;
  final VoidCallback onTap;
  final VoidCallback onPause;
  final VoidCallback onDelete;

  const _MedicationRow({
    required this.medication,
    required this.onTap,
    required this.onPause,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).textTheme;
    final medColor = _parseMedColor(medication.color);
    final dailyRate = _dailyPillsRate(medication);
    final daysLeft =
        medication.supply?.estimatedDaysRemaining(dailyRate) ?? -1;
    final isPaused = medication.isPaused;

    // Days label and color
    String daysLabel;
    Color dotColor;
    if (isPaused) {
      daysLabel = 'In pausa';
      dotColor = const Color(0xFFC0BDB7);
    } else if (daysLeft < 0) {
      daysLabel = '';
      dotColor = medColor;
    } else {
      daysLabel = '$daysLeft giorn${daysLeft == 1 ? 'o' : 'i'}';
      dotColor = _daysColor(daysLeft);
    }

    // Category subtitle
    String categoryLabel;
    switch (medication.category) {
      case MedicationCategory.farmaco:
        categoryLabel = 'Farmaco';
      case MedicationCategory.otc:
        categoryLabel = 'OTC';
      case MedicationCategory.integratore:
        categoryLabel = 'Integratore';
    }

    return Slidable(
      key: ValueKey(medication.id),
      endActionPane: ActionPane(
        motion: const BehindMotion(),
        extentRatio: 0.4,
        children: [
          SlidableAction(
            onPressed: (_) => onPause(),
            backgroundColor: AppColors.supplyWarn,
            foregroundColor: Colors.white,
            icon: isPaused ? Icons.play_arrow : Icons.pause,
            label: isPaused ? 'Riprendi' : 'Pausa',
          ),
          SlidableAction(
            onPressed: (_) => onDelete(),
            backgroundColor: AppColors.supplyCritical,
            foregroundColor: Colors.white,
            icon: Icons.delete_outline,
            label: 'Elimina',
          ),
        ],
      ),
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.lg,
            vertical: AppSpacing.md,
          ),
          child: Row(
            children: [
              // Colored dot
              Container(
                width: 10,
                height: 10,
                decoration: BoxDecoration(
                  color: dotColor,
                  shape: BoxShape.circle,
                ),
              ),
              const Gap(AppSpacing.md),
              // Name + category
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      medication.name,
                      style: theme.titleSmall?.copyWith(
                        color: isPaused ? AppColors.muted : AppColors.ink,
                      ),
                    ),
                    const Gap(2),
                    Row(
                      children: [
                        Text(
                          categoryLabel,
                          style: theme.bodySmall,
                        ),
                        if (medication.principle != null &&
                            medication.principle!.isNotEmpty) ...[
                          Text(
                            ' \u00B7 ',
                            style: theme.bodySmall,
                          ),
                          Expanded(
                            child: Text(
                              medication.principle!,
                              style: theme.bodySmall,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ],
                    ),
                  ],
                ),
              ),
              // Days remaining
              if (daysLabel.isNotEmpty)
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.sm,
                    vertical: AppSpacing.xs,
                  ),
                  decoration: BoxDecoration(
                    color: dotColor.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(AppRadius.chip),
                  ),
                  child: Text(
                    daysLabel,
                    style: theme.labelSmall?.copyWith(
                      color: dotColor,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              const Gap(AppSpacing.xs),
              Icon(
                Icons.chevron_right,
                size: 18,
                color: AppColors.muted.withValues(alpha: 0.5),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Empty State
// ---------------------------------------------------------------------------

class _EmptyCabinetState extends StatelessWidget {
  final bool isFiltered;

  const _EmptyCabinetState({this.isFiltered = false});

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
              child: Icon(
                isFiltered ? Icons.filter_alt_off : Icons.medication_outlined,
                size: 36,
                color: AppColors.teal,
              ),
            ),
            const Gap(AppSpacing.lg),
            Text(
              isFiltered
                  ? 'Nessun farmaco in questa categoria'
                  : 'Il tuo armadietto e vuoto',
              style: theme.titleMedium,
              textAlign: TextAlign.center,
            ),
            const Gap(AppSpacing.sm),
            Text(
              isFiltered
                  ? 'Prova a selezionare un filtro diverso.'
                  : 'Aggiungi il tuo primo farmaco per tenere traccia delle scorte.',
              style: theme.bodyMedium?.copyWith(color: AppColors.muted),
              textAlign: TextAlign.center,
            ),
            if (!isFiltered) ...[
              const Gap(AppSpacing.xl),
              ElevatedButton.icon(
                onPressed: () {
                  context.push('/setup');
                },
                icon: const Icon(Icons.add, size: 18),
                label: const Text('Aggiungi farmaco'),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
