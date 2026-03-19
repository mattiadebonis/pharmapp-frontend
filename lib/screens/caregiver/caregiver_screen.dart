import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';

import '../../models/models.dart';
import '../../providers/caregiver_providers.dart';
import '../../theme/app_theme.dart';
import 'invite_caregiver_sheet.dart';
import 'accept_invite_sheet.dart';

// ---------------------------------------------------------------------------
// Mock data for development
// ---------------------------------------------------------------------------

final _mockRelations = [
  CaregiverRelation(
    id: 'mock-1',
    patientUserId: 'patient-1',
    caregiverUserId: 'caregiver-1',
    inviteCode: '847291',
    inviteExpiresAt: DateTime.now().add(const Duration(hours: 48)),
    status: CaregiverStatus.active,
    permissions: ['view', 'update_stock'],
    createdAt: DateTime.now().subtract(const Duration(days: 30)),
    updatedAt: DateTime.now().subtract(const Duration(days: 30)),
  ),
  CaregiverRelation(
    id: 'mock-2',
    patientUserId: 'patient-1',
    inviteCode: '193847',
    inviteExpiresAt: DateTime.now().add(const Duration(hours: 12)),
    status: CaregiverStatus.pending,
    permissions: ['view', 'update_stock', 'modify_schedule'],
    createdAt: DateTime.now().subtract(const Duration(hours: 36)),
    updatedAt: DateTime.now().subtract(const Duration(hours: 36)),
  ),
];

final _mockPendingChanges = <Map<String, dynamic>>[
  {
    'id': 'change-1',
    'description': 'Mario Rossi ha aggiornato le scorte di Tachipirina',
    'caregiver_name': 'Mario Rossi',
    'created_at': DateTime.now().subtract(const Duration(hours: 2)),
  },
];

// ---------------------------------------------------------------------------
// Caregiver Screen
// ---------------------------------------------------------------------------

class CaregiverScreen extends ConsumerStatefulWidget {
  const CaregiverScreen({super.key});

  @override
  ConsumerState<CaregiverScreen> createState() => _CaregiverScreenState();
}

