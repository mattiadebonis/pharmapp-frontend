import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';

import '../../models/models.dart';
import '../../providers/caregiver_providers.dart';
import '../../theme/app_theme.dart';

// ---------------------------------------------------------------------------
// Invite Caregiver Bottom Sheet
// ---------------------------------------------------------------------------

class InviteCaregiverSheet extends ConsumerStatefulWidget {
  const InviteCaregiverSheet({super.key});

  @override
  ConsumerState<InviteCaregiverSheet> createState() =>
      _InviteCaregiverSheetState();
}

class _InviteCaregiverSheetState extends ConsumerState<InviteCaregiverSheet> {
  bool _codeGenerated = false;
  String _generatedCode = '';
  bool _isLoading = false;

  // Permission states
  final bool _permView = true; // always on
  bool _permUpdateStock = true; // default on
  bool _permModifySchedule = false;
  bool _permAddMedication = false;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).textTheme;

    return Padding(
      padding: EdgeInsets.only(
        left: AppSpacing.xl,
        right: AppSpacing.xl,
        top: AppSpacing.sm,
        bottom: MediaQuery.of(context).viewInsets.bottom + AppSpacing.xl,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Title
          Center(
            child: Text(
              'Invita un caregiver',
              style: theme.headlineSmall,
            ),
          ),
          const Gap(AppSpacing.sm),
          Center(
            child: Text(
              'Genera un codice di invito da condividere\ncon la persona che ti assistera.',
              style: theme.bodyMedium?.copyWith(color: AppColors.muted),
              textAlign: TextAlign.center,
            ),
          ),
          const Gap(AppSpacing.xl),

          if (!_codeGenerated) ...[
            // Permission selector
            Text(
              'Permessi',
              style: theme.titleSmall,
            ),
            const Gap(AppSpacing.sm),
            _PermissionCheckbox(
              label: 'Visualizza farmaci',
              subtitle: 'Puo vedere la lista dei tuoi farmaci',
              value: _permView,
              enabled: false, // always on
              onChanged: (_) {},
            ),
            _PermissionCheckbox(
              label: 'Aggiorna scorte',
              subtitle: 'Puo modificare le quantita disponibili',
              value: _permUpdateStock,
              onChanged: (val) => setState(() => _permUpdateStock = val!),
            ),
            _PermissionCheckbox(
              label: 'Modifica posologia',
              subtitle: 'Puo cambiare orari e dosaggi',
              value: _permModifySchedule,
              onChanged: (val) => setState(() => _permModifySchedule = val!),
            ),
            _PermissionCheckbox(
              label: 'Aggiungi farmaci',
              subtitle: 'Puo aggiungere nuovi farmaci',
              value: _permAddMedication,
              onChanged: (val) => setState(() => _permAddMedication = val!),
            ),
            const Gap(AppSpacing.xl),

            // Generate button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _isLoading ? null : _generateCode,
                child: _isLoading
                    ? const SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: Colors.white,
                        ),
                      )
                    : const Text('Genera codice'),
              ),
            ),
          ] else ...[
            // Code display
            const Gap(AppSpacing.md),
            _CodeDisplay(code: _generatedCode),
            const Gap(AppSpacing.lg),

            // Share button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: _shareCode,
                icon: const Icon(Icons.share_outlined, size: 20),
                label: const Text('Condividi'),
              ),
            ),
            const Gap(AppSpacing.md),

            // Expiry note
            Center(
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.timer_outlined,
                    size: 16,
                    color: AppColors.muted,
                  ),
                  const Gap(AppSpacing.xs),
                  Text(
                    'Il codice scade tra 48 ore',
                    style: theme.bodySmall,
                  ),
                ],
              ),
            ),
          ],

          const Gap(AppSpacing.sm),
        ],
      ),
    );
  }

  List<String> _buildPermissions() {
    final perms = <String>['view'];
    if (_permUpdateStock) perms.add('update_stock');
    if (_permModifySchedule) perms.add('modify_schedule');
    if (_permAddMedication) perms.add('add_medication');
    return perms;
  }

  Future<void> _generateCode() async {
    setState(() => _isLoading = true);

    // Simulate API call delay
    await Future<void>.delayed(const Duration(milliseconds: 600));

    // Generate a random 6-digit code
    final random = Random();
    final code =
        List.generate(6, (_) => random.nextInt(10)).join();

    final relation = CaregiverRelation(
      id: 'new-${DateTime.now().millisecondsSinceEpoch}',
      patientUserId: 'patient-1',
      inviteCode: code,
      inviteExpiresAt: DateTime.now().add(const Duration(hours: 48)),
      status: CaregiverStatus.pending,
      permissions: _buildPermissions(),
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    );

    ref.read(caregiverRelationsProvider.notifier).add(relation);

    setState(() {
      _generatedCode = code;
      _codeGenerated = true;
      _isLoading = false;
    });
  }

  void _shareCode() {
    Clipboard.setData(ClipboardData(text: _generatedCode));
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Codice copiato')),
    );
  }
}

// ---------------------------------------------------------------------------
// Permission Checkbox
// ---------------------------------------------------------------------------

class _PermissionCheckbox extends StatelessWidget {
  final String label;
  final String subtitle;
  final bool value;
  final bool enabled;
  final ValueChanged<bool?> onChanged;

  const _PermissionCheckbox({
    required this.label,
    required this.subtitle,
    required this.value,
    this.enabled = true,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).textTheme;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.xs),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 24,
            height: 24,
            child: Checkbox(
              value: value,
              onChanged: enabled ? onChanged : null,
              activeColor: AppColors.teal,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(4),
              ),
            ),
          ),
          const Gap(AppSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: theme.bodyMedium?.copyWith(
                    color: enabled ? AppColors.ink : AppColors.muted,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                Text(
                  subtitle,
                  style: theme.bodySmall,
                ),
              ],
            ),
          ),
          if (!enabled)
            Container(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.sm,
                vertical: 2,
              ),
              decoration: BoxDecoration(
                color: AppColors.muted.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(AppRadius.chip),
              ),
              child: Text(
                'Obbligatorio',
                style: theme.labelSmall?.copyWith(fontSize: 10),
              ),
            ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Code Display
// ---------------------------------------------------------------------------

class _CodeDisplay extends StatelessWidget {
  final String code;

  const _CodeDisplay({required this.code});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(
        vertical: AppSpacing.xl,
        horizontal: AppSpacing.lg,
      ),
      decoration: BoxDecoration(
        color: AppColors.teal.withValues(alpha: 0.06),
        borderRadius: BorderRadius.circular(AppRadius.card),
        border: Border.all(
          color: AppColors.teal.withValues(alpha: 0.15),
          width: 1,
        ),
      ),
      child: Center(
        child: Text(
          code.split('').join('  '),
          style: const TextStyle(
            fontSize: 36,
            fontWeight: FontWeight.w700,
            letterSpacing: 4,
            color: AppColors.teal,
          ),
        ),
      ),
    );
  }
}
