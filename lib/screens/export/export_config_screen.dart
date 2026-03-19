import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';

import '../../core/export/pdf_generator.dart';
import '../../providers/providers.dart';
import '../../theme/app_theme.dart';

// ---------------------------------------------------------------------------
// Export Config Screen
// ---------------------------------------------------------------------------

class ExportConfigScreen extends ConsumerStatefulWidget {
  const ExportConfigScreen({super.key});

  @override
  ConsumerState<ExportConfigScreen> createState() =>
      _ExportConfigScreenState();
}

class _ExportConfigScreenState extends ConsumerState<ExportConfigScreen> {
  ExportPeriod _selectedPeriod = ExportPeriod.lastMonth;

  final Map<String, bool> _content = {
    'activeMeds': true,
    'pausedMeds': false,
    'adherence': true,
    'supplyDetails': true,
    'prescriptions': false,
    'doctorNotes': false,
  };

  // ---- Period labels ----

  static const _periodLabels = {
    ExportPeriod.lastMonth: 'Ultimo mese',
    ExportPeriod.last3Months: 'Ultimi 3 mesi',
    ExportPeriod.last6Months: 'Ultimi 6 mesi',
    ExportPeriod.allTime: 'Tutto lo storico',
  };

  // ---- Content definitions ----

  static const _contentItems = [
    _ContentDef(
      key: 'activeMeds',
      icon: Icons.medication_outlined,
      title: 'Lista farmaci attivi',
      subtitle: 'Nome, posologia, scorte',
    ),
    _ContentDef(
      key: 'pausedMeds',
      icon: Icons.pause_circle_outline,
      title: 'Farmaci in pausa',
      subtitle: null,
    ),
    _ContentDef(
      key: 'adherence',
      icon: Icons.check_circle_outline,
      title: 'Storico aderenza',
      subtitle: 'Percentuale dosi prese per farmaco',
    ),
    _ContentDef(
      key: 'supplyDetails',
      icon: Icons.inventory_2_outlined,
      title: 'Dettaglio scorte',
      subtitle: 'Giorni rimanenti, date rifornimento',
    ),
    _ContentDef(
      key: 'prescriptions',
      icon: Icons.description_outlined,
      title: 'Ricette attive',
      subtitle: 'Tipo, scadenza, medico',
    ),
    _ContentDef(
      key: 'doctorNotes',
      icon: Icons.note_alt_outlined,
      title: 'Note medico',
      subtitle: null,
    ),
  ];

