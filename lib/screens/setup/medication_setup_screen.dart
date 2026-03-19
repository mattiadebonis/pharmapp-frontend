import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';

import '../../models/models.dart';
import '../../theme/app_theme.dart';

// ---------------------------------------------------------------------------
// Form data
// ---------------------------------------------------------------------------

class MedicationFormData {
  String name = '';
  String? principle;
  String color = '#1D9E75'; // default teal
  MedicationCategory category = MedicationCategory.farmaco;
  ScheduleType scheduleType = ScheduleType.scheduled;
  List<TimeOfDay> times = [const TimeOfDay(hour: 8, minute: 0)];
  double pillsPerDose = 1;
  int? maxPerDay;
  int? minIntervalHours;
  String? condition;
  Importance importance = Importance.standard;
  int packageUnits = 30;
  double currentPills = 30;
  int refillThresholdDays = 7;
  TrackingMode trackingMode = TrackingMode.passive;

  // -- Scheduled sub-options --
  FrequencyMode frequencyMode = FrequencyMode.everyDay;
  Set<int> selectedWeekdays = {}; // 1=Mon..7=Sun
  int everyXDays = 2;
}

/// Frequency mode for scheduled medications.
enum FrequencyMode { everyDay, specificDays, everyXDays }

// ---------------------------------------------------------------------------
// Color palette
// ---------------------------------------------------------------------------

const List<_PaletteColor> _colorPalette = [
  _PaletteColor('Teal', '#1D9E75', Color(0xFF1D9E75)),
  _PaletteColor('Blu', '#2B7DD4', Color(0xFF2B7DD4)),
  _PaletteColor('Rosa', '#D4537E', Color(0xFFD4537E)),
  _PaletteColor('Ambra', '#EF9F27', Color(0xFFEF9F27)),
  _PaletteColor('Rosso', '#C0392B', Color(0xFFC0392B)),
  _PaletteColor('Viola', '#8E44AD', Color(0xFF8E44AD)),
  _PaletteColor('Arancio', '#E67E22', Color(0xFFE67E22)),
  _PaletteColor('Grigio', '#7F8C8D', Color(0xFF7F8C8D)),
];

class _PaletteColor {
  final String label;
  final String hex;
  final Color color;
  const _PaletteColor(this.label, this.hex, this.color);
}

// ---------------------------------------------------------------------------
// Main Screen
// ---------------------------------------------------------------------------

class MedicationSetupScreen extends ConsumerStatefulWidget {
  const MedicationSetupScreen({super.key});

  @override
  ConsumerState<MedicationSetupScreen> createState() =>
      _MedicationSetupScreenState();
}

class _MedicationSetupScreenState
    extends ConsumerState<MedicationSetupScreen> {
  final PageController _pageController = PageController();
  int _currentStep = 0;
  final MedicationFormData _formData = MedicationFormData();

  static const int _totalSteps = 4;

  void _goToStep(int step) {
    if (step < 0 || step >= _totalSteps) return;
    setState(() => _currentStep = step);
    _pageController.animateToPage(
      step,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  void _nextStep() => _goToStep(_currentStep + 1);
  void _prevStep() => _goToStep(_currentStep - 1);

  void _onSave() {
    // TODO: dispatch save via provider
    context.go('/cabinet');
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).textTheme;

    return Scaffold(
      backgroundColor: AppColors.cream,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            if (_currentStep > 0) {
              _prevStep();
            } else {
              context.pop();
            }
          },
        ),
        title: Text('Nuovo farmaco', style: theme.titleLarge),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: AppSpacing.lg),
            child: Center(
              child: Text(
                '${_currentStep + 1}/$_totalSteps',
                style: theme.labelMedium?.copyWith(color: AppColors.muted),
              ),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          // Step indicator
          _StepIndicator(
            currentStep: _currentStep,
            totalSteps: _totalSteps,
          ),

          // Page content
          Expanded(
            child: PageView(
              controller: _pageController,
              physics: const NeverScrollableScrollPhysics(),
              onPageChanged: (index) {
                setState(() => _currentStep = index);
              },
              children: [
                _Step1NameColorType(
                  formData: _formData,
                  onChanged: () => setState(() {}),
                  onNext: _nextStep,
                ),
                _Step2Posology(
                  formData: _formData,
                  onChanged: () => setState(() {}),
                  onNext: _nextStep,
                ),
                _Step3Supply(
                  formData: _formData,
                  onChanged: () => setState(() {}),
                  onNext: _nextStep,
                ),
                _Step4Confirmation(
                  formData: _formData,
                  onEditStep: _goToStep,
                  onSave: _onSave,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Step Indicator
// ---------------------------------------------------------------------------

class _StepIndicator extends StatelessWidget {
  final int currentStep;
  final int totalSteps;

  const _StepIndicator({
    required this.currentStep,
    required this.totalSteps,
  });

  static const List<String> _labels = [
    'Nome',
    'Posologia',
    'Scorte',
    'Conferma',
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).textTheme;

    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.xl,
        vertical: AppSpacing.md,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: List.generate(totalSteps, (index) {
          final isActive = index == currentStep;
          final isCompleted = index < currentStep;

          return Expanded(
            child: Row(
              children: [
                if (index > 0)
                  Expanded(
                    child: Container(
                      height: 1,
                      color: isCompleted || isActive
                          ? AppColors.teal
                          : AppColors.border,
                    ),
                  ),
                Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      width: isActive ? 12 : 8,
                      height: isActive ? 12 : 8,
                      decoration: BoxDecoration(
                        color: isActive || isCompleted
                            ? AppColors.teal
                            : AppColors.border,
                        shape: BoxShape.circle,
                      ),
                    ),
                    const Gap(AppSpacing.xs),
                    Text(
                      _labels[index],
                      style: theme.labelSmall?.copyWith(
                        color: isActive ? AppColors.teal : AppColors.muted,
                        fontWeight:
                            isActive ? FontWeight.w600 : FontWeight.w400,
                        fontSize: 10,
                      ),
                    ),
                  ],
                ),
                if (index < totalSteps - 1)
                  Expanded(
                    child: Container(
                      height: 1,
                      color: isCompleted ? AppColors.teal : AppColors.border,
                    ),
                  ),
              ],
            ),
          );
        }),
      ),
    );
  }
}

