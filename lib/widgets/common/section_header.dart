import 'package:flutter/material.dart';

import '../../theme/app_theme.dart';

/// Simple section header with an optional trailing action.
///
/// Renders a bold [title] on the left with an optional tappable [actionText]
/// on the right (styled as a blue text link).
class SectionHeader extends StatelessWidget {
  const SectionHeader({
    super.key,
    required this.title,
    this.actionText,
    this.onAction,
    this.padding,
  });

  /// Section title displayed in bold.
  final String title;

  /// Optional action label shown on the right (e.g. "Vedi tutto").
  final String? actionText;

  /// Called when the action label is tapped.
  final VoidCallback? onAction;

  /// Override the default horizontal padding. Defaults to [AppSpacing.lg].
  final EdgeInsetsGeometry? padding;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: padding ??
          const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: AppColors.ink,
            ),
          ),
          if (actionText != null)
            GestureDetector(
              onTap: onAction,
              child: Text(
                actionText!,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: AppColors.blue,
                ),
              ),
            ),
        ],
      ),
    );
  }
}