  // ---- Build ----

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).textTheme;
    final medicationsAsync = ref.watch(medicationsProvider);
    final medications = medicationsAsync.valueOrNull ?? [];
    final activeProfileId = ref.watch(activeProfileIdProvider);

    final profileMeds = medications
        .where((m) => m.profileId == activeProfileId && !m.isArchived)
        .toList();
    final activeMeds = profileMeds.where((m) => !m.isPaused).toList();
    final pausedMeds = profileMeds.where((m) => m.isPaused).toList();
    final medsWithSupply =
        activeMeds.where((m) => m.supply != null).toList();
    final medsWithRx =
        activeMeds.where((m) => m.prescriptions.isNotEmpty).toList();

    return Scaffold(
      backgroundColor: AppColors.cream,
      appBar: AppBar(
        title: const Text('Esporta scheda farmaci'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(AppSpacing.lg),
        children: [
          // -----------------------------------------------------------
          // Period
          // -----------------------------------------------------------
          const _SectionLabel('PERIODO'),
          const Gap(AppSpacing.sm),
          Wrap(
            spacing: AppSpacing.sm,
            runSpacing: AppSpacing.sm,
            children: ExportPeriod.values.map((period) {
              final isSelected = _selectedPeriod == period;
              return ChoiceChip(
                label: Text(_periodLabels[period]!),
                selected: isSelected,
                onSelected: (_) => setState(() => _selectedPeriod = period),
                selectedColor: AppColors.teal.withValues(alpha: 0.15),
                labelStyle: TextStyle(
                  color: isSelected ? AppColors.teal : AppColors.ink,
                  fontWeight:
                      isSelected ? FontWeight.w600 : FontWeight.w500,
                  fontSize: 13,
                ),
                side: BorderSide(
                  color: isSelected
                      ? AppColors.teal.withValues(alpha: 0.4)
                      : AppColors.border,
                  width: 0.5,
                ),
                showCheckmark: false,
                shape: const StadiumBorder(),
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.sm,
                  vertical: AppSpacing.xs,
                ),
              );
            }).toList(),
          ),

          const Gap(AppSpacing.xl),

          // -----------------------------------------------------------
          // Content
          // -----------------------------------------------------------
          const _SectionLabel('CONTENUTO'),
          const Gap(AppSpacing.sm),
          Card(
            child: Column(
              children: [
                for (int i = 0; i < _contentItems.length; i++) ...[
                  if (i > 0) const Divider(indent: 56, height: 0),
                  _ContentCheckbox(
                    def: _contentItems[i],
                    value: _content[_contentItems[i].key]!,
                    onChanged: (val) {
                      setState(() {
                        _content[_contentItems[i].key] = val;
                      });
                    },
                  ),
                ],
              ],
            ),
          ),

          const Gap(AppSpacing.xl),

          // -----------------------------------------------------------
          // Destinatario
          // -----------------------------------------------------------
          const _SectionLabel('DESTINATARIO'),
          const Gap(AppSpacing.sm),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.lg),
              child: Row(
                children: [
                  Icon(
                    Icons.info_outline,
                    size: 20,
                    color: AppColors.muted.withValues(alpha: 0.7),
                  ),
                  const Gap(AppSpacing.md),
                  Expanded(
                    child: Text(
                      'Il PDF includera il nome del tuo medico se configurato',
                      style: theme.bodySmall,
                    ),
                  ),
                ],
              ),
            ),
          ),

          const Gap(AppSpacing.xl),

          // -----------------------------------------------------------
          // Preview card
          // -----------------------------------------------------------
          _PreviewCard(
            activeMedCount: activeMeds.length,
            pausedMedCount: pausedMeds.length,
            supplyCount: medsWithSupply.length,
            prescriptionCount: medsWithRx.length,
            content: _content,
          ),

          const Gap(AppSpacing.xl),

          // -----------------------------------------------------------
          // Actions
          // -----------------------------------------------------------
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: () => _onGeneratePdf(context),
              icon: const Icon(Icons.picture_as_pdf_outlined, size: 20),
              label: const Text('Genera PDF'),
            ),
          ),
          const Gap(AppSpacing.sm),
          SizedBox(
            width: double.infinity,
            child: OutlinedButton.icon(
              onPressed: () => _onPreview(context),
              icon: const Icon(Icons.visibility_outlined, size: 20),
              label: const Text('Anteprima'),
            ),
          ),

          const Gap(AppSpacing.xxl),
        ],
      ),
    );
  }

  // ---- Actions ----

  void _onGeneratePdf(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Generazione PDF in corso...')),
    );
    // TODO: call PdfGenerator.generate() with current config, then share/save
  }

  void _onPreview(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Generazione anteprima in corso...')),
    );
    // TODO: call PdfGenerator.generate() then show preview screen
  }
}

// ---------------------------------------------------------------------------
// Content definition helper
// ---------------------------------------------------------------------------

class _ContentDef {
  final String key;
  final IconData icon;
  final String title;
  final String? subtitle;

  const _ContentDef({
    required this.key,
    required this.icon,
    required this.title,
    this.subtitle,
  });
}

// ---------------------------------------------------------------------------
// Section Label
// ---------------------------------------------------------------------------

class _SectionLabel extends StatelessWidget {
  final String text;