// ===========================================================================
// STEP 1 — Nome + Colore + Tipo
// ===========================================================================

class _Step1NameColorType extends StatefulWidget {
  final MedicationFormData formData;
  final VoidCallback onChanged;
  final VoidCallback onNext;

  const _Step1NameColorType({
    required this.formData,
    required this.onChanged,
    required this.onNext,
  });

  @override
  State<_Step1NameColorType> createState() => _Step1NameColorTypeState();
}

class _Step1NameColorTypeState extends State<_Step1NameColorType> {
  late final TextEditingController _nameCtrl;
  late final TextEditingController _principleCtrl;

  @override
  void initState() {
    super.initState();
    _nameCtrl = TextEditingController(text: widget.formData.name);
    _principleCtrl =
        TextEditingController(text: widget.formData.principle ?? '');
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _principleCtrl.dispose();
    super.dispose();
  }

  bool get _canProceed => widget.formData.name.trim().isNotEmpty;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).textTheme;

    return ListView(
      padding: const EdgeInsets.all(AppSpacing.lg),
      children: [
        // Section: Name
        Text('Nome del farmaco', style: theme.titleSmall),
        const Gap(AppSpacing.sm),
        TextField(
          controller: _nameCtrl,
          autofocus: true,
          textCapitalization: TextCapitalization.sentences,
          decoration: const InputDecoration(
            hintText: 'es. Tachipirina, Vitamina D...',
          ),
          onChanged: (val) {
            widget.formData.name = val;
            widget.onChanged();
            setState(() {});
          },
        ),

        const Gap(AppSpacing.xl),

        // Section: Color
        Text('Colore', style: theme.titleSmall),
        const Gap(AppSpacing.sm),
        _ColorPicker(
          selectedHex: widget.formData.color,
          onSelected: (hex) {
            setState(() {
              widget.formData.color = hex;
            });
            widget.onChanged();
          },
        ),

        const Gap(AppSpacing.xl),

        // Section: Category
        Text('Tipo', style: theme.titleSmall),
        const Gap(AppSpacing.sm),
        Row(
          children: MedicationCategory.values.map((cat) {
            final isSelected = widget.formData.category == cat;
            return Padding(
              padding: const EdgeInsets.only(right: AppSpacing.sm),
              child: FilterChip(
                selected: isSelected,
                label: Text(_categoryLabel(cat)),
                onSelected: (_) {
                  setState(() {
                    widget.formData.category = cat;
                  });
                  widget.onChanged();
                },
                selectedColor: AppColors.teal.withValues(alpha: 0.12),
                checkmarkColor: AppColors.teal,
                side: BorderSide(
                  color: isSelected ? AppColors.teal : AppColors.border,
                  width: isSelected ? 1.5 : 0.5,
                ),
              ),
            );
          }).toList(),
        ),

        const Gap(AppSpacing.xl),

        // Section: Active ingredient (optional)
        Text('Principio attivo (facoltativo)', style: theme.titleSmall),
        const Gap(AppSpacing.sm),
        TextField(
          controller: _principleCtrl,
          textCapitalization: TextCapitalization.sentences,
          decoration: const InputDecoration(
            hintText: 'es. Paracetamolo',
          ),
          onChanged: (val) {
            widget.formData.principle = val.isEmpty ? null : val;
            widget.onChanged();
          },
        ),

        const Gap(AppSpacing.xxl),

        // Avanti button
        SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            onPressed: _canProceed ? widget.onNext : null,
            child: const Text('Avanti'),
          ),
        ),

        const Gap(AppSpacing.xl),
      ],
    );
  }
}

// ---------------------------------------------------------------------------
// Color Picker
// ---------------------------------------------------------------------------

