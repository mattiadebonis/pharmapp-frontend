import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../models/models.dart';
import '../../providers/providers.dart';
import '../../theme/app_theme.dart';
import '../../widgets/common/supply_bar.dart';

// ---------------------------------------------------------------------------
// Mock data (development fallback)
// ---------------------------------------------------------------------------

Medication _mockMedication() => Medication(
      id: 'demo-1',
      profileId: 'profile-1',
      name: 'Eutirox',
      principle: 'Levotiroxina',
      color: '#1D9E75',
      category: MedicationCategory.farmaco,
      trackingMode: TrackingMode.passive,
      requiresPrescription: true,
      isPaused: false,
      isArchived: false,
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
      schedules: [
        DosingSchedule(
          id: 'sched-1',
          medicationId: 'demo-1',
          scheduleType: ScheduleType.scheduled,
          times: [
            {'time': '07:00', 'label': 'Mattina'},
          ],
          pillsPerDose: 1,
          isActive: true,
          importance: Importance.vital,
          createdAt: DateTime.now(),
          updatedAt: DateTime.now(),
        ),
      ],
      supply: Supply(
        id: 'sup-1',
        medicationId: 'demo-1',
        pillsAtPurchase: 30,
        currentPills: 18,
        purchaseDate: DateTime.now().subtract(const Duration(days: 12)),
        refillThresholdDays: 7,
        packageUnits: 30,
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      ),
      prescriptions: [
        Prescription(
          id: 'presc-1',
          medicationId: 'demo-1',
          doctorId: 'doc-1',
          prescriptionType: PrescriptionType.ricettaRossa,
          issuedDate: DateTime.now().subtract(const Duration(days: 60)),
          expiryDate: DateTime.now().add(const Duration(days: 120)),
          totalPackages: 3,
          remainingPackages: 2,
          createdAt: DateTime.now(),
          updatedAt: DateTime.now(),
        ),
      ],
    );

Doctor _mockDoctor() => Doctor(
      id: 'doc-1',
      userId: 'user-1',
      name: 'Maria',
      surname: 'Rossi',
      specialization: 'Endocrinologia',
      email: 'maria.rossi@studio.it',
      phone: '+39 02 1234567',
      prescriptionMessageTemplate:
          'Gentile Dott.ssa Rossi,\nle scrivo per richiedere il rinnovo della ricetta per {farmaco}.\nGrazie.',
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    );

// ---------------------------------------------------------------------------
// Helpers
// ---------------------------------------------------------------------------

