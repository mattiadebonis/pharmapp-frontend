import 'package:flutter/material.dart';

// ---------------------------------------------------------------------------
// Design tokens
// ---------------------------------------------------------------------------

/// Semantic color palette for Pharma Reminder.
class AppColors {
  AppColors._(); // prevent instantiation

  // Core
  static const Color ink = Color(0xFF1A1814);
  static const Color cream = Color(0xFFFAFAF8);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color border = Color(0xFFEDEBE6);
  static const Color muted = Color(0xFFAAA59E);

  // Supply status
  static const Color supplyOk = Color(0xFF0F6E56);
  static const Color supplyWarn = Color(0xFF854F0B);
  static const Color supplyCritical = Color(0xFFA32D2D);

  // Accent
  static const Color blue = Color(0xFF2B7DD4);
  static const Color teal = Color(0xFF1D9E75);
  static const Color amber = Color(0xFFEF9F27);
  static const Color pink = Color(0xFFD4537E);
}

/// Border-radius tokens.
class AppRadius {
  AppRadius._();

  static const double card = 14;
  static const double button = 10;
  static const double chip = 99; // pill
  static const double section = 12;
}

/// Spacing tokens (multiples of 4).
class AppSpacing {
  AppSpacing._();

  static const double xs = 4;
  static const double sm = 8;
  static const double md = 12;
  static const double lg = 16;
  static const double xl = 24;
  static const double xxl = 32;
}

// ---------------------------------------------------------------------------
// Theme
// ---------------------------------------------------------------------------

/// Builds the Material 3 [ThemeData] for Pharma Reminder.
class AppTheme {
  AppTheme._();

  // Placeholder font families – will be swapped once custom fonts are added.
  static const String _serifFamily = 'Georgia'; // heading placeholder
  static const String _sansFamily = 'sans-serif'; // body placeholder

  /// Light theme (the only theme for now).
  static ThemeData get light {
    final colorScheme = ColorScheme.fromSeed(
      seedColor: AppColors.teal,
      brightness: Brightness.light,
      surface: AppColors.surface,
      onSurface: AppColors.ink,
      primary: AppColors.teal,
      onPrimary: Colors.white,
      secondary: AppColors.blue,
      onSecondary: Colors.white,
      error: AppColors.supplyCritical,
      onError: Colors.white,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: AppColors.cream,
      cardColor: AppColors.surface,

      // ------ Typography ------
      textTheme: const TextTheme(
        // Display / Headline — serif placeholder
        displayLarge: TextStyle(
          fontFamily: _serifFamily,
          fontSize: 32,
          fontWeight: FontWeight.w700,
          color: AppColors.ink,
          height: 1.2,
        ),
        displayMedium: TextStyle(
          fontFamily: _serifFamily,
          fontSize: 28,
          fontWeight: FontWeight.w700,
          color: AppColors.ink,
          height: 1.2,
        ),
        displaySmall: TextStyle(
          fontFamily: _serifFamily,
          fontSize: 24,
          fontWeight: FontWeight.w700,
          color: AppColors.ink,
          height: 1.25,
        ),
        headlineLarge: TextStyle(
          fontFamily: _serifFamily,
          fontSize: 22,
          fontWeight: FontWeight.w700,
          color: AppColors.ink,
          height: 1.3,
        ),
        headlineMedium: TextStyle(
          fontFamily: _serifFamily,
          fontSize: 20,
          fontWeight: FontWeight.w600,
          color: AppColors.ink,
          height: 1.3,
        ),
        headlineSmall: TextStyle(
          fontFamily: _serifFamily,
          fontSize: 18,
          fontWeight: FontWeight.w600,
          color: AppColors.ink,
          height: 1.3,
        ),

        // Title — sans
        titleLarge: TextStyle(
          fontFamily: _sansFamily,
          fontSize: 18,
          fontWeight: FontWeight.w600,
          color: AppColors.ink,
        ),
        titleMedium: TextStyle(
          fontFamily: _sansFamily,
          fontSize: 16,
          fontWeight: FontWeight.w600,
          color: AppColors.ink,
        ),
        titleSmall: TextStyle(
          fontFamily: _sansFamily,
          fontSize: 14,
          fontWeight: FontWeight.w600,
          color: AppColors.ink,
        ),

        // Body — sans
        bodyLarge: TextStyle(
          fontFamily: _sansFamily,
          fontSize: 16,
          fontWeight: FontWeight.w400,
          color: AppColors.ink,
          height: 1.5,
        ),
        bodyMedium: TextStyle(
          fontFamily: _sansFamily,
          fontSize: 14,
          fontWeight: FontWeight.w400,
          color: AppColors.ink,
          height: 1.5,
        ),
        bodySmall: TextStyle(
          fontFamily: _sansFamily,
          fontSize: 12,
          fontWeight: FontWeight.w400,
          color: AppColors.muted,
          height: 1.5,
        ),

        // Label — sans
        labelLarge: TextStyle(
          fontFamily: _sansFamily,
          fontSize: 14,
          fontWeight: FontWeight.w500,
          color: AppColors.ink,
        ),
        labelMedium: TextStyle(
          fontFamily: _sansFamily,
          fontSize: 12,
          fontWeight: FontWeight.w500,
          color: AppColors.ink,
        ),
        labelSmall: TextStyle(
          fontFamily: _sansFamily,
          fontSize: 11,
          fontWeight: FontWeight.w500,
          color: AppColors.muted,
        ),
      ),

      // ------ AppBar ------
      appBarTheme: const AppBarTheme(
        backgroundColor: AppColors.cream,
        foregroundColor: AppColors.ink,
        elevation: 0,
        scrolledUnderElevation: 0.5,
        centerTitle: false,
        titleTextStyle: TextStyle(
          fontFamily: _serifFamily,
          fontSize: 20,
          fontWeight: FontWeight.w700,
          color: AppColors.ink,
        ),
      ),

      // ------ Cards ------
      cardTheme: CardThemeData(
        color: AppColors.surface,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.card),
          side: const BorderSide(color: AppColors.border, width: 0.5),
        ),
        margin: EdgeInsets.zero,
      ),