class _ColorPicker extends StatelessWidget {
  final String selectedHex;
  final ValueChanged<String> onSelected;

  const _ColorPicker({
    required this.selectedHex,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: AppSpacing.md,
      runSpacing: AppSpacing.md,
      children: _colorPalette.map((pc) {
        final isSelected =
            pc.hex.toLowerCase() == selectedHex.toLowerCase();
        return GestureDetector(
          onTap: () => onSelected(pc.hex),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 150),
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: pc.color,
              shape: BoxShape.circle,
              border: isSelected
                  ? Border.all(color: AppColors.ink, width: 2.5)
                  : null,
              boxShadow: isSelected
                  ? [
                      BoxShadow(
                        color: pc.color.withValues(alpha: 0.4),
                        blurRadius: 8,
                        offset: const Offset(0, 2),
                      ),
                    ]
                  : null,
            ),
            child: isSelected
                ? const Icon(Icons.check, color: Colors.white, size: 20)
                : null,
          ),
        );
      }).toList(),
    );
  }
}

// ===========================================================================
// STEP 2 — Posologia
// ===========================================================================

class _Step2Posology extends StatefulWidget {
  final MedicationFormData formData;
  final VoidCallback onChanged;
  final VoidCallback onNext;

  const _Step2Posology({
    required this.formData,
    required this.onChanged,
    required this.onNext,
  });

  @override
  State<_Step2Posology> createState() => _Step2PosologyState();
}

class _Step2PosologyState extends State<_Step2Posology> {
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).textTheme;

    return ListView(
      padding: const EdgeInsets.all(AppSpacing.lg),
      children: [
        // Section: Schedule type
        Text('Tipo di assunzione', style: theme.titleSmall),
        const Gap(AppSpacing.sm),
        _ScheduleTypePicker(
          selected: widget.formData.scheduleType,
          onSelected: (type) {
            setState(() {
              widget.formData.scheduleType = type;
              // Reset type-specific defaults
              if (type == ScheduleType.asNeeded) {
                widget.formData.maxPerDay ??= 3;
                widget.formData.minIntervalHours ??= 4;
              }
            });
            widget.onChanged();
          },
        ),

        const Gap(AppSpacing.xl),

        // Schedule-type-specific content
        if (widget.formData.scheduleType == ScheduleType.scheduled)
          _ScheduledOptions(
            formData: widget.formData,
            onChanged: () {
              setState(() {});
              widget.onChanged();
            },
          )
        else if (widget.formData.scheduleType == ScheduleType.asNeeded)
          _AsNeededOptions(
            formData: widget.formData,
            onChanged: () {
              setState(() {});
              widget.onChanged();
            },
          )
        else
          // Cycle and Tapering: placeholder
          Padding(
            padding: const EdgeInsets.symmetric(vertical: AppSpacing.lg),
            child: Card(
              child: Padding(
                padding: const EdgeInsets.all(AppSpacing.lg),
                child: Column(
                  children: [
                    Icon(Icons.construction,
                        size: 32, color: AppColors.muted),
                    const Gap(AppSpacing.sm),
                    Text(
                      'La configurazione per questo tipo sara disponibile presto.',
                      style: theme.bodyMedium
                          ?.copyWith(color: AppColors.muted),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            ),
          ),

        const Gap(AppSpacing.xl),

        // Importance
        Text('Importanza', style: theme.titleSmall),
        const Gap(AppSpacing.sm),
        Row(
          children: Importance.values.map((imp) {
            final isSelected = widget.formData.importance == imp;
            return Padding(
              padding: const EdgeInsets.only(right: AppSpacing.sm),
              child: FilterChip(
                selected: isSelected,
                label: Text(_importanceLabel(imp)),
                onSelected: (_) {
                  setState(() {
                    widget.formData.importance = imp;
                  });
                  widget.onChanged();
                },
                selectedColor: _importanceColor(imp).withValues(alpha: 0.12),
                checkmarkColor: _importanceColor(imp),
                side: BorderSide(
                  color:
                      isSelected ? _importanceColor(imp) : AppColors.border,
                  width: isSelected ? 1.5 : 0.5,
                ),
              ),
            );
          }).toList(),
        ),

        const Gap(AppSpacing.xxl),

        // Avanti button
        SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            onPressed: widget.onNext,
            child: const Text('Avanti'),
          ),
        ),

        const Gap(AppSpacing.xl),
      ],
    );
  }
}

// ---------------------------------------------------------------------------
// Schedule Type Picker (horizontal cards)
// ---------------------------------------------------------------------------

class _ScheduleTypePicker extends StatelessWidget {
  final ScheduleType selected;
  final ValueChanged<ScheduleType> onSelected;