class _CaregiverScreenState extends ConsumerState<CaregiverScreen> {
  @override
  void initState() {
    super.initState();
    // Load mock data for development
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final notifier = ref.read(caregiverRelationsProvider.notifier);
      notifier.load(_mockRelations.map((r) => r.toJson()).toList());
      ref.read(pendingChangesProvider.notifier).state = _mockPendingChanges;
    });
  }

  @override
  Widget build(BuildContext context) {
    final relationsAsync = ref.watch(caregiverRelationsProvider);
    final pendingChanges = ref.watch(pendingChangesProvider);

    final relations = relationsAsync.valueOrNull ?? [];
    final activeRelations =
        relations.where((r) => r.status == CaregiverStatus.active).toList();
    final pendingInvites =
        relations.where((r) => r.status == CaregiverStatus.pending).toList();

    return Scaffold(
      backgroundColor: AppColors.cream,
      appBar: AppBar(
        title: const Text('Caregiver'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.lg,
          vertical: AppSpacing.sm,
        ),
        children: [
          // Section 1: Active relations
          _SectionTitle(title: 'RELAZIONI ATTIVE'),
          const Gap(AppSpacing.sm),
          if (activeRelations.isEmpty)
            const _EmptyRelationsCard()
          else
            ...activeRelations.map(
              (relation) => Padding(
                padding: const EdgeInsets.only(bottom: AppSpacing.sm),
                child: _ActiveRelationCard(
                  relation: relation,
                  onRevoke: () => _showRevokeDialog(context, relation),
                ),
              ),
            ),
          const Gap(AppSpacing.lg),

          // Section 2: Pending invites
          if (pendingInvites.isNotEmpty) ...[
            _SectionTitle(title: 'INVITI IN ATTESA'),
            const Gap(AppSpacing.sm),
            ...pendingInvites.map(
              (invite) => Padding(
                padding: const EdgeInsets.only(bottom: AppSpacing.sm),
                child: _PendingInviteCard(
                  relation: invite,
                  onShare: () => _shareInviteCode(invite.inviteCode),
                ),
              ),
            ),
            const Gap(AppSpacing.lg),
          ],

          // Section 3: Actions
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: () => _showInviteSheet(context),
              icon: const Icon(Icons.person_add_outlined, size: 20),
              label: const Text('Invita un caregiver'),
            ),
          ),
          const Gap(AppSpacing.sm),
          SizedBox(
            width: double.infinity,
            child: OutlinedButton.icon(
              onPressed: () => _showAcceptSheet(context),
              icon: const Icon(Icons.qr_code, size: 20),
              label: const Text('Inserisci codice invito'),
            ),
          ),
          const Gap(AppSpacing.xl),

          // Section 4: Pending changes
          if (pendingChanges.isNotEmpty) ...[
            _SectionTitle(title: 'MODIFICHE IN SOSPESO'),
            const Gap(AppSpacing.sm),
            ...pendingChanges.map(
              (change) => Padding(
                padding: const EdgeInsets.only(bottom: AppSpacing.sm),
                child: _PendingChangeCard(
                  change: change,
                  onApprove: () => _handleApproveChange(change),
                  onReject: () => _handleRejectChange(change),
                ),
              ),
            ),
            const Gap(AppSpacing.lg),
          ],

          const Gap(AppSpacing.xxl),
        ],
      ),
    );
  }

  // ---- Actions ----

  void _showInviteSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (_) => const InviteCaregiverSheet(),
    );
  }

  void _showAcceptSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (_) => const AcceptInviteSheet(),
    );
  }

  void _showRevokeDialog(BuildContext context, CaregiverRelation relation) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Revoca accesso'),
        content: const Text(
          'Sei sicuro di voler revocare l\'accesso a questo caregiver? '
          'Non potra piu visualizzare o gestire i tuoi farmaci.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text('Annulla'),
          ),
          TextButton(
            onPressed: () {
              Navigator.of(ctx).pop();
              ref
                  .read(caregiverRelationsProvider.notifier)
                  .revoke(relation.id);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Accesso revocato')),
              );
            },
            child: Text(
              'Revoca',
              style: TextStyle(color: AppColors.supplyCritical),
            ),
          ),
        ],
      ),
    );
  }

  void _shareInviteCode(String code) {
    Clipboard.setData(ClipboardData(text: code));
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Codice copiato')),
    );
  }

  void _handleApproveChange(Map<String, dynamic> change) {
    final changes = ref.read(pendingChangesProvider);
    ref.read(pendingChangesProvider.notifier).state =
        changes.where((c) => c['id'] != change['id']).toList();
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Modifica approvata')),
    );
  }

  void _handleRejectChange(Map<String, dynamic> change) {
    final changes = ref.read(pendingChangesProvider);
    ref.read(pendingChangesProvider.notifier).state =
        changes.where((c) => c['id'] != change['id']).toList();
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Modifica rifiutata')),
    );
  }
}

// ---------------------------------------------------------------------------
// Section Title
// ---------------------------------------------------------------------------

class _SectionTitle extends StatelessWidget {
  final String title;

