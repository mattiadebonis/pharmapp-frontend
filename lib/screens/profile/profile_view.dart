import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';

import '../../models/models.dart';
import '../../providers/providers.dart';
import '../../theme/app_theme.dart';

// ---------------------------------------------------------------------------
// Profile View
// ---------------------------------------------------------------------------

class ProfileView extends ConsumerWidget {
  const ProfileView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final activeProfileId = ref.watch(activeProfileIdProvider);
    final profilesAsync = ref.watch(profilesProvider);
    final medicationsAsync = ref.watch(medicationsProvider);
    final doctorsAsync = ref.watch(doctorsProvider);
    final settings = ref.watch(userSettingsProvider);

    final profiles = profilesAsync.valueOrNull ?? [];
    final medications = medicationsAsync.valueOrNull ?? [];
    final doctors = doctorsAsync.valueOrNull ?? [];

    final activeProfile = profiles
        .where((p) => p.id == activeProfileId)
        .firstOrNull;

    final activeMedCount = medications
        .where((m) =>
            m.profileId == activeProfileId &&
            !m.isPaused &&
            !m.isArchived)
        .length;

    return Scaffold(
      backgroundColor: AppColors.cream,
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            // 1. Header with avatar
            SliverToBoxAdapter(
              child: _ProfileHeader(
                profile: activeProfile,
                activeMedCount: activeMedCount,
              ),
            ),

            // 2. Notifications section
            SliverToBoxAdapter(
              child: _SettingsSection(
                title: 'NOTIFICHE',
                children: [
                  _ToggleRow(
                    icon: Icons.notifications_outlined,
                    label: 'Promemoria dosi',
                    value: true, // TODO: bind to settings
                    onChanged: (val) {
                      // TODO: update setting
                    },
                  ),
                  const Divider(indent: 56),
                  _ToggleRow(
                    icon: Icons.inventory_2_outlined,
                    label: 'Avvisi scorte',
                    value: true, // TODO: bind to settings
                    onChanged: (val) {
                      // TODO: update setting
                    },
                  ),
                  const Divider(indent: 56),
                  _ThresholdRow(
                    currentDays: settings?.defaultRefillThreshold ?? 7,
                    onChanged: (val) {
                      // TODO: update threshold
                    },
                  ),
                ],
              ),
            ),

            // 3. Doctors section
            SliverToBoxAdapter(
              child: _SettingsSection(
                title: 'MEDICI PRESCRITTORI',
                children: [
                  if (doctors.isEmpty)
                    _EmptyDoctorsRow()
                  else
                    ...doctors.map((doctor) => _DoctorRow(doctor: doctor)),
                  _AddDoctorRow(),
                ],
              ),
            ),

            // 3b. Caregiver section
            SliverToBoxAdapter(
              child: _SettingsSection(
                title: 'CAREGIVER',
                children: [
                  _ActionRow(
                    icon: Icons.people_outline,
                    label: 'Gestisci caregiver',
                    onTap: () => context.push('/caregiver'),
                  ),
                ],
              ),
            ),

            // 4. Data & Privacy section
            SliverToBoxAdapter(
              child: _SettingsSection(
                title: 'DATI & PRIVACY',
                children: [
                  _ToggleRow(
                    icon: Icons.fingerprint,
                    label: 'Face ID / Touch ID',
                    value: false, // TODO: bind to biometrics setting
                    onChanged: (val) {
                      // TODO: toggle biometric lock
                    },
                  ),
                  const Divider(indent: 56),
                  _ActionRow(
                    icon: Icons.picture_as_pdf_outlined,
                    label: 'Esporta scheda farmaci (PDF)',
                    onTap: () => context.push('/export'),
                  ),
                ],
              ),
            ),

            // 5. Account section
            SliverToBoxAdapter(
              child: _SettingsSection(
                title: 'ACCOUNT',
                children: [
                  _InfoRow(
                    icon: Icons.info_outline,
                    label: 'Versione app',
                    value: '1.0.0',
                  ),
                  const Divider(indent: 56),
                  _ActionRow(
                    icon: Icons.logout,
                    label: 'Esci',
                    onTap: () {
                      _showSignOutDialog(context);
                    },
                  ),
                  const Divider(indent: 56),
                  _ActionRow(
                    icon: Icons.delete_forever_outlined,
                    label: 'Elimina tutti i dati',
                    isDestructive: true,
                    onTap: () {
                      _showDeleteDataDialog(context);
                    },
                  ),
                ],
              ),
            ),

            // Bottom spacing
            const SliverToBoxAdapter(
              child: Gap(AppSpacing.xxl * 2),
            ),
          ],
        ),
      ),
    );
  }

  void _showSignOutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Esci'),
        content: const Text(
          'Vuoi disconnetterti dal tuo account? I dati locali verranno mantenuti.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text('Annulla'),
          ),
          TextButton(
            onPressed: () {
              Navigator.of(ctx).pop();
              // TODO: sign out
            },
            child: Text(
              'Esci',
              style: TextStyle(color: AppColors.supplyCritical),
            ),
          ),
        ],
      ),
    );
  }

  void _showDeleteDataDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Elimina tutti i dati'),
        content: const Text(
          'Questa azione e irreversibile. Tutti i tuoi farmaci, dosi e impostazioni verranno eliminati permanentemente.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text('Annulla'),
          ),
          TextButton(
            onPressed: () {
              Navigator.of(ctx).pop();
              // TODO: delete all data
            },
            child: Text(
              'Elimina tutto',
              style: TextStyle(color: AppColors.supplyCritical),
            ),
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Profile Header
// ---------------------------------------------------------------------------

class _ProfileHeader extends StatelessWidget {
  final Profile? profile;
  final int activeMedCount;

  const _ProfileHeader({
    required this.profile,
    required this.activeMedCount,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).textTheme;
    final name = profile?.displayName ?? 'Utente';
    final initials = name.isNotEmpty ? name[0].toUpperCase() : '?';

    return Padding(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.lg,
        AppSpacing.xl,
        AppSpacing.lg,
        AppSpacing.lg,
      ),
      child: Column(
        children: [
          // Avatar circle
          CircleAvatar(
            radius: 40,
            backgroundColor: AppColors.teal.withValues(alpha: 0.12),
            child: Text(
              initials,
              style: theme.displayMedium?.copyWith(
                color: AppColors.teal,
              ),
            ),
          ),
          const Gap(AppSpacing.md),
          Text(
            name,
            style: theme.headlineMedium,
          ),
          const Gap(AppSpacing.xs),
          Text(
            'Paziente \u00B7 $activeMedCount farmac${activeMedCount == 1 ? 'o' : 'i'} attiv${activeMedCount == 1 ? 'o' : 'i'}',
            style: theme.bodyMedium?.copyWith(color: AppColors.muted),
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Settings Section
// ---------------------------------------------------------------------------

class _SettingsSection extends StatelessWidget {
  final String title;
  final List<Widget> children;

  const _SettingsSection({
    required this.title,
    required this.children,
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
          Padding(
            padding: const EdgeInsets.only(
              left: AppSpacing.xs,
              bottom: AppSpacing.sm,
            ),
            child: Text(
              title,
              style: theme.labelSmall?.copyWith(
                letterSpacing: 1.2,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          Card(
            child: Column(
              children: children,
            ),
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Toggle Row
// ---------------------------------------------------------------------------

class _ToggleRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool value;
  final ValueChanged<bool> onChanged;

  const _ToggleRow({
    required this.icon,
    required this.label,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).textTheme;

    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.lg,
        vertical: AppSpacing.xs,
      ),
      child: Row(
        children: [
          Icon(icon, size: 22, color: AppColors.muted),
          const Gap(AppSpacing.md),
          Expanded(
            child: Text(label, style: theme.bodyMedium),
          ),
          Switch.adaptive(
            value: value,
            onChanged: onChanged,
            activeTrackColor: AppColors.teal,
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Threshold Row
// ---------------------------------------------------------------------------

class _ThresholdRow extends StatelessWidget {
  final int currentDays;
  final ValueChanged<int> onChanged;

  const _ThresholdRow({
    required this.currentDays,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).textTheme;

    return InkWell(
      onTap: () {
        _showThresholdPicker(context);
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.lg,
          vertical: AppSpacing.md,
        ),
        child: Row(
          children: [
            const Icon(
              Icons.timer_outlined,
              size: 22,
              color: AppColors.muted,
            ),
            const Gap(AppSpacing.md),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Soglia avviso scorte', style: theme.bodyMedium),
                  Text(
                    '$currentDays giorni prima',
                    style: theme.bodySmall,
                  ),
                ],
              ),
            ),
            Icon(
              Icons.chevron_right,
              size: 20,
              color: AppColors.muted.withValues(alpha: 0.5),
            ),
          ],
        ),
      ),
    );
  }

  void _showThresholdPicker(BuildContext context) {
    showModalBottomSheet(
      context: context,
      builder: (ctx) {
        return SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Padding(
                padding: const EdgeInsets.all(AppSpacing.lg),
                child: Text(
                  'Soglia avviso scorte',
                  style: Theme.of(ctx).textTheme.titleMedium,
                ),
              ),
              ...[3, 5, 7, 10, 14].map(
                (days) => ListTile(
                  title: Text('$days giorni'),
                  trailing: days == currentDays
                      ? const Icon(Icons.check, color: AppColors.teal)
                      : null,
                  onTap: () {
                    onChanged(days);
                    Navigator.of(ctx).pop();
                  },
                ),
              ),
              const Gap(AppSpacing.sm),
            ],
          ),
        );
      },
    );
  }
}

// ---------------------------------------------------------------------------
// Doctor Row
// ---------------------------------------------------------------------------

class _DoctorRow extends StatelessWidget {
  final Doctor doctor;

  const _DoctorRow({required this.doctor});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).textTheme;
    final fullName = [doctor.name, doctor.surname]
        .where((s) => s != null && s.isNotEmpty)
        .join(' ');

    return InkWell(
      onTap: () {
        _showDoctorActions(context);
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.lg,
          vertical: AppSpacing.md,
        ),
        child: Row(
          children: [
            CircleAvatar(
              radius: 18,
              backgroundColor: AppColors.blue.withValues(alpha: 0.12),
              child: const Icon(
                Icons.medical_services_outlined,
                size: 18,
                color: AppColors.blue,
              ),
            ),
            const Gap(AppSpacing.md),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Dr. $fullName',
                    style: theme.titleSmall,
                  ),
                  if (doctor.specialization != null &&
                      doctor.specialization!.isNotEmpty)
                    Text(
                      doctor.specialization!,
                      style: theme.bodySmall,
                    ),
                ],
              ),
            ),
            // Quick contact actions
            if (doctor.phone != null && doctor.phone!.isNotEmpty)
              IconButton(
                icon: const Icon(Icons.phone_outlined, size: 20),
                color: AppColors.teal,
                onPressed: () {
                  // TODO: launch phone call
                },
                visualDensity: VisualDensity.compact,
              ),
            if (doctor.email != null && doctor.email!.isNotEmpty)
              IconButton(
                icon: const Icon(Icons.email_outlined, size: 20),
                color: AppColors.teal,
                onPressed: () {
                  // TODO: launch email
                },
                visualDensity: VisualDensity.compact,
              ),
          ],
        ),
      ),
    );
  }

  void _showDoctorActions(BuildContext context) {
    final fullName = [doctor.name, doctor.surname]
        .where((s) => s != null && s.isNotEmpty)
        .join(' ');

    showModalBottomSheet(
      context: context,
      builder: (ctx) {
        return SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Padding(
                padding: const EdgeInsets.all(AppSpacing.lg),
                child: Text(
                  'Dr. $fullName',
                  style: Theme.of(ctx).textTheme.titleMedium,
                ),
              ),
              if (doctor.phone != null && doctor.phone!.isNotEmpty)
                ListTile(
                  leading: const Icon(Icons.phone_outlined),
                  title: const Text('Chiama'),
                  subtitle: Text(doctor.phone!),
                  onTap: () {
                    Navigator.of(ctx).pop();
                    // TODO: launch phone
                  },
                ),
              if (doctor.email != null && doctor.email!.isNotEmpty)
                ListTile(
                  leading: const Icon(Icons.email_outlined),
                  title: const Text('Email'),
                  subtitle: Text(doctor.email!),
                  onTap: () {
                    Navigator.of(ctx).pop();
                    // TODO: launch email
                  },
                ),
              if (doctor.prescriptionMessageTemplate != null &&
                  doctor.prescriptionMessageTemplate!.isNotEmpty)
                ListTile(
                  leading: const Icon(Icons.message_outlined),
                  title: const Text('Richiedi ricetta'),
                  onTap: () {
                    Navigator.of(ctx).pop();
                    // TODO: send prescription request
                  },
                ),
              const Gap(AppSpacing.sm),
            ],
          ),
        );
      },
    );
  }
}