  const _ScheduleTypePicker({
    required this.selected,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).textTheme;

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          _scheduleCard(
            context,
            theme,
            ScheduleType.scheduled,
            Icons.schedule,
            'Programmato',
          ),
          _scheduleCard(
            context,
            theme,
            ScheduleType.asNeeded,
            Icons.touch_app,
            'Al bisogno',
          ),
          _scheduleCard(
            context,
            theme,
            ScheduleType.cycle,
            Icons.autorenew,
            'Ciclo',
          ),
          _scheduleCard(
            context,
            theme,
            ScheduleType.tapering,
            Icons.trending_down,
            'Scalare',
          ),
        ],
      ),
    );
  }

  Widget _scheduleCard(
    BuildContext context,
    TextTheme theme,
    ScheduleType type,
    IconData icon,
    String label,
  ) {
    final isSelected = selected == type;

    return Padding(
      padding: const EdgeInsets.only(right: AppSpacing.sm),
      child: GestureDetector(
        onTap: () => onSelected(type),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 150),
          width: 100,
          padding: const EdgeInsets.symmetric(
            vertical: AppSpacing.md,
            horizontal: AppSpacing.sm,
          ),
          decoration: BoxDecoration(
            color: isSelected
                ? AppColors.teal.withValues(alpha: 0.08)
                : AppColors.surface,
            borderRadius: BorderRadius.circular(AppRadius.card),
            border: Border.all(
              color: isSelected ? AppColors.teal : AppColors.border,
              width: isSelected ? 1.5 : 0.5,
            ),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                icon,
                size: 28,
                color: isSelected ? AppColors.teal : AppColors.muted,
              ),
              const Gap(AppSpacing.sm),
              Text(
                label,
                style: theme.labelMedium?.copyWith(
                  color: isSelected ? AppColors.teal : AppColors.ink,
                  fontWeight:
                      isSelected ? FontWeight.w600 : FontWeight.w500,
                ),
                textAlign: TextAlign.center,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Scheduled Options (frequency, times, pills)
// ---------------------------------------------------------------------------

class _ScheduledOptions extends StatelessWidget {
  final MedicationFormData formData;
  final VoidCallback onChanged;

  const _ScheduledOptions({
    required this.formData,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Frequency
        Text('Frequenza', style: theme.titleSmall),
        const Gap(AppSpacing.sm),
        Wrap(
          spacing: AppSpacing.sm,
          runSpacing: AppSpacing.xs,
          children: [
            _freqChip(context, FrequencyMode.everyDay, 'Ogni giorno'),
            _freqChip(
                context, FrequencyMode.specificDays, 'Giorni specifici'),
            _freqChip(
                context, FrequencyMode.everyXDays, 'Ogni X giorni'),
          ],
        ),

        // Specific days picker
        if (formData.frequencyMode == FrequencyMode.specificDays) ...[
          const Gap(AppSpacing.md),
          _WeekdayPicker(
            selected: formData.selectedWeekdays,
            onChanged: (days) {
              formData.selectedWeekdays = days;
              onChanged();
            },
          ),
        ],

        // Every X days stepper
        if (formData.frequencyMode == FrequencyMode.everyXDays) ...[
          const Gap(AppSpacing.md),
          _StepperRow(
            label: 'Ogni',
            suffix: 'giorni',
            value: formData.everyXDays,
            min: 2,
            max: 90,
            onChanged: (val) {
              formData.everyXDays = val;
              onChanged();
            },
          ),
        ],

        const Gap(AppSpacing.xl),

        // Times
        Text('Orari di assunzione', style: theme.titleSmall),
        const Gap(AppSpacing.sm),
        _TimeSlotList(
          times: formData.times,
          onChanged: (newTimes) {
            formData.times = newTimes;
            onChanged();
          },
        ),

        const Gap(AppSpacing.xl),

        // Pills per dose
        Text('Compresse per dose', style: theme.titleSmall),
        const Gap(AppSpacing.sm),
        _StepperRow(
          label: '',
          suffix: formData.pillsPerDose == 1 ? 'compressa' : 'compresse',
          value: formData.pillsPerDose.toInt(),
          min: 1,
          max: 20,
          onChanged: (val) {
            formData.pillsPerDose = val.toDouble();
            onChanged();
          },
        ),
      ],
    );
  }

  Widget _freqChip(
      BuildContext context, FrequencyMode mode, String label) {
    final isSelected = formData.frequencyMode == mode;
    return FilterChip(
      selected: isSelected,
      label: Text(label),
      onSelected: (_) {
        formData.frequencyMode = mode;
        onChanged();
      },
      selectedColor: AppColors.teal.withValues(alpha: 0.12),
      checkmarkColor: AppColors.teal,
      side: BorderSide(
        color: isSelected ? AppColors.teal : AppColors.border,
        width: isSelected ? 1.5 : 0.5,
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// As Needed Options
// ---------------------------------------------------------------------------

class _AsNeededOptions extends StatelessWidget {
  final MedicationFormData formData;
  final VoidCallback onChanged;

  const _AsNeededOptions({
    required this.formData,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Dosi massime al giorno', style: theme.titleSmall),
        const Gap(AppSpacing.sm),
        _StepperRow(
          label: '',
          suffix: (formData.maxPerDay ?? 3) == 1 ? 'dose' : 'dosi',
          value: formData.maxPerDay ?? 3,
          min: 1,
          max: 20,
          onChanged: (val) {
            formData.maxPerDay = val;
            onChanged();
          },
        ),

        const Gap(AppSpacing.xl),

        Text('Intervallo minimo', style: theme.titleSmall),
        const Gap(AppSpacing.sm),
        _StepperRow(
          label: '',
          suffix: 'ore',
          value: formData.minIntervalHours ?? 4,
          min: 1,
          max: 24,
          onChanged: (val) {
            formData.minIntervalHours = val;
            onChanged();
          },
        ),

        const Gap(AppSpacing.xl),

        Text('Per quale sintomo? (facoltativo)', style: theme.titleSmall),
        const Gap(AppSpacing.sm),
        TextField(
          decoration: const InputDecoration(
            hintText: 'es. Mal di testa, dolore...',
          ),
          textCapitalization: TextCapitalization.sentences,
          onChanged: (val) {
            formData.condition = val.isEmpty ? null : val;
            onChanged();
          },
        ),
      ],
    );
  }
}

// ---------------------------------------------------------------------------
// Weekday Picker
// ---------------------------------------------------------------------------

class _WeekdayPicker extends StatelessWidget {
  final Set<int> selected;
  final ValueChanged<Set<int>> onChanged;

  const _WeekdayPicker({
    required this.selected,
    required this.onChanged,
  });

  static const _dayLabels = ['L', 'M', 'M', 'G', 'V', 'S', 'D'];

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: List.generate(7, (index) {
        final day = index + 1; // 1=Mon..7=Sun
        final isSelected = selected.contains(day);

        return GestureDetector(
          onTap: () {
            final newSet = Set<int>.from(selected);
            if (isSelected) {
              newSet.remove(day);
            } else {
              newSet.add(day);
            }
            onChanged(newSet);
          },
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 150),
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              color: isSelected
                  ? AppColors.teal
                  : AppColors.surface,
              shape: BoxShape.circle,
              border: Border.all(
                color: isSelected ? AppColors.teal : AppColors.border,
                width: isSelected ? 1.5 : 0.5,
              ),
            ),
            alignment: Alignment.center,
            child: Text(
              _dayLabels[index],
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: isSelected ? Colors.white : AppColors.ink,
              ),
            ),
          ),
        );
      }),
    );
  }
}