Color _parseMedColor(String? colorStr) {
  if (colorStr == null || colorStr.isEmpty) return AppColors.teal;
  try {
    final hex = colorStr.replaceFirst('#', '');
    if (hex.length == 6) return Color(int.parse('FF$hex', radix: 16));
    if (hex.length == 8) return Color(int.parse(hex, radix: 16));
  } catch (_) {}
  return AppColors.teal;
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

Color _supplyLevelColor(SupplyLevel level) {
  switch (level) {
    case SupplyLevel.ok:
      return AppColors.supplyOk;
    case SupplyLevel.warning:
      return AppColors.supplyWarn;
    case SupplyLevel.critical:
      return AppColors.supplyCritical;
  }
}

String _scheduleTypeLabel(ScheduleType type) {
  switch (type) {
    case ScheduleType.scheduled:
      return 'Programmato';
    case ScheduleType.asNeeded:
      return 'Al bisogno';
    case ScheduleType.cycle:
      return 'Ciclico';
    case ScheduleType.tapering:
      return 'Scalare';
  }
}

String _importanceLabel(Importance imp) {
  switch (imp) {
    case Importance.vital:
      return 'Vitale';
    case Importance.essential:
      return 'Essenziale';
    case Importance.standard:
      return 'Standard';
  }
}

Color _importanceColor(Importance imp) {
  switch (imp) {
    case Importance.vital:
      return AppColors.supplyCritical;
    case Importance.essential:
      return AppColors.supplyWarn;
    case Importance.standard:
      return AppColors.teal;
  }
}

String _prescriptionTypeLabel(PrescriptionType type) {
  switch (type) {
    case PrescriptionType.ricettaRossa:
      return 'Ricetta Rossa';
    case PrescriptionType.ricettaBianca:
      return 'Ricetta Bianca';
    case PrescriptionType.specialist:
      return 'Specialistica';
  }
}

Color _prescriptionTypeColor(PrescriptionType type) {
  switch (type) {
    case PrescriptionType.ricettaRossa:
      return AppColors.supplyCritical;
    case PrescriptionType.ricettaBianca:
      return AppColors.blue;
    case PrescriptionType.specialist:
      return AppColors.pink;
  }
}

// ---------------------------------------------------------------------------
// MedicationDetailScreen
// ---------------------------------------------------------------------------

class MedicationDetailScreen extends ConsumerWidget {
  final String medicationId;

  const MedicationDetailScreen({
    super.key,
    required this.medicationId,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final medsAsync = ref.watch(medicationsProvider);
    final allMeds = medsAsync.valueOrNull ?? [];
    final doctors = ref.watch(doctorsProvider).valueOrNull ?? [];

    // Try to find the medication; fall back to mock
    Medication? found;
    for (final m in allMeds) {
      if (m.id == medicationId) {
        found = m;
        break;
      }
    }
    final medication = found ?? _mockMedication();

    final medColor = _parseMedColor(medication.color);

    return DefaultTabController(
      length: 3,
      child: Scaffold(
        backgroundColor: AppColors.cream,
        appBar: AppBar(
          backgroundColor: AppColors.cream,
          title: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 12,
                height: 12,
                decoration: BoxDecoration(
                  color: medColor,
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: AppSpacing.sm),
              Flexible(
                child: Text(
                  medication.name,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
          bottom: TabBar(
            indicatorColor: medColor,
            labelColor: AppColors.ink,
            unselectedLabelColor: AppColors.muted,
            labelStyle: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
            ),
            unselectedLabelStyle: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
            tabs: const [
              Tab(text: 'Panoramica'),
              Tab(text: 'Ricetta'),
              Tab(text: 'Impostazioni'),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            _PanoramicaTab(medication: medication),
            _RicettaTab(medication: medication, doctors: doctors),
            _ImpostazioniTab(medication: medication),
          ],
        ),
      ),
    );
  }
}

// ===========================================================================
// Tab 1 — Panoramica (Overview)
// ===========================================================================

class _PanoramicaTab extends StatelessWidget {
  final Medication medication;

  const _PanoramicaTab({required this.medication});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).textTheme;
    final supply = medication.supply;
    final dailyRate = _dailyPillsRate(medication);
    final daysRemaining = supply?.estimatedDaysRemaining(dailyRate) ?? 0;
    final level = supply?.level(dailyRate) ?? SupplyLevel.ok;
    final levelColor = _supplyLevelColor(level);

    final currentPills = supply?.currentPills ?? 0;
    final totalPills = supply?.pillsAtPurchase ?? 1;
    final ratio = totalPills > 0
        ? (currentPills / totalPills).clamp(0.0, 1.0)
        : 0.0;

    // Total days the full supply covers
    final totalDaysForBar = dailyRate > 0
        ? (totalPills / dailyRate).floor()
        : 30;

    return ListView(
      padding: const EdgeInsets.all(AppSpacing.lg),
      children: [
        // ------- Supply gauge -------
        _SupplyGauge(
          ratio: ratio,
          currentPills: currentPills,
          totalPills: totalPills,
          level: level,
          color: levelColor,
        ),

        const SizedBox(height: AppSpacing.lg),

        // ------- Supply bar -------
        Card(
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.lg),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SupplyBar(
                  daysRemaining: daysRemaining,
                  totalDays: totalDaysForBar,
                  level: level,
                  height: 8,
                  showLabel: true,
                ),
                const SizedBox(height: AppSpacing.sm),
                Text(
                  '$daysRemaining giorni rimanenti',
                  style: theme.bodySmall?.copyWith(color: levelColor),
                ),
              ],
            ),
          ),
        ),

        const SizedBox(height: AppSpacing.md),

        // ------- Ho riordinato button -------
        SizedBox(
          width: double.infinity,
          child: OutlinedButton.icon(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Scorta ripristinata (placeholder)'),
                ),
              );
            },
            icon: const Icon(Icons.refresh, size: 18),
            label: const Text('Ho riordinato'),
            style: OutlinedButton.styleFrom(
              foregroundColor: AppColors.supplyOk,
              side: const BorderSide(color: AppColors.supplyOk, width: 1),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(AppRadius.button),
              ),
            ),
          ),
        ),

        const SizedBox(height: AppSpacing.xl),

        // ------- Posologia section -------
        Text('Posologia', style: theme.titleMedium),
        const SizedBox(height: AppSpacing.md),

        if (medication.schedules.isEmpty)
          Card(
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.lg),
              child: Text(
                'Nessuna posologia configurata.',
                style: theme.bodyMedium?.copyWith(color: AppColors.muted),
              ),
            ),
          )
        else
          ...medication.schedules.map((schedule) => Padding(
                padding: const EdgeInsets.only(bottom: AppSpacing.sm),
                child: _PosologyCard(schedule: schedule),
              )),

        const SizedBox(height: AppSpacing.xl),

        // ------- Tracking mode badge -------
        Text('Modalita di tracciamento', style: theme.titleMedium),
        const SizedBox(height: AppSpacing.md),
        _TrackingBadge(mode: medication.trackingMode),

        // ------- Notes -------
        if (medication.notes != null &&
            medication.notes!.isNotEmpty) ...[
          const SizedBox(height: AppSpacing.xl),
          Text('Note', style: theme.titleMedium),
          const SizedBox(height: AppSpacing.md),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.lg),
              child: Text(
                medication.notes!,
                style: theme.bodyMedium,
              ),
            ),
          ),
        ],

        const SizedBox(height: AppSpacing.xxl),
      ],
    );
  }
}

