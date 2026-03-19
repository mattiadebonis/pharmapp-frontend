import 'dart:typed_data';

import 'package:intl/intl.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

import '../../models/models.dart';

// ---------------------------------------------------------------------------
// Export config
// ---------------------------------------------------------------------------

enum ExportPeriod { lastMonth, last3Months, last6Months, allTime }

class ExportConfig {
  final ExportPeriod period;
  final bool includeActiveMeds;
  final bool includePausedMeds;
  final bool includeAdherence;
  final bool includeSupplyDetails;
  final bool includePrescriptions;
  final bool includeDoctorNotes;

  const ExportConfig({
    this.period = ExportPeriod.lastMonth,
    this.includeActiveMeds = true,
    this.includePausedMeds = false,
    this.includeAdherence = true,
    this.includeSupplyDetails = true,
    this.includePrescriptions = false,
    this.includeDoctorNotes = false,
  });
}

// ---------------------------------------------------------------------------
// PDF Generator
// ---------------------------------------------------------------------------

class PdfGenerator {
  static const _headerColor = PdfColor.fromInt(0xFF1A1814);
  static const _tealColor = PdfColor.fromInt(0xFF1D9E75);
  static const _mutedColor = PdfColor.fromInt(0xFFAAA59E);
  static const _okColor = PdfColor.fromInt(0xFF0F6E56);
  static const _warnColor = PdfColor.fromInt(0xFF854F0B);
  static const _criticalColor = PdfColor.fromInt(0xFFA32D2D);