// ---------------------------------------------------------------------------
// Time Slot List
// ---------------------------------------------------------------------------

class _TimeSlotList extends StatelessWidget {
  final List<TimeOfDay> times;
  final ValueChanged<List<TimeOfDay>> onChanged;

  const _TimeSlotList({
    required this.times,
    required this.onChanged,
  });

  String _timeLabel(TimeOfDay t) {
    final h = t.hour;
    if (h >= 5 && h < 12) return 'Mattina';
    if (h >= 12 && h < 14) return 'Pranzo';
    if (h >= 14 && h < 18) return 'Pomeriggio';
    if (h >= 18 && h < 22) return 'Sera';
    return 'Notte';
  }

  String _formatTime(TimeOfDay t) {
    final h = t.hour.toString().padLeft(2, '0');
    final m = t.minute.toString().padLeft(2, '0');
    return '$h:$m';
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).textTheme;

    return Column(
      children: [
        ...times.asMap().entries.map((entry) {
          final index = entry.key;
          final time = entry.value;

          return Padding(
            padding: const EdgeInsets.only(bottom: AppSpacing.sm),
            child: Card(
              child: InkWell(
                borderRadius: BorderRadius.circular(AppRadius.card),
                onTap: () async {
                  final picked = await showTimePicker(
                    context: context,
                    initialTime: time,
                    builder: (context, child) {
                      return MediaQuery(
                        data: MediaQuery.of(context)
                            .copyWith(alwaysUse24HourFormat: true),
                        child: child!,
                      );
                    },
                  );
                  if (picked != null) {
                    final newTimes = List<TimeOfDay>.from(times);
                    newTimes[index] = picked;
                    // Sort by hour
                    newTimes.sort(
                        (a, b) => (a.hour * 60 + a.minute)
                            .compareTo(b.hour * 60 + b.minute));
                    onChanged(newTimes);
                  }
                },
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.lg,
                    vertical: AppSpacing.md,
                  ),
                  child: Row(
                    children: [
                      Icon(Icons.access_time,
                          size: 20, color: AppColors.teal),
                      const Gap(AppSpacing.md),
                      Text(
                        _formatTime(time),
                        style: theme.titleMedium,
                      ),
                      const Gap(AppSpacing.sm),
                      Text(
                        _timeLabel(time),
                        style: theme.bodySmall,
                      ),
                      const Spacer(),
                      if (times.length > 1)
                        IconButton(
                          icon: Icon(Icons.remove_circle_outline,
                              size: 20, color: AppColors.supplyCritical),
                          onPressed: () {
                            final newTimes = List<TimeOfDay>.from(times);
                            newTimes.removeAt(index);
                            onChanged(newTimes);
                          },
                          visualDensity: VisualDensity.compact,
                          padding: EdgeInsets.zero,
                          constraints: const BoxConstraints(),
                        ),
                    ],
                  ),
                ),
              ),
            ),
          );
        }),