// ---------------------------------------------------------------------------
// Supply Gauge — semi-circular arc
// ---------------------------------------------------------------------------

class _SupplyGauge extends StatelessWidget {
  final double ratio;
  final double currentPills;
  final double totalPills;
  final SupplyLevel level;
  final Color color;

  const _SupplyGauge({
    required this.ratio,
    required this.currentPills,
    required this.totalPills,
    required this.level,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).textTheme;

    return SizedBox(
      height: 180,
      child: Stack(
        alignment: Alignment.center,
        children: [
          SizedBox(
            width: 180,
            height: 180,
            child: CustomPaint(
              painter: _GaugeArcPainter(
                ratio: ratio,
                color: color,
                trackColor: color.withValues(alpha: 0.12),
              ),
            ),
          ),
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const SizedBox(height: 20),
              Text(
                '${currentPills.toInt()}',
                style: theme.displaySmall?.copyWith(
                  color: color,
                  fontWeight: FontWeight.w700,
                ),
              ),
              Text(
                'di ${totalPills.toInt()}',
                style: theme.bodySmall?.copyWith(color: AppColors.muted),
              ),
              const SizedBox(height: 2),
              Text(
                'compresse',
                style: theme.labelSmall?.copyWith(color: AppColors.muted),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _GaugeArcPainter extends CustomPainter {
  final double ratio;
  final Color color;
  final Color trackColor;

  _GaugeArcPainter({
    required this.ratio,
    required this.color,
    required this.trackColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height * 0.6);
    final radius = size.width / 2 - 12;
    const strokeWidth = 14.0;
    const startAngle = math.pi * 0.8;
    const sweepAngle = math.pi * 1.4;

    // Track arc
    final trackPaint = Paint()
      ..color = trackColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;

    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      startAngle,
      sweepAngle,
      false,
      trackPaint,
    );

    // Fill arc
    final fillPaint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;

    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      startAngle,
      sweepAngle * ratio,
      false,
      fillPaint,
    );
  }

  @override
  bool shouldRepaint(covariant _GaugeArcPainter oldDelegate) =>
      oldDelegate.ratio != ratio || oldDelegate.color != color;
}

// ---------------------------------------------------------------------------
// Posology Card
// ---------------------------------------------------------------------------

class _PosologyCard extends StatelessWidget {
  final DosingSchedule schedule;

  const _PosologyCard({required this.schedule});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).textTheme;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Schedule type label
            Container(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.sm + 2,
                vertical: AppSpacing.xs,
              ),
              decoration: BoxDecoration(
                color: AppColors.blue.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(AppRadius.chip),
              ),
              child: Text(
                _scheduleTypeLabel(schedule.scheduleType),
                style: theme.labelSmall?.copyWith(
                  color: AppColors.blue,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),

            const SizedBox(height: AppSpacing.md),

            // Times list
            if (schedule.times.isNotEmpty)
              ...schedule.times.map((entry) {
                final time = entry['time'] ?? '--:--';
                final label = entry['label'] as String?;
                final pillsText = schedule.pillsPerDose == 1
                    ? '1 compressa'
                    : '${schedule.pillsPerDose.toStringAsFixed(schedule.pillsPerDose.truncateToDouble() == schedule.pillsPerDose ? 0 : 1)} compresse';
                return Padding(
                  padding: const EdgeInsets.only(bottom: AppSpacing.sm),
                  child: Row(
                    children: [
                      Icon(
                        Icons.access_time,
                        size: 16,
                        color: AppColors.muted,
                      ),
                      const SizedBox(width: AppSpacing.sm),
                      Text(
                        '$time',
                        style: theme.bodyMedium?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Text(
                        ' \u2014 $pillsText',
                        style: theme.bodyMedium,
                      ),
                      if (label != null && label.isNotEmpty) ...[
                        const SizedBox(width: AppSpacing.sm),
                        Text(
                          '($label)',
                          style: theme.bodySmall,
                        ),
                      ],
                    ],
                  ),
                );
              }),

            // Frequency
            if (schedule.rrule != null && schedule.rrule!.isNotEmpty) ...[
              const SizedBox(height: AppSpacing.xs),
              Row(
                children: [
                  Icon(Icons.repeat, size: 16, color: AppColors.muted),
                  const SizedBox(width: AppSpacing.sm),
                  Text(
                    schedule.rrule!,
                    style: theme.bodySmall,
                  ),
                ],
              ),
            ] else ...[
              Row(
                children: [
                  Icon(Icons.repeat, size: 16, color: AppColors.muted),
                  const SizedBox(width: AppSpacing.sm),
                  Text(
                    'Ogni giorno',
                    style: theme.bodySmall,
                  ),
                ],
              ),
            ],

            // Importance badge
            const SizedBox(height: AppSpacing.md),
            Row(
              children: [
                Icon(Icons.priority_high, size: 16, color: _importanceColor(schedule.importance)),
                const SizedBox(width: AppSpacing.xs),
                Text(
                  _importanceLabel(schedule.importance),
                  style: theme.labelSmall?.copyWith(
                    color: _importanceColor(schedule.importance),
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Tracking Mode Badge
// ---------------------------------------------------------------------------

class _TrackingBadge extends StatelessWidget {
  final TrackingMode mode;

  const _TrackingBadge({required this.mode});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).textTheme;
    final isActive = mode == TrackingMode.active;
    final badgeColor = isActive ? AppColors.blue : AppColors.muted;
    final label = isActive ? 'Attivo' : 'Passivo';
    final icon = isActive ? Icons.touch_app : Icons.visibility;
    final description = isActive
        ? 'Registra ogni assunzione manualmente.'
        : 'Le dosi vengono registrate automaticamente.';

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: badgeColor.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(AppRadius.section),
              ),
              child: Icon(icon, size: 20, color: badgeColor),
            ),
            const SizedBox(width: AppSpacing.md),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    label,
                    style: theme.titleSmall?.copyWith(color: badgeColor),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    description,
                    style: theme.bodySmall,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ===========================================================================
// Tab 2 — Ricetta (Prescription)
// ===========================================================================

class _RicettaTab extends StatelessWidget {
  final Medication medication;
  final List<Doctor> doctors;

  const _RicettaTab({
    required this.medication,
    required this.doctors,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).textTheme;
    final prescriptions = medication.prescriptions;

    if (prescriptions.isEmpty) {
      return _PrescriptionEmptyState();
    }

    return ListView(
      padding: const EdgeInsets.all(AppSpacing.lg),
      children: prescriptions.map((prescription) {
        // Find associated doctor
        Doctor? doctor;
        if (prescription.doctorId != null) {
          for (final d in doctors) {
            if (d.id == prescription.doctorId) {
              doctor = d;
              break;
            }
          }
          // Fallback to mock doctor
          doctor ??= _mockDoctor();
        }

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _PrescriptionCard(prescription: prescription),
            if (doctor != null) ...[
              const SizedBox(height: AppSpacing.lg),
              Text('Medico', style: theme.titleMedium),
              const SizedBox(height: AppSpacing.md),
              _DoctorCard(
                doctor: doctor,
                medicationName: medication.name,
              ),
            ],
            const SizedBox(height: AppSpacing.xxl),
          ],
        );
      }).toList(),
    );
  }
}

// ---------------------------------------------------------------------------
// Prescription Card
// ---------------------------------------------------------------------------

class _PrescriptionCard extends StatelessWidget {
  final Prescription prescription;

  const _PrescriptionCard({required this.prescription});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).textTheme;
    final typeColor = _prescriptionTypeColor(prescription.prescriptionType);
    final typeLabel = _prescriptionTypeLabel(prescription.prescriptionType);

    final now = DateTime.now();
    final daysUntilExpiry =
        prescription.expiryDate.difference(now).inDays;
    final isExpired = daysUntilExpiry < 0;

    final usedPackages =
        prescription.totalPackages - prescription.remainingPackages;
    final packageRatio = prescription.totalPackages > 0
        ? (usedPackages / prescription.totalPackages).clamp(0.0, 1.0)
        : 0.0;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Type badge
            Container(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.sm + 2,
                vertical: AppSpacing.xs,
              ),
              decoration: BoxDecoration(
                color: typeColor.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(AppRadius.chip),
              ),
              child: Text(
                typeLabel,
                style: theme.labelSmall?.copyWith(
                  color: typeColor,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),

            const SizedBox(height: AppSpacing.lg),

            // Expiry date
            Row(
              children: [
                Icon(
                  isExpired ? Icons.error_outline : Icons.event,
                  size: 18,
                  color: isExpired ? AppColors.supplyCritical : AppColors.muted,
                ),
                const SizedBox(width: AppSpacing.sm),
                Text(
                  isExpired
                      ? 'Scaduta da ${daysUntilExpiry.abs()} giorni'
                      : 'Scade tra $daysUntilExpiry giorni',
                  style: theme.bodyMedium?.copyWith(
                    color: isExpired
                        ? AppColors.supplyCritical
                        : (daysUntilExpiry <= 30
                            ? AppColors.supplyWarn
                            : AppColors.ink),
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),

            const SizedBox(height: AppSpacing.sm),

            // Issued / expiry dates
            Row(
              children: [
                Icon(Icons.calendar_today, size: 14, color: AppColors.muted),
                const SizedBox(width: AppSpacing.sm),
                Text(
                  'Emessa: ${_formatDate(prescription.issuedDate)}',
                  style: theme.bodySmall,
                ),
                const SizedBox(width: AppSpacing.lg),
                Text(
                  'Scadenza: ${_formatDate(prescription.expiryDate)}',
                  style: theme.bodySmall,
                ),
              ],
            ),

            const SizedBox(height: AppSpacing.lg),
            const Divider(),
            const SizedBox(height: AppSpacing.lg),

            // Remaining packages
            Text(
              '${prescription.remainingPackages} confezioni rimaste su ${prescription.totalPackages}',
              style: theme.bodyMedium?.copyWith(fontWeight: FontWeight.w500),
            ),

            const SizedBox(height: AppSpacing.md),

            // Packages progress bar
            ClipRRect(
              borderRadius: BorderRadius.circular(4),
              child: SizedBox(
                height: 8,
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    return Stack(
                      children: [
                        Container(
                          width: double.infinity,
                          height: 8,
                          color: AppColors.border,
                        ),
                        AnimatedContainer(
                          duration: const Duration(milliseconds: 400),
                          curve: Curves.easeOut,
                          width: constraints.maxWidth * (1 - packageRatio),
                          height: 8,
                          decoration: BoxDecoration(
                            color: typeColor,
                            borderRadius: BorderRadius.circular(4),
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ),
            ),

            const SizedBox(height: AppSpacing.sm),

            // Package count indicators
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: List.generate(prescription.totalPackages, (i) {
                final isUsed = i < usedPackages;
                return Container(
                  width: 28,
                  height: 28,
                  decoration: BoxDecoration(
                    color: isUsed
                        ? AppColors.muted.withValues(alpha: 0.15)
                        : typeColor.withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(6),
                    border: Border.all(
                      color: isUsed
                          ? AppColors.muted.withValues(alpha: 0.3)
                          : typeColor.withValues(alpha: 0.4),
                      width: 1,
                    ),
                  ),
                  child: Center(
                    child: Icon(
                      isUsed ? Icons.check : Icons.inventory_2_outlined,
                      size: 14,
                      color: isUsed ? AppColors.muted : typeColor,
                    ),
                  ),
                );
              }),
            ),
          ],
        ),
      ),
    );
  }

  String _formatDate(DateTime date) {
    return '${date.day.toString().padLeft(2, '0')}/${date.month.toString().padLeft(2, '0')}/${date.year}';
  }
}

// ---------------------------------------------------------------------------
// Doctor Card
// ---------------------------------------------------------------------------

class _DoctorCard extends StatelessWidget {
  final Doctor doctor;
  final String medicationName;

  const _DoctorCard({
    required this.doctor,
    required this.medicationName,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).textTheme;
    final fullName = [doctor.name, doctor.surname]
        .where((s) => s != null && s.isNotEmpty)
        .join(' ');

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Doctor name + specialization
            Row(
              children: [
                Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: AppColors.blue.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(AppRadius.section),
                  ),
                  child: const Icon(
                    Icons.person,
                    color: AppColors.blue,
                    size: 22,
                  ),
                ),
                const SizedBox(width: AppSpacing.md),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Dott. $fullName',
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
              ],
            ),

            const SizedBox(height: AppSpacing.lg),

            // Phone
            if (doctor.phone != null && doctor.phone!.isNotEmpty)
              _ContactRow(
                icon: Icons.phone_outlined,
                label: doctor.phone!,
                onTap: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('Chiama ${doctor.phone} (placeholder)'),
                    ),
                  );
                },
              ),

            // Email
            if (doctor.email != null && doctor.email!.isNotEmpty)
              _ContactRow(
                icon: Icons.email_outlined,
                label: doctor.email!,
                onTap: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('Scrivi a ${doctor.email} (placeholder)'),
                    ),
                  );
                },
              ),

