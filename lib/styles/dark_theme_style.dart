import 'package:Cliamizer/res/colors.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sizer/sizer.dart';

import '../res/setting.dart';

class DarkStyle {
  static ThemeData darkTheme(BuildContext context) {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: MColors.page_dark_background,
      primaryColor: MColors.primary_color,
      dividerColor: const Color(0xFF2E2E2E),
      shadowColor: MColors.primary_color.withOpacity(0.5),
      indicatorColor: MColors.white,
      hintColor: MColors.gray_ce,
      highlightColor: MColors.text2_dark_color.withOpacity(0.4),
      focusColor: MColors.text2_dark_color.withOpacity(0.3),
      disabledColor: Colors.grey,
      canvasColor: MColors.second_dark_color,

      // Unified dark palette: #121212 page, #1E1E1E surfaces, light text,
      // brand red stays the accent.
      colorScheme: ColorScheme.dark(
        primary: MColors.primary_color,
        onPrimary: MColors.white,
        secondary: MColors.text2_dark_color,
        onSecondary: MColors.page_dark_background,
        error: const Color(0xFFF07A6A),
        onError: MColors.page_dark_background,
        background: MColors.page_dark_background,
        onBackground: MColors.text_dark_color,
        surface: MColors.second_dark_color,
        onSurface: MColors.text_dark_color,
        surfaceTint: Colors.transparent,
        onPrimaryContainer: MColors.text_dark_color,
        onSecondaryContainer: MColors.text_dark_color,
        outline: const Color(0xFF3A3A3A),
        secondaryContainer: const Color(0xFF2A2A2A),
        tertiaryContainer: const Color(0xFF262626),
        shadow: Colors.black,
      ),

      // 🔹 Text Theme (No `inherit` Errors)
      textTheme: TextTheme(
        headlineLarge: GoogleFonts.montserrat(
          fontSize: 41,
          fontWeight: FontWeight.w700,
          color: MColors.text_dark_color,
        ),
        bodyLarge: GoogleFonts.montserrat(
          fontSize: 20.5,
          fontWeight: FontWeight.w700,
          color: MColors.text_dark_color,
        ),
        bodyMedium: GoogleFonts.montserrat(
          fontSize: 12.5,
          fontWeight: FontWeight.w500,
          color: MColors.text2_dark_color,
        ),
        bodySmall: GoogleFonts.montserrat(
          fontSize: 11,
          color: MColors.text_dark_color,
        ),
        labelLarge: GoogleFonts.montserrat(
          fontSize: 24.5,
          color: MColors.text_dark_color,
        ),
        displayLarge: GoogleFonts.montserrat(fontSize: 11, color: MColors.text_dark_color),
        displayMedium: GoogleFonts.montserrat(
          fontSize: 16,
          fontWeight: FontWeight.w600,
          color: MColors.white,
        ),
        displaySmall: GoogleFonts.montserrat(
          fontSize: 12.5,
          color: MColors.text2_dark_color,
        ),
        headlineMedium: GoogleFonts.montserrat(fontSize: 16, color: MColors.text_dark_color),
        headlineSmall: GoogleFonts.montserrat(fontSize: 16, color: MColors.text_dark_color),
        titleLarge: GoogleFonts.montserrat(fontSize: 16, color: MColors.text_dark_color),
        titleMedium: GoogleFonts.montserrat(
          fontSize: 11,
          color: MColors.text2_dark_color,
        ),
        titleSmall: GoogleFonts.montserrat(
          fontSize: 11,
          color: MColors.text2_dark_color,
        ),
        labelSmall: GoogleFonts.montserrat(
          fontSize: 11,
          fontWeight: FontWeight.w500,
          color: const Color(0xFF6CA8F0),
        ),
        labelMedium: GoogleFonts.montserrat(
          fontSize: 16,
          fontWeight: FontWeight.w600,
          color: MColors.text_dark_color,
        ),
      ),

      // 🔹 App Bar Theme
      appBarTheme: AppBarTheme(
        backgroundColor: MColors.page_dark_background,
        foregroundColor: MColors.text_dark_color,
        titleTextStyle: GoogleFonts.montserrat(
          fontSize: 14.5,
          fontWeight: FontWeight.w600,
          color: MColors.text_dark_color,
        ),
        elevation: 0.0,
      ),
      iconTheme: const IconThemeData(color: MColors.text_dark_color),

      // 🔹 Bottom Navigation Bar Theme
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: MColors.second_dark_color,
        selectedItemColor: MColors.text2_dark_color,
        unselectedItemColor: MColors.text2_dark_color,
      ),