  const _SectionTitle({required this.title});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: AppSpacing.xs),
      child: Text(
        title,
        style: Theme.of(context).textTheme.labelSmall?.copyWith(
              letterSpacing: 1.2,
              fontWeight: FontWeight.w600,
            ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Empty Relations Card
// ---------------------------------------------------------------------------

class _EmptyRelationsCard extends StatelessWidget {
  const _EmptyRelationsCard();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).textTheme;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.xl),
        child: Column(
          children: [
            Icon(
              Icons.people_outline,
              size: 40,
              color: AppColors.muted.withValues(alpha: 0.5),
            ),
            const Gap(AppSpacing.md),
            Text(
              'Nessun caregiver collegato',
              style: theme.bodyMedium?.copyWith(color: AppColors.muted),
              textAlign: TextAlign.center,
            ),
            const Gap(AppSpacing.xs),
            Text(
              'Invita qualcuno per permettergli di aiutarti\na gestire i tuoi farmaci.',
              style: theme.bodySmall,
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Active Relation Card
// ---------------------------------------------------------------------------

class _ActiveRelationCard extends StatelessWidget {
  final CaregiverRelation relation;
  final VoidCallback onRevoke;

  const _ActiveRelationCard({
    required this.relation,
    required this.onRevoke,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).textTheme;
    final caregiverId = relation.caregiverUserId ?? 'Sconosciuto';

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(
                  radius: 20,
                  backgroundColor: AppColors.teal.withValues(alpha: 0.12),
                  child: const Icon(
                    Icons.person_outline,
                    size: 22,
                    color: AppColors.teal,
                  ),
                ),
                const Gap(AppSpacing.md),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Caregiver',
                        style: theme.titleSmall,
                      ),
                      Text(
                        caregiverId,
                        style: theme.bodySmall,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
                TextButton(
                  onPressed: onRevoke,
                  child: Text(
                    'Revoca',
                    style: TextStyle(
                      color: AppColors.supplyCritical,
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
            const Gap(AppSpacing.md),
            Wrap(
              spacing: AppSpacing.sm,
              runSpacing: AppSpacing.xs,
              children: relation.permissions
                  .map((p) => _PermissionBadge(permission: p))
                  .toList(),
            ),
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Permission Badge
// ---------------------------------------------------------------------------

class _PermissionBadge extends StatelessWidget {
  final String permission;

  const _PermissionBadge({required this.permission});

  String get _label {
    switch (permission) {
      case 'view':
        return 'Visualizza';
      case 'update_stock':
        return 'Scorte';
      case 'modify_schedule':
        return 'Posologia';
      case 'add_medication':
        return 'Aggiungi';
      default:
        return permission;
    }
  }

  IconData get _icon {
    switch (permission) {
      case 'view':
        return Icons.visibility_outlined;
      case 'update_stock':
        return Icons.inventory_2_outlined;
      case 'modify_schedule':
        return Icons.schedule_outlined;
      case 'add_medication':
        return Icons.add_circle_outline;
      default:
        return Icons.check_circle_outline;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.sm,
        vertical: AppSpacing.xs,
      ),
      decoration: BoxDecoration(
        color: AppColors.teal.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(AppRadius.chip),
        border: Border.all(
          color: AppColors.teal.withValues(alpha: 0.2),
          width: 0.5,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(_icon, size: 14, color: AppColors.teal),
          const Gap(AppSpacing.xs),
          Text(
            _label,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w500,
              color: AppColors.teal,
            ),
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Pending Invite Card
// ---------------------------------------------------------------------------

class _PendingInviteCard extends StatelessWidget {
  final CaregiverRelation relation;
  final VoidCallback onShare;

  const _PendingInviteCard({
    required this.relation,
    required this.onShare,
  });

  String _remainingTime() {
    final diff = relation.inviteExpiresAt.difference(DateTime.now());
    if (diff.isNegative) return 'Scaduto';
    if (diff.inHours >= 1) return 'Scade tra ${diff.inHours}h';
    return 'Scade tra ${diff.inMinutes}min';
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).textTheme;
    final remaining = _remainingTime();
    final isExpired = relation.inviteExpiresAt.isBefore(DateTime.now());

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Row(
          children: [
            CircleAvatar(
              radius: 20,
              backgroundColor: AppColors.amber.withValues(alpha: 0.12),
              child: const Icon(
                Icons.hourglass_top,
                size: 22,
                color: AppColors.amber,
              ),
            ),
            const Gap(AppSpacing.md),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Codice: ${relation.inviteCode}',
                    style: theme.titleSmall,
                  ),
                  const Gap(AppSpacing.xs),
                  Text(
                    remaining,
                    style: theme.bodySmall?.copyWith(
                      color: isExpired
                          ? AppColors.supplyCritical
                          : AppColors.supplyWarn,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
            IconButton(
              icon: const Icon(Icons.share_outlined),
              color: AppColors.teal,
              onPressed: isExpired ? null : onShare,
            ),
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Pending Change Card
// ---------------------------------------------------------------------------

class _PendingChangeCard extends StatelessWidget {
  final Map<String, dynamic> change;
  final VoidCallback onApprove;
  final VoidCallback onReject;

  const _PendingChangeCard({
    required this.change,
    required this.onApprove,
    required this.onReject,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).textTheme;
    final description = change['description'] as String? ?? '';

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  Icons.edit_note,
                  size: 22,
                  color: AppColors.blue,
                ),
                const Gap(AppSpacing.sm),
                Expanded(
                  child: Text(
                    description,
                    style: theme.bodyMedium,
                  ),
                ),
              ],
            ),
            const Gap(AppSpacing.md),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                OutlinedButton(
                  onPressed: onReject,
                  style: OutlinedButton.styleFrom(
                    foregroundColor: AppColors.supplyCritical,
                    side: BorderSide(
                      color: AppColors.supplyCritical.withValues(alpha: 0.3),
                    ),
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.lg,
                      vertical: AppSpacing.sm,
                    ),
                  ),
                  child: const Text('Rifiuta'),
                ),
                const Gap(AppSpacing.sm),
                ElevatedButton(
                  onPressed: onApprove,
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.lg,
                      vertical: AppSpacing.sm,
                    ),
                  ),
                  child: const Text('Approva'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