  /// Generate a PDF document from medication data.
  static Future<Uint8List> generate({
    required List<Medication> medications,
    required List<Doctor> doctors,
    required ExportConfig config,
    String? patientName,
  }) async {
    final pdf = pw.Document(
      title: 'Scheda Farmaci - Pharma Reminder',
      author: 'Pharma Reminder',
    );

    final dateFormat = DateFormat('dd/MM/yyyy');
    final now = DateTime.now();

    // Filter medications
    final activeMeds =
        medications.where((m) => !m.isPaused && !m.isArchived).toList();
    final pausedMeds =
        medications.where((m) => m.isPaused && !m.isArchived).toList();

    pdf.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a4,
        margin: const pw.EdgeInsets.all(40),
        header: (context) =>
            _buildHeader(patientName, dateFormat.format(now)),
        footer: (context) => _buildFooter(context),
        build: (context) => [
          // Summary section
          _buildSummarySection(activeMeds, pausedMeds),
          pw.SizedBox(height: 20),

          // Active medications table
          if (config.includeActiveMeds && activeMeds.isNotEmpty) ...[
            _buildSectionTitle('Farmaci Attivi'),
            _buildMedicationsTable(activeMeds, dateFormat, config),
            pw.SizedBox(height: 16),
          ],

          // Paused medications
          if (config.includePausedMeds && pausedMeds.isNotEmpty) ...[
            _buildSectionTitle('Farmaci in Pausa'),
            _buildMedicationsTable(pausedMeds, dateFormat, config),
            pw.SizedBox(height: 16),
          ],

          // Supply details
          if (config.includeSupplyDetails) ...[
            _buildSectionTitle('Dettaglio Scorte'),
            _buildSupplySection(activeMeds),
            pw.SizedBox(height: 16),
          ],

          // Prescriptions
          if (config.includePrescriptions) ...[
            _buildSectionTitle('Ricette Attive'),
            _buildPrescriptionsSection(activeMeds, doctors, dateFormat),
            pw.SizedBox(height: 16),
          ],

          // Disclaimer
          pw.SizedBox(height: 24),
          _buildDisclaimer(),
        ],
      ),
    );

    return pdf.save();
  }

  // ---------------------------------------------------------------------------
  // Header
  // ---------------------------------------------------------------------------

  static pw.Widget _buildHeader(String? patientName, String date) {
    return pw.Container(
      padding: const pw.EdgeInsets.only(bottom: 12),
      decoration: const pw.BoxDecoration(
        border: pw.Border(
          bottom: pw.BorderSide(color: _headerColor, width: 2),
        ),
      ),
      child: pw.Row(
        mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
        children: [
          pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              pw.Text(
                'Scheda Farmaci',
                style: pw.TextStyle(
                  fontSize: 22,
                  fontWeight: pw.FontWeight.bold,
                  color: _headerColor,
                ),
              ),
              if (patientName != null)
                pw.Text(
                  patientName,
                  style: pw.TextStyle(fontSize: 14, color: _mutedColor),
                ),
            ],
          ),
          pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.end,
            children: [
              pw.Text(
                'Pharma Reminder',
                style: pw.TextStyle(
                  fontSize: 12,
                  color: _tealColor,
                  fontWeight: pw.FontWeight.bold,
                ),
              ),
              pw.Text(
                'Generato il $date',
                style: pw.TextStyle(fontSize: 10, color: _mutedColor),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // Footer
  // ---------------------------------------------------------------------------

  static pw.Widget _buildFooter(pw.Context context) {
    return pw.Container(
      padding: const pw.EdgeInsets.only(top: 8),
      decoration: const pw.BoxDecoration(
        border: pw.Border(
          top: pw.BorderSide(color: _mutedColor, width: 0.5),
        ),
      ),
      child: pw.Row(
        mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
        children: [
          pw.Text(
            'Pharma Reminder — Documento informativo, non sostituisce il parere medico',
            style: pw.TextStyle(fontSize: 8, color: _mutedColor),
          ),
          pw.Text(
            'Pagina ${context.pageNumber} di ${context.pagesCount}',
            style: pw.TextStyle(fontSize: 8, color: _mutedColor),
          ),
        ],
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // Summary
  // ---------------------------------------------------------------------------

  static pw.Widget _buildSummarySection(
    List<Medication> active,
    List<Medication> paused,
  ) {
    final ok = active.where((m) {
      final s = m.supply;
      if (s == null) return true;
      final rate = _dailyRate(m);
      return s.estimatedDaysRemaining(rate) > s.refillThresholdDays;
    }).length;

    final warning = active.where((m) {
      final s = m.supply;
      if (s == null) return false;
      final rate = _dailyRate(m);
      final days = s.estimatedDaysRemaining(rate);
      return days > 0 && days <= s.refillThresholdDays;
    }).length;

    final critical = active.where((m) {
      final s = m.supply;
      if (s == null) return false;
      return s.estimatedDaysRemaining(_dailyRate(m)) <= 0;
    }).length;

    return pw.Container(
      padding: const pw.EdgeInsets.all(16),
      decoration: pw.BoxDecoration(
        color: const PdfColor.fromInt(0xFFF5F5F3),
        borderRadius: pw.BorderRadius.circular(8),
      ),
      child: pw.Row(
        mainAxisAlignment: pw.MainAxisAlignment.spaceAround,
        children: [
          _summaryBadge('${active.length}', 'Attivi', _tealColor),
          _summaryBadge('$ok', 'OK', _okColor),
          _summaryBadge('$warning', 'In esaurimento', _warnColor),
          _summaryBadge('$critical', 'Esauriti', _criticalColor),
          _summaryBadge('${paused.length}', 'In pausa', _mutedColor),
        ],
      ),
    );
  }

  static pw.Widget _summaryBadge(String count, String label, PdfColor color) {
    return pw.Column(
      children: [
        pw.Text(
          count,
          style: pw.TextStyle(
            fontSize: 24,
            fontWeight: pw.FontWeight.bold,
            color: color,
          ),
        ),
        pw.SizedBox(height: 4),
        pw.Text(
          label,
          style: pw.TextStyle(fontSize: 10, color: _mutedColor),
        ),
      ],
    );
  }

  // ---------------------------------------------------------------------------
  // Section title
  // ---------------------------------------------------------------------------

  static pw.Widget _buildSectionTitle(String title) {
    return pw.Padding(
      padding: const pw.EdgeInsets.only(bottom: 8),
      child: pw.Text(
        title,
        style: pw.TextStyle(
          fontSize: 16,
          fontWeight: pw.FontWeight.bold,
          color: _headerColor,
        ),
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // Medications table
  // ---------------------------------------------------------------------------

  static pw.Widget _buildMedicationsTable(
    List<Medication> meds,
    DateFormat dateFormat,
    ExportConfig config,
  ) {
    return pw.TableHelper.fromTextArray(
      headerStyle: pw.TextStyle(
        fontSize: 10,
        fontWeight: pw.FontWeight.bold,
        color: PdfColors.white,
      ),
      headerDecoration: const pw.BoxDecoration(color: _headerColor),
      cellStyle: const pw.TextStyle(fontSize: 9),
      cellPadding: const pw.EdgeInsets.symmetric(horizontal: 6, vertical: 4),
      cellAlignments: {
        0: pw.Alignment.centerLeft,
        1: pw.Alignment.centerLeft,
        2: pw.Alignment.center,
        3: pw.Alignment.center,
      },
      headers: ['Farmaco', 'Posologia', 'Scorte (gg)', 'Modalita'],
      data: meds.map((m) {
        final schedule = m.schedules.isNotEmpty ? m.schedules.first : null;
        final posology = schedule != null
            ? '${schedule.pillsPerDose.toStringAsFixed(schedule.pillsPerDose == schedule.pillsPerDose.roundToDouble() ? 0 : 1)} '
                'cp x ${schedule.times.length}/die'
            : '\u2014';
        final supply = m.supply;
        final daysLeft = supply != null
            ? '${supply.estimatedDaysRemaining(_dailyRate(m))}'
            : '\u2014';
        final mode =
            m.trackingMode == TrackingMode.active ? 'Attivo' : 'Passivo';

        return [m.name, posology, daysLeft, mode];
      }).toList(),
    );
  }

  // ---------------------------------------------------------------------------
  // Supply section
  // ---------------------------------------------------------------------------

  static pw.Widget _buildSupplySection(List<Medication> meds) {
    final medsWithSupply = meds.where((m) => m.supply != null).toList();
    if (medsWithSupply.isEmpty) {
      return pw.Text(
        'Nessun dato scorte disponibile.',
        style: pw.TextStyle(fontSize: 10, color: _mutedColor),
      );
    }

    return pw.Column(
      children: medsWithSupply.map((m) {
        final s = m.supply!;
        final rate = _dailyRate(m);
        final days = s.estimatedDaysRemaining(rate);
        final barColor = days <= 0
            ? _criticalColor
            : days <= s.refillThresholdDays
                ? _warnColor
                : _okColor;
        final ratio = s.pillsAtPurchase > 0
            ? (s.currentPills / s.pillsAtPurchase).clamp(0.0, 1.0)
            : 0.0;

        return pw.Container(
          margin: const pw.EdgeInsets.only(bottom: 8),
          child: pw.Row(
            children: [
              pw.SizedBox(
                width: 120,
                child: pw.Text(m.name, style: const pw.TextStyle(fontSize: 10)),
              ),
              pw.Expanded(
                child: pw.Stack(
                  children: [
                    pw.Container(
                      height: 8,
                      decoration: pw.BoxDecoration(
                        color: const PdfColor.fromInt(0xFFEDEBE6),
                        borderRadius: pw.BorderRadius.circular(4),
                      ),
                    ),
                    pw.Container(
                      height: 8,
                      width: ratio * 200,
                      decoration: pw.BoxDecoration(
                        color: barColor,
                        borderRadius: pw.BorderRadius.circular(4),
                      ),
                    ),
                  ],
                ),
              ),
              pw.SizedBox(width: 8),
              pw.Text(
                '$days gg',
                style: pw.TextStyle(
                  fontSize: 10,
                  color: barColor,
                  fontWeight: pw.FontWeight.bold,
                ),
              ),
            ],
          ),
        );
      }).toList(),
    );
  }

  // ---------------------------------------------------------------------------
  // Prescriptions
  // ---------------------------------------------------------------------------

  static pw.Widget _buildPrescriptionsSection(
    List<Medication> meds,
    List<Doctor> doctors,
    DateFormat dateFormat,
  ) {
    final medsWithRx = meds.where((m) => m.prescriptions.isNotEmpty).toList();
    if (medsWithRx.isEmpty) {
      return pw.Text(
        'Nessuna ricetta attiva.',
        style: pw.TextStyle(fontSize: 10, color: _mutedColor),
      );
    }

    return pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: medsWithRx.expand((m) {
        return m.prescriptions.map((rx) {
          final doctor =
              doctors.where((d) => d.id == rx.doctorId).firstOrNull;
          final typeName = switch (rx.prescriptionType) {
            PrescriptionType.ricettaRossa => 'Ricetta Rossa',
            PrescriptionType.ricettaBianca => 'Ricetta Bianca',
            PrescriptionType.specialist => 'Specialistica',
          };
          return pw.Container(
            margin: const pw.EdgeInsets.only(bottom: 6),
            padding: const pw.EdgeInsets.all(8),
            decoration: pw.BoxDecoration(
              border: pw.Border.all(color: _mutedColor, width: 0.5),
              borderRadius: pw.BorderRadius.circular(4),
            ),
            child: pw.Column(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              children: [
                pw.Text(
                  '${m.name} \u2014 $typeName',
                  style: pw.TextStyle(
                    fontSize: 10,
                    fontWeight: pw.FontWeight.bold,
                  ),
                ),
                pw.Text(
                  'Scade: ${dateFormat.format(rx.expiryDate)} | '
                  'Confezioni: ${rx.remainingPackages}/${rx.totalPackages}',
                  style: const pw.TextStyle(fontSize: 9),
                ),
                if (doctor != null)
                  pw.Text(
                    'Medico: ${doctor.name} ${doctor.surname ?? ""}',
                    style: pw.TextStyle(fontSize: 9, color: _mutedColor),
                  ),
              ],
            ),
          );
        });
      }).toList(),
    );
  }

  // ---------------------------------------------------------------------------
  // Disclaimer
  // ---------------------------------------------------------------------------

  static pw.Widget _buildDisclaimer() {
    return pw.Container(
      padding: const pw.EdgeInsets.all(12),
      decoration: pw.BoxDecoration(
        color: const PdfColor.fromInt(0xFFFFF3CD),
        borderRadius: pw.BorderRadius.circular(6),
      ),
      child: pw.Text(
        'Questo documento e generato automaticamente da Pharma Reminder ed ha '
        'valore puramente informativo. Non sostituisce il parere del medico '
        'curante. Consultare sempre il proprio medico per qualsiasi decisione '
        'terapeutica.',
        style: const pw.TextStyle(fontSize: 8),
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // Helpers
  // ---------------------------------------------------------------------------

  static double _dailyRate(Medication m) {
    double total = 0;
    for (final s in m.schedules) {
      if (!s.isActive) continue;
      total += s.pillsPerDose * s.times.length;
    }
    return total > 0 ? total : 1;
  }
}
