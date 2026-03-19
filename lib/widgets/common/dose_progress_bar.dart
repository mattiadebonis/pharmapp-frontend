import 'package:flutter/material.dart';

import '../../theme/app_theme.dart';

/// Horizontal progress indicator for dose completion.
///
/// Displays "X di Y dosi" with a filled progress bar using teal/green color.
class DoseProgressBar extends StatelessWidget {
  const DoseProgressBar({
    super.key,
    required this.completed,
    required this.total,
    this.height = 6,
    this.fillColor,
    this.showLabel = true,
  });

  /// Number of doses completed so far.
  final int completed;

  /// Total expected doses.
  final int total;

  /// Height of the progress track. Defaults to 6.
  final double height;

  /// Fill color override. Defaults to [AppColors.teal].
  final Color? fillColor;

  /// Whether to show the "X di Y dosi" label. Defaults to true.
  final bool showLabel;

  @override
  Widget build(BuildContext context) {
    final color = fillColor ?? AppColors.teal;
    final ratio = total > 0 ? (completed / total).clamp(0.0, 1.0) : 0.0;

    final label = '$completed di $total dosi';

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        if (showLabel) ...[
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w500,
              color: color,
            ),
          ),
          const SizedBox(height: AppSpacing.xs),
        ],
        ClipRRect(
          borderRadius: BorderRadius.circular(height / 2),
          child: SizedBox(
            height: height,
            child: LayoutBuilder(
              builder: (context, constraints) {
                final fillWidth = constraints.maxWidth * ratio;
                return Stack(
                  children: [
                    // Track
                    Container(
                      width: double.infinity,
                      height: height,
                      color: color.withValues(alpha: 0.12),
                    ),
                    // Fill
                    AnimatedContainer(
                      duration: const Duration(milliseconds: 400),
                      curve: Curves.easeOut,
                      width: fillWidth,
                      height: height,
                      decoration: BoxDecoration(
                        color: color,
                        borderRadius: BorderRadius.circular(height / 2),
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
        ),
      ],
    );
  }
}