  const _SectionLabel(this.text);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: AppSpacing.xs),
      child: Text(
        text,
        style: Theme.of(context).textTheme.labelSmall?.copyWith(
              letterSpacing: 1.2,
              fontWeight: FontWeight.w600,
            ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Content Checkbox
// ---------------------------------------------------------------------------

class _ContentCheckbox extends StatelessWidget {
  final _ContentDef def;
  final bool value;
  final ValueChanged<bool> onChanged;

  const _ContentCheckbox({
    required this.def,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).textTheme;

    return InkWell(
      onTap: () => onChanged(!value),
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.lg,
          vertical: AppSpacing.md,
        ),
        child: Row(
          children: [
            Icon(
              def.icon,
              size: 22,
              color: value ? AppColors.teal : AppColors.muted,
            ),
            const Gap(AppSpacing.md),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    def.title,
                    style: theme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  if (def.subtitle != null)
                    Text(def.subtitle!, style: theme.bodySmall),
                ],
              ),
            ),
            Checkbox(
              value: value,
              onChanged: (v) => onChanged(v ?? false),
              activeColor: AppColors.teal,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(4),
              ),
              side: BorderSide(
                color: AppColors.muted.withValues(alpha: 0.5),
                width: 1.5,
              ),
              visualDensity: VisualDensity.compact,
            ),
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Preview Card
// ---------------------------------------------------------------------------

class _PreviewCard extends StatelessWidget {
  final int activeMedCount;
  final int pausedMedCount;
  final int supplyCount;
  final int prescriptionCount;
  final Map<String, bool> content;

  const _PreviewCard({
    required this.activeMedCount,
    required this.pausedMedCount,
    required this.supplyCount,
    required this.prescriptionCount,
    required this.content,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).textTheme;

    // Build summary lines
    final lines = <String>[];
    if (content['activeMeds'] == true) {
      lines.add('$activeMedCount farmac${activeMedCount == 1 ? 'o' : 'i'} attiv${activeMedCount == 1 ? 'o' : 'i'}');
    }
    if (content['pausedMeds'] == true && pausedMedCount > 0) {
      lines.add('$pausedMedCount in pausa');
    }
    if (content['supplyDetails'] == true && supplyCount > 0) {
      lines.add('$supplyCount con dati scorte');
    }
    if (content['prescriptions'] == true && prescriptionCount > 0) {
      lines.add('$prescriptionCount con ricette');
    }
    if (content['adherence'] == true) {
      lines.add('Storico aderenza incluso');
    }
    if (content['doctorNotes'] == true) {
      lines.add('Note medico incluse');
    }

    // Estimate page count
    final sections = content.values.where((v) => v).length;
    final estimatedPages = (sections / 3).ceil().clamp(1, 5);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  Icons.preview_outlined,
                  size: 20,
                  color: AppColors.teal,
                ),
                const Gap(AppSpacing.sm),
                Text(
                  'Anteprima contenuto',
                  style: theme.titleSmall?.copyWith(color: AppColors.teal),
                ),
              ],
            ),
            const Gap(AppSpacing.md),
            if (lines.isEmpty)
              Text(
                'Seleziona almeno un contenuto da esportare',
                style: theme.bodySmall,
              )
            else ...[
              ...lines.map(
                (line) => Padding(
                  padding: const EdgeInsets.only(bottom: AppSpacing.xs),
                  child: Row(
                    children: [
                      Icon(
                        Icons.check,
                        size: 16,
                        color: AppColors.supplyOk,
                      ),
                      const Gap(AppSpacing.sm),
                      Expanded(
                        child: Text(line, style: theme.bodySmall),
                      ),
                    ],
                  ),
                ),
              ),
              const Gap(AppSpacing.sm),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.md,
                  vertical: AppSpacing.xs,
                ),
                decoration: BoxDecoration(
                  color: AppColors.teal.withValues(alpha: 0.08),
                  borderRadius: BorderRadius.circular(AppRadius.chip),
                ),
                child: Text(
                  'Circa $estimatedPages pagin${estimatedPages == 1 ? 'a' : 'e'} A4',
                  style: theme.labelSmall?.copyWith(
                    color: AppColors.teal,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