        // Add time button
        SizedBox(
          width: double.infinity,
          child: OutlinedButton.icon(
            onPressed: () async {
              final picked = await showTimePicker(
                context: context,
                initialTime: const TimeOfDay(hour: 12, minute: 0),
                builder: (context, child) {
                  return MediaQuery(
                    data: MediaQuery.of(context)
                        .copyWith(alwaysUse24HourFormat: true),
                    child: child!,
                  );
                },
              );
              if (picked != null) {
                final newTimes = List<TimeOfDay>.from(times)..add(picked);
                newTimes.sort(
                    (a, b) => (a.hour * 60 + a.minute)
                        .compareTo(b.hour * 60 + b.minute));
                onChanged(newTimes);
              }
            },
            icon: const Icon(Icons.add, size: 18),
            label: const Text('Aggiungi orario'),
          ),
        ),
      ],
    );
  }
}

// ---------------------------------------------------------------------------
// Stepper Row (reusable +/- stepper)
// ---------------------------------------------------------------------------

class _StepperRow extends StatelessWidget {
  final String label;
  final String suffix;
  final int value;
  final int min;
  final int max;
  final ValueChanged<int> onChanged;

  const _StepperRow({
    required this.label,
    required this.suffix,
    required this.value,
    required this.min,
    required this.max,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).textTheme;

    return Row(
      children: [
        if (label.isNotEmpty) ...[
          Text(label, style: theme.bodyMedium),
          const Gap(AppSpacing.sm),
        ],
        Container(
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(AppRadius.button),
            border: Border.all(color: AppColors.border, width: 0.5),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              _stepButton(
                icon: Icons.remove,
                enabled: value > min,
                onTap: () => onChanged(value - 1),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.lg),
                child: Text(
                  '$value',
                  style: theme.titleMedium,
                ),
              ),
              _stepButton(
                icon: Icons.add,
                enabled: value < max,
                onTap: () => onChanged(value + 1),
              ),
            ],
          ),
        ),
        const Gap(AppSpacing.sm),
        Text(suffix, style: theme.bodyMedium?.copyWith(color: AppColors.muted)),
      ],
    );
  }

  Widget _stepButton({
    required IconData icon,
    required bool enabled,
    required VoidCallback onTap,
  }) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: enabled ? onTap : null,
        borderRadius: BorderRadius.circular(AppRadius.button),
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.md),
          child: Icon(
            icon,
            size: 20,
            color: enabled ? AppColors.teal : AppColors.border,
          ),
        ),
      ),
    );
  }
}

// ===========================================================================
// STEP 3 — Scorte
// ===========================================================================

class _Step3Supply extends StatefulWidget {
  final MedicationFormData formData;
  final VoidCallback onChanged;
  final VoidCallback onNext;

  const _Step3Supply({
    required this.formData,
    required this.onChanged,
    required this.onNext,
  });

  @override
  State<_Step3Supply> createState() => _Step3SupplyState();
}

