import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';

import '../../theme/app_theme.dart';

// ---------------------------------------------------------------------------
// Accept Invite Bottom Sheet
// ---------------------------------------------------------------------------

class AcceptInviteSheet extends ConsumerStatefulWidget {
  const AcceptInviteSheet({super.key});

  @override
  ConsumerState<AcceptInviteSheet> createState() => _AcceptInviteSheetState();
}

class _AcceptInviteSheetState extends ConsumerState<AcceptInviteSheet> {
  final List<TextEditingController> _controllers =
      List.generate(6, (_) => TextEditingController());
  final List<FocusNode> _focusNodes =
      List.generate(6, (_) => FocusNode());

  bool _isLoading = false;
  String? _errorMessage;
  bool _isSuccess = false;

  String get _fullCode =>
      _controllers.map((c) => c.text).join();

  bool get _isCodeComplete =>
      _controllers.every((c) => c.text.length == 1);

  @override
  void dispose() {
    for (final c in _controllers) {
      c.dispose();
    }
    for (final f in _focusNodes) {
      f.dispose();
    }
    super.dispose();
  }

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
        children: [
          if (_isSuccess) ...[
            _SuccessContent(),
          ] else ...[
            // Title
            Text(
              'Inserisci codice invito',
              style: theme.headlineSmall,
            ),
            const Gap(AppSpacing.sm),
            Text(
              'Inserisci il codice a 6 cifre che hai ricevuto\ndal paziente per collegarti come caregiver.',
              style: theme.bodyMedium?.copyWith(color: AppColors.muted),
              textAlign: TextAlign.center,
            ),
            const Gap(AppSpacing.xxl),

            // OTP-style input
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(6, (index) {
                return Padding(
                  padding: EdgeInsets.only(
                    left: index == 0 ? 0 : AppSpacing.sm,
                  ),
                  child: _OtpDigitField(
                    controller: _controllers[index],
                    focusNode: _focusNodes[index],
                    onChanged: (value) => _handleDigitChange(index, value),
                    onBackspace: () => _handleBackspace(index),
                    hasError: _errorMessage != null,
                  ),
                );
              }),
            ),
            const Gap(AppSpacing.lg),

            // Error message
            if (_errorMessage != null) ...[
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.error_outline,
                    size: 16,
                    color: AppColors.supplyCritical,
                  ),
                  const Gap(AppSpacing.xs),
                  Text(
                    _errorMessage!,
                    style: theme.bodySmall?.copyWith(
                      color: AppColors.supplyCritical,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
              const Gap(AppSpacing.md),
            ],

            const Gap(AppSpacing.md),

            // Confirm button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _isCodeComplete && !_isLoading
                    ? _confirmCode
                    : null,
                child: _isLoading
                    ? const SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: Colors.white,
                        ),
                      )
                    : const Text('Conferma'),
              ),
            ),
          ],

          const Gap(AppSpacing.sm),
        ],
      ),
    );
  }

  void _handleDigitChange(int index, String value) {
    // Clear error on new input
    if (_errorMessage != null) {
      setState(() => _errorMessage = null);
    }

    if (value.length == 1 && index < 5) {
      // Auto-advance to next field
      _focusNodes[index + 1].requestFocus();
    }

    // Handle paste of full code
    if (value.length > 1) {
      final digits = value.replaceAll(RegExp(r'[^0-9]'), '');
      for (var i = 0; i < digits.length && i < 6; i++) {
        _controllers[i].text = digits[i];
      }
      if (digits.length >= 6) {
        _focusNodes[5].requestFocus();
      } else if (digits.isNotEmpty) {
        _focusNodes[digits.length.clamp(0, 5)].requestFocus();
      }
    }

    setState(() {});
  }

  void _handleBackspace(int index) {
    if (_controllers[index].text.isEmpty && index > 0) {
      _controllers[index - 1].clear();
      _focusNodes[index - 1].requestFocus();
      setState(() {});
    }
  }

  Future<void> _confirmCode() async {
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    // Simulate API call
    await Future<void>.delayed(const Duration(milliseconds: 800));

    final code = _fullCode;

    // Mock validation: code "000000" is treated as expired, "999999" as invalid
    if (code == '000000') {
      setState(() {
        _isLoading = false;
        _errorMessage = 'Il codice e scaduto. Richiedi un nuovo codice.';
      });
      return;
    }
    if (code == '999999') {
      setState(() {
        _isLoading = false;
        _errorMessage = 'Codice non valido. Controlla e riprova.';
      });
      return;
    }

    // Success
    setState(() {
      _isLoading = false;
      _isSuccess = true;
    });
  }
}

// ---------------------------------------------------------------------------
// OTP Digit Field
// ---------------------------------------------------------------------------

class _OtpDigitField extends StatelessWidget {
  final TextEditingController controller;
  final FocusNode focusNode;
  final ValueChanged<String> onChanged;
  final VoidCallback onBackspace;
  final bool hasError;

  const _OtpDigitField({
    required this.controller,
    required this.focusNode,
    required this.onChanged,
    required this.onBackspace,
    this.hasError = false,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 48,
      height: 56,
      child: KeyboardListener(
        focusNode: FocusNode(),
        onKeyEvent: (event) {
          if (event is KeyDownEvent &&
              event.logicalKey == LogicalKeyboardKey.backspace) {
            if (controller.text.isEmpty) {
              onBackspace();
            }
          }
        },
        child: TextField(
          controller: controller,
          focusNode: focusNode,
          textAlign: TextAlign.center,
          keyboardType: TextInputType.number,
          maxLength: 1,
          style: const TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.w700,
            color: AppColors.ink,
          ),
          inputFormatters: [
            FilteringTextInputFormatter.digitsOnly,
          ],
          decoration: InputDecoration(
            counterText: '',
            contentPadding: const EdgeInsets.symmetric(
              vertical: AppSpacing.md,
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(AppRadius.button),
              borderSide: BorderSide(
                color: hasError
                    ? AppColors.supplyCritical
                    : AppColors.border,
                width: hasError ? 1.5 : 1,
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(AppRadius.button),
              borderSide: BorderSide(
                color: hasError
                    ? AppColors.supplyCritical
                    : AppColors.teal,
                width: 1.5,
              ),
            ),
            filled: true,
            fillColor: AppColors.surface,
          ),
          onChanged: onChanged,
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Success Content
// ---------------------------------------------------------------------------

class _SuccessContent extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).textTheme;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.xl),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 72,
            height: 72,
            decoration: BoxDecoration(
              color: AppColors.teal.withValues(alpha: 0.12),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.check_circle_outline,
              size: 40,
              color: AppColors.teal,
            ),
          ),
          const Gap(AppSpacing.lg),
          Text(
            'Collegato!',
            style: theme.headlineSmall?.copyWith(
              color: AppColors.teal,
            ),
          ),
          const Gap(AppSpacing.sm),
          Text(
            'Sei stato collegato come caregiver.\nOra puoi gestire i farmaci del paziente.',
            style: theme.bodyMedium?.copyWith(color: AppColors.muted),
            textAlign: TextAlign.center,
          ),
          const Gap(AppSpacing.xl),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Chiudi'),
            ),
          ),
        ],
      ),
    );
  }
}