            const SizedBox(height: AppSpacing.lg),

            // Richiedi rinnovo button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () {
                  _showRenewalMessage(context, doctor, medicationName);
                },
                icon: const Icon(Icons.send, size: 18),
                label: const Text('Richiedi rinnovo'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showRenewalMessage(
      BuildContext context, Doctor doctor, String medicationName) {
    final template = doctor.prescriptionMessageTemplate ??
        'Gentile Dottore,\nle scrivo per richiedere il rinnovo della ricetta per $medicationName.\nCordiali saluti.';
    final message = template.replaceAll('{farmaco}', medicationName);

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (ctx) {
        return Padding(
          padding: EdgeInsets.only(
            left: AppSpacing.lg,
            right: AppSpacing.lg,
            top: AppSpacing.lg,
            bottom: MediaQuery.of(ctx).viewInsets.bottom + AppSpacing.xl,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Messaggio di rinnovo',
                style: Theme.of(ctx).textTheme.titleMedium,
              ),
              const SizedBox(height: AppSpacing.md),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(AppSpacing.lg),
                  child: Text(
                    message,
                    style: Theme.of(ctx).textTheme.bodyMedium,
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.lg),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => Navigator.of(ctx).pop(),
                      child: const Text('Annulla'),
                    ),
                  ),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: () {
                        Navigator.of(ctx).pop();
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Messaggio inviato (placeholder)'),
                          ),
                        );
                      },
                      icon: const Icon(Icons.send, size: 16),
                      label: const Text('Invia'),
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}