// ---------------------------------------------------------------------------
// Empty Doctors Row
// ---------------------------------------------------------------------------

class _EmptyDoctorsRow extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).textTheme;

    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.lg,
        vertical: AppSpacing.md,
      ),
      child: Row(
        children: [
          Icon(
            Icons.medical_services_outlined,
            size: 22,
            color: AppColors.muted.withValues(alpha: 0.5),
          ),
          const Gap(AppSpacing.md),
          Expanded(
            child: Text(
              'Nessun medico aggiunto',
              style: theme.bodyMedium?.copyWith(color: AppColors.muted),
            ),
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Add Doctor Row
// ---------------------------------------------------------------------------

class _AddDoctorRow extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).textTheme;

    return InkWell(
      onTap: () {
        // TODO: navigate to add doctor screen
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
                color: AppColors.teal.withValues(alpha: 0.1),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.add,
                size: 18,
                color: AppColors.teal,
              ),
            ),
            const Gap(AppSpacing.md),
            Text(
              'Aggiungi medico',
              style: theme.bodyMedium?.copyWith(
                color: AppColors.teal,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Action Row
// ---------------------------------------------------------------------------

class _ActionRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final bool isDestructive;

  const _ActionRow({
    required this.icon,
    required this.label,
    required this.onTap,
    this.isDestructive = false,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).textTheme;
    final color = isDestructive ? AppColors.supplyCritical : AppColors.ink;

    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.lg,
          vertical: AppSpacing.md,
        ),
        child: Row(
          children: [
            Icon(icon, size: 22, color: isDestructive ? color : AppColors.muted),
            const Gap(AppSpacing.md),
            Expanded(
              child: Text(
                label,
                style: theme.bodyMedium?.copyWith(color: color),
              ),
            ),
            Icon(
              Icons.chevron_right,
              size: 20,
              color: AppColors.muted.withValues(alpha: 0.5),
            ),
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Info Row
// ---------------------------------------------------------------------------

class _InfoRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _InfoRow({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).textTheme;

    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.lg,
        vertical: AppSpacing.md,
      ),
      child: Row(
        children: [
          Icon(icon, size: 22, color: AppColors.muted),
          const Gap(AppSpacing.md),
          Expanded(
            child: Text(label, style: theme.bodyMedium),
          ),
          Text(
            value,
            style: theme.bodySmall,
          ),
        ],
      ),
    );
  }
}
