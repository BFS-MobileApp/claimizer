import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Unified design tokens agreed with the client (task list 2026-11).
///
/// Action colors are fixed in both themes; surface / text colors are
/// theme-aware so every screen built on them works in dark mode.
class AppUi {
  AppUi._();

  // ── Action palette ────────────────────────────────────────────────────────
  /// Primary / update / confirm / submit / paste.
  static const Color blue = Color(0xFF317EC2);

  /// Destructive / cancel / unlink / scan, and popup titles.
  static const Color red = Color(0xFF8F1E0F);

  /// Positive / renew / rate / search.
  static const Color green = Color(0xFF2E6F40);

  /// Soft tint used behind upload / warning icons.
  static const Color redTint = Color(0xFFFDE8E8);

  /// Brand red used for the section-title bar and loaders.
  static const Color brandRed = Color(0xFFE94033);

  // ── Sizes ─────────────────────────────────────────────────────────────────
  static const double buttonHeight = 48;
  static const double buttonRadius = 24;
  static const double fieldRadius = 12;
  static const double cardRadius = 12;

  /// Form labels and the values typed under them (same size, client note).
  static const double formFont = 15;
  static const double sheetRadius = 32;

  /// Single spacing scale used between stacked blocks on every screen.
  static const double gap = 12;
  static const double pagePadding = 16;

  // ── Theme-aware colors ────────────────────────────────────────────────────
  static bool isDark(BuildContext context) => Theme.of(context).brightness == Brightness.dark;

  static Color surface(BuildContext context) => isDark(context) ? const Color(0xFF1E1E1E) : Colors.white;

  static Color page(BuildContext context) => isDark(context) ? const Color(0xFF121212) : Colors.white;

  static Color fieldFill(BuildContext context) => isDark(context) ? const Color(0xFF262626) : Colors.white;

  static Color border(BuildContext context) => isDark(context) ? const Color(0xFF3A3A3A) : const Color(0xFFE0E0E0);

  static Color divider(BuildContext context) => isDark(context) ? const Color(0xFF2E2E2E) : const Color(0xFFEEEEEE);

  /// Text for data coming from the server.
  static Color valueText(BuildContext context) => isDark(context) ? const Color(0xFFE6E6E6) : const Color(0xFF1F2937);

  /// Text for field names / labels.
  static Color labelText(BuildContext context) => isDark(context) ? const Color(0xFF9CA3AF) : const Color(0xFF6B7280);

  static Color hintText(BuildContext context) => isDark(context) ? const Color(0xFF7A7A7A) : const Color(0xFF9E9E9E);

  static Color subText(BuildContext context) => isDark(context) ? const Color(0xFFA0A0A0) : const Color(0xFF757575);

  /// Crimson titles; lightened in dark mode for contrast.
  static Color titleRed(BuildContext context) => isDark(context) ? const Color(0xFFF07A6A) : red;

  static Color iconTint(BuildContext context) => isDark(context) ? const Color(0xFF3A2422) : redTint;

  static List<BoxShadow> cardShadow(BuildContext context) => isDark(context)
      ? const []
      : [BoxShadow(color: Colors.black.withOpacity(0.06), blurRadius: 8, offset: const Offset(0, 2))];

  // ── Input text styles ─────────────────────────────────────────────────────
  // The theme's default field style is GoogleFonts.montserrat(w700), and
  // GoogleFonts bakes the weight into the font family, so `fontWeight:
  // normal` alone still rendered bold hints. These set the regular family.
  // Arabic uses the app's Tajawal font (Montserrat has no Arabic letters).
  static TextStyle _regular(BuildContext context, double size, Color color) =>
      Localizations.localeOf(context).languageCode == 'ar'
          ? TextStyle(fontFamily: 'Tajawal', fontSize: size, fontWeight: FontWeight.w400, color: color)
          : GoogleFonts.montserrat(fontSize: size, fontWeight: FontWeight.w400, color: color);

  static TextStyle fieldText(BuildContext context, {double size = 15}) => _regular(context, size, valueText(context));

  static TextStyle fieldHint(BuildContext context, {double size = 14}) => _regular(context, size, hintText(context));

  /// Keeps codes like "10-1718-301126-16870" in left-to-right order inside
  /// Arabic text (otherwise the dash-separated parts show reversed).
  static String ltr(String? value) => '⁦${value ?? ''}⁩';
}