// ---------------------------------------------------------------------------
// Contact Row
// ---------------------------------------------------------------------------

class _ContactRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _ContactRow({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(AppRadius.button),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
        child: Row(
          children: [
            Icon(icon, size: 18, color: AppColors.blue),
            const SizedBox(width: AppSpacing.md),
            Expanded(
              child: Text(
                label,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: AppColors.blue,
                    ),
              ),
            ),
            Icon(
              Icons.chevron_right,
              size: 16,
              color: AppColors.muted.withValues(alpha: 0.5),
            ),
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Prescription Empty State
// ---------------------------------------------------------------------------

class _PrescriptionEmptyState extends StatelessWidget {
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
                color: AppColors.blue.withValues(alpha: 0.1),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.description_outlined,
                size: 36,
                color: AppColors.blue,
              ),
            ),
            const SizedBox(height: AppSpacing.lg),
            Text(
              'Nessuna ricetta',
              style: theme.titleMedium,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: AppSpacing.sm),
            Text(
              'Aggiungi una ricetta per gestire le prescrizioni e i rinnovi.',
              style: theme.bodyMedium?.copyWith(color: AppColors.muted),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: AppSpacing.xl),
            ElevatedButton.icon(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Aggiungi ricetta (placeholder)'),
                  ),
                );
              },
              icon: const Icon(Icons.add, size: 18),
              label: const Text('Aggiungi ricetta'),
            ),
          ],
        ),
      ),
    );
  }
}

