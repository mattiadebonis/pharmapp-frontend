import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../models/models.dart';
import '../../providers/providers.dart';
import '../../theme/app_theme.dart';

/// Horizontal scrollable chip bar for switching between profiles.
///
/// Shows chips like `[Io]` `[Marco ]` `[Nonna ]`.
/// Selected chip uses a filled ink background; unselected uses an outline.
/// If [hasIssue] is provided (callback per profile), a colored dot is
/// appended after the display text.
class ProfileSwitcherBar extends ConsumerWidget {
  const ProfileSwitcherBar({
    super.key,
    required this.profiles,
    this.hasIssue,
    this.issueDotColor,
  });

  /// All profiles to display as chips.
  final List<Profile> profiles;

  /// Optional callback that returns `true` when a profile has an issue
  /// (e.g. low stock on one of its medications). When `true`, a colored dot
  /// is rendered after the profile label.
  final bool Function(Profile profile)? hasIssue;

  /// Color of the issue-indicator dot. Defaults to [AppColors.supplyCritical].
  final Color? issueDotColor;

  // ---------------------------------------------------------------------------
  // Helpers
  // ---------------------------------------------------------------------------

  /// Build the label shown inside a chip.
  ///
  /// Priority: emoji (if present), otherwise first two initials of the name.
  String _chipLabel(Profile profile) {
    final emoji = profile.emoji;
    final name = profile.displayName;

    if (emoji != null && emoji.isNotEmpty) {
      return '$name $emoji';
    }
    return name;
  }

  /// Two-character initials fallback when there is no emoji.
  String _initials(Profile profile) {
    final parts = profile.displayName.trim().split(RegExp(r'\s+'));
    if (parts.length >= 2) {
      return '${parts[0][0]}${parts[1][0]}'.toUpperCase();
    }
    return profile.displayName.substring(0, profile.displayName.length.clamp(0, 2)).toUpperCase();
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final activeId = ref.watch(activeProfileIdProvider);
    final dotColor = issueDotColor ?? AppColors.supplyCritical;

    return SizedBox(
      height: 44,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
        itemCount: profiles.length,
        separatorBuilder: (_, _) => const SizedBox(width: AppSpacing.sm),
        itemBuilder: (context, index) {
          final profile = profiles[index];
          final isSelected = profile.id == activeId;
          final showDot = hasIssue?.call(profile) ?? false;

          return _ProfileChip(
            label: _chipLabel(profile),
            initials: _initials(profile),
            hasEmoji: profile.emoji != null && profile.emoji!.isNotEmpty,
            isSelected: isSelected,
            showIssueDot: showDot,
            issueDotColor: dotColor,
            onTap: () {
              ref.read(activeProfileIdProvider.notifier).state = profile.id;
            },
          );
        },
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Private chip widget
// ---------------------------------------------------------------------------

class _ProfileChip extends StatelessWidget {
  const _ProfileChip({
    required this.label,
    required this.initials,
    required this.hasEmoji,
    required this.isSelected,
    required this.showIssueDot,
    required this.issueDotColor,
    required this.onTap,
  });

  final String label;
  final String initials;
  final bool hasEmoji;
  final bool isSelected;
  final bool showIssueDot;
  final Color issueDotColor;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final bg = isSelected ? AppColors.ink : AppColors.surface;
    final fg = isSelected ? Colors.white : AppColors.ink;
    final borderColor = isSelected ? AppColors.ink : AppColors.border;

    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeInOut,
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.lg,
          vertical: AppSpacing.sm,
        ),
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(AppRadius.chip),
          border: Border.all(color: borderColor, width: 0.5),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (!hasEmoji) ...[
              _InitialsAvatar(initials: initials, isSelected: isSelected),
              const SizedBox(width: AppSpacing.xs),
            ],
            Text(
              label,
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w500,
                color: fg,
              ),
            ),
            if (showIssueDot) ...[
              const SizedBox(width: AppSpacing.xs),
              Container(
                width: 7,
                height: 7,
                decoration: BoxDecoration(
                  color: issueDotColor,
                  shape: BoxShape.circle,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _InitialsAvatar extends StatelessWidget {
  const _InitialsAvatar({
    required this.initials,
    required this.isSelected,
  });

  final String initials;
  final bool isSelected;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 22,
      height: 22,
      decoration: BoxDecoration(
        color: isSelected
            ? Colors.white.withValues(alpha: 0.2)
            : AppColors.ink.withValues(alpha: 0.08),
        shape: BoxShape.circle,
      ),
      alignment: Alignment.center,
      child: Text(
        initials,
        style: TextStyle(
          fontSize: 10,
          fontWeight: FontWeight.w600,
          color: isSelected ? Colors.white : AppColors.ink,
        ),
      ),
    );
  }
}