class _Step3SupplyState extends State<_Step3Supply> {
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).textTheme;
    final fd = widget.formData;

    // Compute daily consumption
    final timesPerDay = fd.scheduleType == ScheduleType.scheduled
        ? fd.times.length
        : 1;
    final dailyPills = fd.pillsPerDose * timesPerDay;
    final daysRemaining =
        dailyPills > 0 ? (fd.currentPills / dailyPills).floor() : 999;
    final refillDate =
        DateTime.now().add(Duration(days: daysRemaining));

    // Supply level
    Color supplyColor;
    String supplyLabel;
    double supplyFraction;
    if (daysRemaining <= 3) {
      supplyColor = AppColors.supplyCritical;
      supplyLabel = 'Critico';
    } else if (daysRemaining <= fd.refillThresholdDays) {
      supplyColor = AppColors.supplyWarn;
      supplyLabel = 'In esaurimento';
    } else {
      supplyColor = AppColors.supplyOk;
      supplyLabel = 'OK';
    }
    supplyFraction = fd.packageUnits > 0
        ? (fd.currentPills / fd.packageUnits).clamp(0.0, 1.0)
        : 1.0;

    return ListView(
      padding: const EdgeInsets.all(AppSpacing.lg),
      children: [
        // Package units
        Text('Compresse per confezione', style: theme.titleSmall),
        const Gap(AppSpacing.sm),
        _StepperRow(
          label: '',
          suffix: 'compresse',
          value: fd.packageUnits,
          min: 1,
          max: 500,
          onChanged: (val) {
            setState(() {
              fd.packageUnits = val;
              // Sync current if it was at previous package amount
              if (fd.currentPills > val) {
                fd.currentPills = val.toDouble();
              }
            });
            widget.onChanged();
          },
        ),

        const Gap(AppSpacing.xl),

        // Current pills
        Text('Compresse attuali', style: theme.titleSmall),
        const Gap(AppSpacing.sm),
        _StepperRow(
          label: '',
          suffix: 'compresse',
          value: fd.currentPills.toInt(),
          min: 0,
          max: fd.packageUnits * 5, // allow multiples
          onChanged: (val) {
            setState(() {
              fd.currentPills = val.toDouble();
            });
            widget.onChanged();
          },
        ),

        const Gap(AppSpacing.xl),

        // Refill threshold
        Text('Avvisami prima del rinnovo', style: theme.titleSmall),
        const Gap(AppSpacing.sm),
        Row(
          children: [
            Expanded(
              child: Slider(
                value: fd.refillThresholdDays.toDouble(),
                min: 1,
                max: 30,
                divisions: 29,
                activeColor: AppColors.teal,
                inactiveColor: AppColors.border,
                label: '${fd.refillThresholdDays} giorni',
                onChanged: (val) {
                  setState(() {
                    fd.refillThresholdDays = val.round();
                  });
                  widget.onChanged();
                },
              ),
            ),
            SizedBox(
              width: 60,
              child: Text(
                '${fd.refillThresholdDays} gg',
                style: theme.titleSmall,
                textAlign: TextAlign.center,
              ),
            ),
          ],
        ),

        const Gap(AppSpacing.xl),

        // Supply preview card
        Card(
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.lg),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(Icons.inventory_2_outlined,
                        size: 20, color: supplyColor),
                    const Gap(AppSpacing.sm),
                    Text(
                      'Previsione scorte',
                      style: theme.titleSmall,
                    ),
                    const Spacer(),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppSpacing.sm,
                        vertical: AppSpacing.xs,
                      ),
                      decoration: BoxDecoration(
                        color: supplyColor.withValues(alpha: 0.1),
                        borderRadius:
                            BorderRadius.circular(AppRadius.chip),
                      ),
                      child: Text(
                        supplyLabel,
                        style: theme.labelSmall?.copyWith(
                          color: supplyColor,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),

                const Gap(AppSpacing.md),

                // Supply bar
                ClipRRect(
                  borderRadius: BorderRadius.circular(AppRadius.chip),
                  child: LinearProgressIndicator(
                    value: supplyFraction,
                    backgroundColor: AppColors.border,
                    valueColor:
                        AlwaysStoppedAnimation<Color>(supplyColor),
                    minHeight: 8,
                  ),
                ),

                const Gap(AppSpacing.md),

                // Days remaining
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      '$daysRemaining giorn${daysRemaining == 1 ? 'o' : 'i'} rimanent${daysRemaining == 1 ? 'e' : 'i'}',
                      style: theme.bodyMedium?.copyWith(
                        color: supplyColor,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Text(
                      '${fd.currentPills.toInt()} / ${fd.packageUnits}',
                      style: theme.bodySmall,
                    ),
                  ],
                ),

                const Gap(AppSpacing.xs),

                // Estimated refill date
                if (daysRemaining < 999)
                  Text(
                    'Rinnovo stimato: ${_formatDate(refillDate)}',
                    style: theme.bodySmall,
                  ),
              ],
            ),
          ),
        ),

        const Gap(AppSpacing.xxl),

        // Avanti button
        SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            onPressed: widget.onNext,
            child: const Text('Avanti'),
          ),
        ),

        const Gap(AppSpacing.xl),
      ],
    );
  }
}

// ===========================================================================
// STEP 4 — Conferma
// ===========================================================================

class _Step4Confirmation extends StatelessWidget {
  final MedicationFormData formData;
  final ValueChanged<int> onEditStep;
  final VoidCallback onSave;