// ===========================================================================
// Tab 3 — Impostazioni (Settings)
// ===========================================================================

class _ImpostazioniTab extends StatefulWidget {
  final Medication medication;

  const _ImpostazioniTab({required this.medication});

  @override
  State<_ImpostazioniTab> createState() => _ImpostazioniTabState();
}

class _ImpostazioniTabState extends State<_ImpostazioniTab> {
  late bool _isActiveTracking;
  late bool _notificationsEnabled;
  late int _snoozeMinutes;
  late Importance _selectedImportance;
  late bool _isPaused;

  @override
  void initState() {
    super.initState();
    _isActiveTracking = widget.medication.trackingMode == TrackingMode.active;
    _isPaused = widget.medication.isPaused;

    final firstSchedule = widget.medication.schedules.isNotEmpty
        ? widget.medication.schedules.first
        : null;
    _notificationsEnabled = firstSchedule != null &&
        !firstSchedule.notificationsSilenced;
    _snoozeMinutes = firstSchedule?.snoozeMinutes ?? 10;
    _selectedImportance = firstSchedule?.importance ?? Importance.standard;
  }

  // Mock dose history
  List<_MockDoseEvent> get _mockDoseHistory => [
        _MockDoseEvent(
          time: DateTime.now().subtract(const Duration(hours: 2)),
          status: 'Assunta',
          icon: Icons.check_circle,
          color: AppColors.supplyOk,
        ),
        _MockDoseEvent(
          time: DateTime.now().subtract(const Duration(hours: 14)),
          status: 'Assunta',
          icon: Icons.check_circle,
          color: AppColors.supplyOk,
        ),
        _MockDoseEvent(
          time: DateTime.now().subtract(const Duration(hours: 26)),
          status: 'Saltata',
          icon: Icons.cancel,
          color: AppColors.supplyWarn,
        ),
        _MockDoseEvent(
          time: DateTime.now().subtract(const Duration(hours: 38)),
          status: 'Assunta',
          icon: Icons.check_circle,
          color: AppColors.supplyOk,
        ),
        _MockDoseEvent(
          time: DateTime.now().subtract(const Duration(hours: 50)),
          status: 'Assunta',
          icon: Icons.check_circle,
          color: AppColors.supplyOk,
        ),
      ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).textTheme;