      // ------ Elevated Button ------
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.teal,
          foregroundColor: Colors.white,
          elevation: 0,
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.xl,
            vertical: AppSpacing.md,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppRadius.button),
          ),
          textStyle: const TextStyle(
            fontFamily: _sansFamily,
            fontSize: 15,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),

      // ------ Outlined Button ------
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: AppColors.ink,
          elevation: 0,
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.xl,
            vertical: AppSpacing.md,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppRadius.button),
          ),
          side: const BorderSide(color: AppColors.border, width: 0.5),
          textStyle: const TextStyle(
            fontFamily: _sansFamily,
            fontSize: 15,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),

      // ------ Text Button ------
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: AppColors.blue,
          textStyle: const TextStyle(
            fontFamily: _sansFamily,
            fontSize: 15,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),

      // ------ Input / TextField ------
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.surface,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.lg,
          vertical: AppSpacing.md,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.button),
          borderSide: const BorderSide(color: AppColors.border, width: 0.5),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.button),
          borderSide: const BorderSide(color: AppColors.border, width: 0.5),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.button),
          borderSide: const BorderSide(color: AppColors.teal, width: 1.5),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.button),
          borderSide:
              const BorderSide(color: AppColors.supplyCritical, width: 1),
        ),
        hintStyle: const TextStyle(
          fontFamily: _sansFamily,
          fontSize: 14,
          color: AppColors.muted,
        ),
      ),

      // ------ Chip ------
      chipTheme: ChipThemeData(
        backgroundColor: AppColors.surface,
        side: const BorderSide(color: AppColors.border, width: 0.5),
        shape: const StadiumBorder(),
        labelStyle: const TextStyle(
          fontFamily: _sansFamily,
          fontSize: 13,
          fontWeight: FontWeight.w500,
          color: AppColors.ink,
        ),
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.sm,
          vertical: AppSpacing.xs,
        ),
      ),

      // ------ Divider ------
      dividerTheme: const DividerThemeData(
        color: AppColors.border,
        thickness: 0.5,
        space: 0,
      ),

      // ------ Bottom Navigation ------
      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        backgroundColor: AppColors.surface,
        selectedItemColor: AppColors.teal,
        unselectedItemColor: AppColors.muted,
        type: BottomNavigationBarType.fixed,
        elevation: 0,
      ),

      // ------ Navigation Bar (Material 3) ------
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: AppColors.surface,
        indicatorColor: AppColors.teal.withValues(alpha: 0.12),
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return const TextStyle(
              fontFamily: _sansFamily,
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: AppColors.teal,
            );
          }
          return const TextStyle(
            fontFamily: _sansFamily,
            fontSize: 12,
            fontWeight: FontWeight.w500,
            color: AppColors.muted,
          );
        }),
        iconTheme: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return const IconThemeData(color: AppColors.teal, size: 24);
          }
          return const IconThemeData(color: AppColors.muted, size: 24);
        }),
      ),

      // ------ Floating Action Button ------
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: AppColors.teal,
        foregroundColor: Colors.white,
        elevation: 2,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.card),
        ),
      ),

      // ------ Snackbar ------
      snackBarTheme: SnackBarThemeData(
        backgroundColor: AppColors.ink,
        contentTextStyle: const TextStyle(
          fontFamily: _sansFamily,
          fontSize: 14,
          color: Colors.white,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.button),
        ),
        behavior: SnackBarBehavior.floating,
      ),

      // ------ Dialog ------
      dialogTheme: DialogThemeData(
        backgroundColor: AppColors.surface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.card),
        ),
        titleTextStyle: const TextStyle(
          fontFamily: _serifFamily,
          fontSize: 20,
          fontWeight: FontWeight.w700,
          color: AppColors.ink,
        ),
      ),

      // ------ Bottom Sheet ------
      bottomSheetTheme: const BottomSheetThemeData(
        backgroundColor: AppColors.surface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(
            top: Radius.circular(AppRadius.card),
          ),
        ),
        showDragHandle: true,
        dragHandleColor: AppColors.border,
      ),
    );
  }
}