      // 🔹 Button Theme
      buttonTheme: ButtonThemeData(
        colorScheme: ColorScheme.dark(background: MColors.second_dark_color),
      ),

      // 🔹 Card Theme
      cardTheme: CardThemeData(
        color: MColors.second_dark_color,
        surfaceTintColor: Colors.transparent,
      ),

      // 🔹 Dialog Theme
      dialogTheme: DialogThemeData(
        backgroundColor: MColors.second_dark_color,
        surfaceTintColor: Colors.transparent,
      ),
      bottomSheetTheme: const BottomSheetThemeData(
        backgroundColor: MColors.second_dark_color,
        surfaceTintColor: Colors.transparent,
      ),
      dividerTheme: const DividerThemeData(color: Color(0xFF2E2E2E)),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: const Color(0xFF262626),
        hintStyle: const TextStyle(color: Color(0xFF7A7A7A)),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Color(0xFF3A3A3A)),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Color(0xFF3A3A3A)),
        ),
      ),
      // Date picker: dark surface, light text, brand red for the selected day.
      datePickerTheme: DatePickerThemeData(
        backgroundColor: MColors.second_dark_color,
        surfaceTintColor: Colors.transparent,
        headerBackgroundColor: MColors.second_dark_color,
        headerForegroundColor: MColors.text_dark_color,
        dividerColor: const Color(0xFF3A3A3A),
        weekdayStyle: const TextStyle(color: MColors.text2_dark_color),
        dayForegroundColor: WidgetStateProperty.resolveWith((s) {
          if (s.contains(WidgetState.selected)) return MColors.white;
          if (s.contains(WidgetState.disabled)) return const Color(0xFF5A5A5A);
          return MColors.text_dark_color;
        }),
        dayBackgroundColor: WidgetStateProperty.resolveWith(
            (s) => s.contains(WidgetState.selected) ? MColors.primary_color : Colors.transparent),
        todayForegroundColor: WidgetStateProperty.resolveWith(
            (s) => s.contains(WidgetState.selected) ? MColors.white : MColors.primary_color),
        todayBackgroundColor: WidgetStateProperty.resolveWith(
            (s) => s.contains(WidgetState.selected) ? MColors.primary_color : Colors.transparent),
        todayBorder: const BorderSide(color: MColors.primary_color),
        yearForegroundColor: WidgetStateProperty.resolveWith(
            (s) => s.contains(WidgetState.selected) ? MColors.white : MColors.text_dark_color),
        yearBackgroundColor: WidgetStateProperty.resolveWith(
            (s) => s.contains(WidgetState.selected) ? MColors.primary_color : Colors.transparent),
        cancelButtonStyle: TextButton.styleFrom(foregroundColor: MColors.text2_dark_color),
        confirmButtonStyle: TextButton.styleFrom(foregroundColor: const Color(0xFFF07A6A)),
      ),
      timePickerTheme: TimePickerThemeData(
        backgroundColor: MColors.second_dark_color,
        hourMinuteColor: const Color(0xFF2A2A2A),
        hourMinuteTextColor: MColors.text_dark_color,
        dialBackgroundColor: const Color(0xFF2A2A2A),
        dialHandColor: MColors.primary_color,
        dialTextColor: MColors.text_dark_color,
        entryModeIconColor: MColors.text2_dark_color,
        helpTextStyle: const TextStyle(color: MColors.text2_dark_color),
      ),

      // 🔹 Checkbox Theme
      checkboxTheme: CheckboxThemeData(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(0.5),
          side: BorderSide(
            color: MColors.darkGrey,
          ),
        ),
        fillColor: MaterialStateProperty.all(MColors.darkGrey),
        checkColor: MaterialStateProperty.all(MColors.white),
      ),

      // 🔹 Font Family
      fontFamily: Setting.mobileLanguage.value == Locale("en") ? "PFBagueRoundPro" : "Tajawal",
    );
  }
}