    return ListView(
      padding: const EdgeInsets.all(AppSpacing.lg),
      children: [
        // ------- Tracking mode toggle -------
        Text('Modalita di tracciamento', style: theme.titleMedium),
        const SizedBox(height: AppSpacing.md),

        Card(
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.lg),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      _isActiveTracking ? 'Attivo' : 'Passivo',
                      style: theme.titleSmall,
                    ),
                    Switch(
                      value: _isActiveTracking,
                      activeTrackColor: AppColors.teal,
                      onChanged: (val) {
                        setState(() => _isActiveTracking = val);
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              val
                                  ? 'Tracciamento attivo abilitato'
                                  : 'Tracciamento passivo abilitato',
                            ),
                          ),
                        );
                      },
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  _isActiveTracking
                      ? 'Dovrai confermare ogni assunzione manualmente.'
                      : 'Le dosi verranno registrate automaticamente agli orari programmati.',
                  style: theme.bodySmall,
                ),
              ],
            ),
          ),
        ),

        const SizedBox(height: AppSpacing.xl),

        // ------- Notification settings -------
        Text('Notifiche', style: theme.titleMedium),
        const SizedBox(height: AppSpacing.md),

        Card(
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.lg),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Toggle notifications
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        const Icon(Icons.notifications_outlined, size: 20),
                        const SizedBox(width: AppSpacing.sm),
                        Text('Notifiche attive', style: theme.titleSmall),
                      ],
                    ),
                    Switch(
                      value: _notificationsEnabled,
                      activeTrackColor: AppColors.teal,
                      onChanged: (val) {
                        setState(() => _notificationsEnabled = val);
                      },
                    ),
                  ],
                ),

                if (_notificationsEnabled) ...[
                  const Divider(height: AppSpacing.xl),

                  // Snooze duration
                  Text('Durata snooze', style: theme.labelMedium),
                  const SizedBox(height: AppSpacing.sm),
                  Wrap(
                    spacing: AppSpacing.sm,
                    children: [5, 10, 15, 30].map((minutes) {
                      final isSelected = _snoozeMinutes == minutes;
                      return ChoiceChip(
                        label: Text('$minutes min'),
                        selected: isSelected,
                        selectedColor: AppColors.teal.withValues(alpha: 0.12),
                        checkmarkColor: AppColors.teal,
                        side: BorderSide(
                          color:
                              isSelected ? AppColors.teal : AppColors.border,
                          width: isSelected ? 1.5 : 0.5,
                        ),
                        onSelected: (_) {
                          setState(() => _snoozeMinutes = minutes);
                        },
                      );
                    }).toList(),
                  ),

                  const SizedBox(height: AppSpacing.lg),

                  // Importance level
                  Text('Livello di importanza', style: theme.labelMedium),
                  const SizedBox(height: AppSpacing.sm),
                  Wrap(
                    spacing: AppSpacing.sm,
                    children: Importance.values.map((imp) {
                      final isSelected = _selectedImportance == imp;
                      final impColor = _importanceColor(imp);
                      return ChoiceChip(
                        label: Text(_importanceLabel(imp)),
                        selected: isSelected,
                        selectedColor: impColor.withValues(alpha: 0.12),
                        checkmarkColor: impColor,
                        side: BorderSide(
                          color: isSelected ? impColor : AppColors.border,
                          width: isSelected ? 1.5 : 0.5,
                        ),
                        onSelected: (_) {
                          setState(() => _selectedImportance = imp);
                        },
                      );
                    }).toList(),
                  ),
                ],
              ],
            ),
          ),
        ),

        const SizedBox(height: AppSpacing.xl),

        // ------- Pause medication -------
        Text('Stato del farmaco', style: theme.titleMedium),
        const SizedBox(height: AppSpacing.md),

        Card(
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.lg),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Icon(
                          Icons.pause_circle_outline,
                          size: 20,
                          color: _isPaused
                              ? AppColors.supplyWarn
                              : AppColors.muted,
                        ),
                        const SizedBox(width: AppSpacing.sm),
                        Text('In pausa', style: theme.titleSmall),
                      ],
                    ),
                    Switch(
                      value: _isPaused,
                      activeTrackColor: AppColors.supplyWarn,
                      onChanged: (val) {
                        setState(() => _isPaused = val);
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              val
                                  ? 'Farmaco messo in pausa'
                                  : 'Farmaco riattivato',
                            ),
                          ),
                        );
                      },
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  'Mettere in pausa il farmaco disattiva tutte le notifiche e il tracciamento. La scorta non viene modificata.',
                  style: theme.bodySmall,
                ),
              ],
            ),
          ),
        ),

        const SizedBox(height: AppSpacing.md),

        // Archive medication button
        SizedBox(
          width: double.infinity,
          child: OutlinedButton.icon(
            onPressed: () => _showArchiveDialog(context),
            icon: const Icon(Icons.archive_outlined, size: 18),
            label: const Text('Archivia farmaco'),
            style: OutlinedButton.styleFrom(
              foregroundColor: AppColors.muted,
              side: const BorderSide(color: AppColors.border, width: 1),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(AppRadius.button),
              ),
            ),
          ),
        ),

        const SizedBox(height: AppSpacing.xl),

        // ------- Dose history -------
        Text('Ultime assunzioni', style: theme.titleMedium),
        const SizedBox(height: AppSpacing.md),

        Card(
          child: Column(
            children: _mockDoseHistory.asMap().entries.map((entry) {
              final index = entry.key;
              final event = entry.value;
              return Column(
                children: [
                  _DoseHistoryRow(event: event),
                  if (index < _mockDoseHistory.length - 1)
                    const Divider(
                      indent: AppSpacing.lg + 28,
                      endIndent: AppSpacing.lg,
                    ),
                ],
              );
            }).toList(),
          ),
        ),

        const SizedBox(height: AppSpacing.xl),

        // ------- Delete medication button -------
        SizedBox(
          width: double.infinity,
          child: OutlinedButton.icon(
            onPressed: () => _showDeleteDialog(context),
            icon: const Icon(Icons.delete_forever_outlined, size: 18),
            label: const Text('Elimina farmaco'),
            style: OutlinedButton.styleFrom(
              foregroundColor: AppColors.supplyCritical,
              side: const BorderSide(
                  color: AppColors.supplyCritical, width: 1),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(AppRadius.button),
              ),
            ),
          ),
        ),

        const SizedBox(height: AppSpacing.xxl),
      ],
    );
  }

  void _showArchiveDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Archivia farmaco'),
        content: const Text(
          'Il farmaco verra spostato nell\'archivio. Potrai ripristinarlo in qualsiasi momento.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text('Annulla'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.of(ctx).pop();
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Farmaco archiviato (placeholder)'),
                ),
              );
            },
            child: const Text('Archivia'),
          ),
        ],
      ),
    );
  }

  void _showDeleteDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Elimina farmaco'),
        content: const Text(
          'Sei sicuro di voler eliminare questo farmaco? Questa azione non puo essere annullata.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text('Annulla'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.of(ctx).pop();
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Farmaco eliminato (placeholder)'),
                ),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.supplyCritical,
            ),
            child: const Text('Elimina'),
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Mock Dose Event (placeholder)
// ---------------------------------------------------------------------------