  const _Step4Confirmation({
    required this.formData,
    required this.onEditStep,
    required this.onSave,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).textTheme;
    final fd = formData;

    final medColor = _parseHexColor(fd.color);
    final timesPerDay = fd.scheduleType == ScheduleType.scheduled
        ? fd.times.length
        : 1;
    final dailyPills = fd.pillsPerDose * timesPerDay;
    final daysRemaining =
        dailyPills > 0 ? (fd.currentPills / dailyPills).floor() : 999;

    return ListView(
      padding: const EdgeInsets.all(AppSpacing.lg),
      children: [
        Text('Riepilogo', style: theme.headlineMedium),
        const Gap(AppSpacing.lg),

        // -- Name & Category section --
        _ConfirmSection(
          onEdit: () => onEditStep(0),
          children: [
            Row(
              children: [
                Container(
                  width: 14,
                  height: 14,
                  decoration: BoxDecoration(
                    color: medColor,
                    shape: BoxShape.circle,
                  ),
                ),
                const Gap(AppSpacing.sm),
                Expanded(
                  child: Text(
                    fd.name,
                    style: theme.titleMedium,
                  ),
                ),
              ],
            ),
            const Gap(AppSpacing.sm),
            Row(
              children: [
                _SmallChip(label: _categoryLabel(fd.category)),
                if (fd.principle != null &&
                    fd.principle!.isNotEmpty) ...[
                  const Gap(AppSpacing.sm),
                  Expanded(
                    child: Text(
                      fd.principle!,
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

        const Gap(AppSpacing.md),

        // -- Posology section --
        _ConfirmSection(
          onEdit: () => onEditStep(1),
          children: [
            Row(
              children: [
                Icon(Icons.medication_outlined,
                    size: 18, color: AppColors.muted),
                const Gap(AppSpacing.sm),
                Expanded(
                  child: Text(
                    _posologySummary(fd),
                    style: theme.bodyMedium,
                  ),
                ),
              ],
            ),
            const Gap(AppSpacing.xs),
            Row(
              children: [
                Icon(Icons.flag_outlined,
                    size: 18, color: _importanceColor(fd.importance)),
                const Gap(AppSpacing.sm),
                Text(
                  _importanceLabel(fd.importance),
                  style: theme.bodyMedium?.copyWith(
                    color: _importanceColor(fd.importance),
                  ),
                ),
              ],
            ),
          ],
        ),

        const Gap(AppSpacing.md),

        // -- Supply section --
        _ConfirmSection(
          onEdit: () => onEditStep(2),
          children: [
            Row(
              children: [
                Icon(Icons.inventory_2_outlined,
                    size: 18, color: AppColors.muted),
                const Gap(AppSpacing.sm),
                Text(
                  '${fd.currentPills.toInt()} compresse, ~$daysRemaining giorn${daysRemaining == 1 ? 'o' : 'i'}',
                  style: theme.bodyMedium,
                ),
              ],
            ),
            const Gap(AppSpacing.xs),
            Row(
              children: [
                Icon(Icons.notifications_outlined,
                    size: 18, color: AppColors.muted),
                const Gap(AppSpacing.sm),
                Text(
                  'Avviso rinnovo: ${fd.refillThresholdDays} giorni prima',
                  style: theme.bodyMedium,
                ),
              ],
            ),
          ],
        ),

        const Gap(AppSpacing.xxl),

        // Save button
        SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            onPressed: onSave,
            style: ElevatedButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: AppSpacing.lg),
            ),
            child: const Text('Salva farmaco'),
          ),
        ),

        const Gap(AppSpacing.xl),
      ],
    );
  }
}

// ---------------------------------------------------------------------------
// Confirm Section Card (with "Modifica" link)
// ---------------------------------------------------------------------------

class _ConfirmSection extends StatelessWidget {
  final VoidCallback onEdit;
  final List<Widget> children;

  const _ConfirmSection({
    required this.onEdit,
    required this.children,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).textTheme;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ...children,
            const Gap(AppSpacing.sm),
            Align(
              alignment: Alignment.centerRight,
              child: GestureDetector(
                onTap: onEdit,
                child: Text(
                  'Modifica',
                  style: theme.labelMedium?.copyWith(
                    color: AppColors.blue,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Small Chip (used in confirmation)
// ---------------------------------------------------------------------------

class _SmallChip extends StatelessWidget {
  final String label;

  const _SmallChip({required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.sm + 2,
        vertical: AppSpacing.xs,
      ),
      decoration: BoxDecoration(
        color: AppColors.teal.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(AppRadius.chip),
      ),
      child: Text(
        label,
        style: Theme.of(context).textTheme.labelSmall?.copyWith(
              color: AppColors.teal,
              fontWeight: FontWeight.w600,
            ),
      ),
    );
  }
}

// ===========================================================================
// Helpers
// ===========================================================================

String _categoryLabel(MedicationCategory cat) {
  switch (cat) {
    case MedicationCategory.farmaco:
      return 'Farmaco';
    case MedicationCategory.otc:
      return 'OTC/SOP';
    case MedicationCategory.integratore:
      return 'Integratore';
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

String _posologySummary(MedicationFormData fd) {
  final pillLabel =
      fd.pillsPerDose == 1 ? '1 compressa' : '${fd.pillsPerDose.toInt()} compresse';

  switch (fd.scheduleType) {
    case ScheduleType.scheduled:
      final timesCount = fd.times.length;
      final timesLabel =
          timesCount == 1 ? '1 volta al giorno' : '$timesCount volte al giorno';
      String freqLabel = '';
      switch (fd.frequencyMode) {
        case FrequencyMode.everyDay:
          freqLabel = '';
        case FrequencyMode.specificDays:
          freqLabel = ', giorni specifici';
        case FrequencyMode.everyXDays:
          freqLabel = ', ogni ${fd.everyXDays} giorni';
      }
      return '$pillLabel, $timesLabel$freqLabel';
    case ScheduleType.asNeeded:
      return '$pillLabel, al bisogno (max ${fd.maxPerDay ?? 3}/giorno)';
    case ScheduleType.cycle:
      return '$pillLabel, ciclo';
    case ScheduleType.tapering:
      return '$pillLabel, scalare';
  }
}

String _formatDate(DateTime date) {
  final d = date.day.toString().padLeft(2, '0');
  final m = date.month.toString().padLeft(2, '0');
  final y = date.year;
  return '$d/$m/$y';
}

Color _parseHexColor(String? colorStr) {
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