class _MockDoseEvent {
  final DateTime time;
  final String status;
  final IconData icon;
  final Color color;

  const _MockDoseEvent({
    required this.time,
    required this.status,
    required this.icon,
    required this.color,
  });
}

// ---------------------------------------------------------------------------
// Dose History Row
// ---------------------------------------------------------------------------

class _DoseHistoryRow extends StatelessWidget {
  final _MockDoseEvent event;

  const _DoseHistoryRow({required this.event});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).textTheme;
    final now = DateTime.now();
    final diff = now.difference(event.time);

    String timeLabel;
    if (diff.inMinutes < 60) {
      timeLabel = '${diff.inMinutes} min fa';
    } else if (diff.inHours < 24) {
      timeLabel = '${diff.inHours} ore fa';
    } else {
      final days = diff.inDays;
      timeLabel = '$days giorn${days == 1 ? 'o' : 'i'} fa';
    }

    final hourStr =
        '${event.time.hour.toString().padLeft(2, '0')}:${event.time.minute.toString().padLeft(2, '0')}';

    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.lg,
        vertical: AppSpacing.md,
      ),
      child: Row(
        children: [
          Icon(event.icon, size: 20, color: event.color),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  event.status,
                  style: theme.bodyMedium?.copyWith(fontWeight: FontWeight.w500),
                ),
                Text(
                  hourStr,
                  style: theme.bodySmall,
                ),
              ],
            ),
          ),
          Text(
            timeLabel,
            style: theme.labelSmall?.copyWith(color: AppColors.muted),
          ),
        ],
      ),
    );
  }
}
