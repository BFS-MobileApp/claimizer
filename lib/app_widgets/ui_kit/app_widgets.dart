import 'dart:async';

import 'package:auto_size_text/auto_size_text.dart';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../generated/l10n.dart';
import '../../res/app_ui.dart';
import 'app_button.dart';

/// Red vertical bar + bold title. Used for every section header.
class SectionTitle extends StatelessWidget {
  const SectionTitle(this.title, {Key? key, this.fontSize = 16, this.trailing}) : super(key: key);

  final String title;
  final double fontSize;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 3.5,
          height: 18,
          decoration: BoxDecoration(color: AppUi.brandRed, borderRadius: BorderRadius.circular(2)),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            title,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(fontSize: fontSize, fontWeight: FontWeight.bold, color: AppUi.valueText(context)),
          ),
        ),
        if (trailing != null) trailing!,
      ],
    );
  }
}

/// White rounded card with a soft shadow; the single card style for the app.
class InfoCard extends StatelessWidget {
  const InfoCard({Key? key, required this.child, this.onTap, this.padding, this.margin}) : super(key: key);

  final Widget child;
  final VoidCallback? onTap;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? margin;

  @override
  Widget build(BuildContext context) {
    final card = Container(
      width: double.infinity,
      margin: margin ?? const EdgeInsets.only(bottom: AppUi.gap),
      padding: padding ?? const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppUi.surface(context),
        borderRadius: BorderRadius.circular(AppUi.cardRadius),
        border: AppUi.isDark(context) ? Border.all(color: AppUi.border(context)) : null,
        boxShadow: AppUi.cardShadow(context),
      ),
      child: child,
    );
    if (onTap == null) return card;
    return GestureDetector(behavior: HitTestBehavior.opaque, onTap: onTap, child: card);
  }
}

/// Card header: bold title (+ optional subtitle) with a trailing status chip.
class CardHeader extends StatelessWidget {
  const CardHeader({Key? key, required this.title, this.subtitle, this.trailing}) : super(key: key);

  final String title;
  final String? subtitle;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title,
                      style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: AppUi.valueText(context))),
                  if (subtitle != null && subtitle!.isNotEmpty) ...[
                    const SizedBox(height: 2),
                    Text(subtitle!, style: TextStyle(fontSize: 12, color: AppUi.labelText(context))),
                  ],
                ],
              ),
            ),
            if (trailing != null) ...[const SizedBox(width: 8), trailing!],
          ],
        ),
        const SizedBox(height: 10),
        Divider(height: 1, thickness: 1, color: AppUi.divider(context)),
        const SizedBox(height: 4),
      ],
    );
  }
}

/// One "Label ........ Value" line. Labels are gray, values dark; neither bold.
class InfoRow extends StatelessWidget {
  const InfoRow({Key? key, required this.label, required this.value, this.valueColor}) : super(key: key);

  final String label;
  final String? value;
  final Color? valueColor;

  @override
  Widget build(BuildContext context) {
    final raw = (value == null || value!.trim().isEmpty || value == 'null') ? S.of(context).na : value!;
    // Values without Arabic letters (dates, times, codes, English names) are
    // kept left-to-right so Arabic layout doesn't reorder them
    // ("PM 2:21 7/9/2026", reversed claim numbers).
    final cased = _titleCase(raw);
    final v = RegExp(r'[؀-ۿ]').hasMatch(cased) ? cased : AppUi.ltr(cased);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: TextStyle(fontSize: 13, color: AppUi.labelText(context))),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              v,
              textAlign: TextAlign.end,
              style: TextStyle(fontSize: 13, fontWeight: FontWeight.w500, color: valueColor ?? AppUi.valueText(context)),
            ),
          ),
        ],
      ),
    );
  }
}

/// "general" / "water tank" -> "General" / "Water Tank". Only plain
/// lowercase words are changed; codes, emails, dates and Arabic stay as-is.
String _titleCase(String value) {
  if (!RegExp(r'^[a-z][a-z /&\-]*$').hasMatch(value)) return value;
  return value.split(' ').map((w) => w.isEmpty ? w : w[0].toUpperCase() + w.substring(1)).join(' ');
}

/// Status pill — one size, font and shape on every screen.
class StatusChip extends StatelessWidget {
  const StatusChip({Key? key, required this.label, required this.color}) : super(key: key);

  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      decoration: BoxDecoration(color: color.withOpacity(0.15), borderRadius: BorderRadius.circular(20)),
      child: Text(label, style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: color)),
    );
  }
}

/// The single search field used on list screens.
class AppSearchField extends StatelessWidget {
  const AppSearchField({Key? key, required this.controller, required this.onSearch, this.onChanged})
      : super(key: key);

  final TextEditingController controller;
  final VoidCallback onSearch;
  final ValueChanged<String>? onChanged;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 42,
      child: TextField(
        controller: controller,
        textInputAction: TextInputAction.search,
        onSubmitted: (_) => onSearch(),
        onChanged: onChanged,
        style: AppUi.fieldText(context, size: 14),
        decoration: InputDecoration(
          hintText: S.of(context).search,
          hintStyle: AppUi.fieldHint(context, size: 14),
          filled: true,
          fillColor: AppUi.isDark(context) ? const Color(0xFF262626) : const Color(0xFFF5F5F5),
          contentPadding: EdgeInsets.zero,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(AppUi.fieldRadius), borderSide: BorderSide.none),
          prefixIcon: IconButton(
            icon: Icon(CupertinoIcons.search, size: 20, color: AppUi.labelText(context)),
            onPressed: onSearch,
          ),
          suffixIcon: IconButton(
            icon: Icon(Icons.cancel_rounded, size: 20, color: AppUi.labelText(context)),
            onPressed: () {
              controller.clear();
              onSearch();
            },
          ),
        ),
      ),
    );
  }
}

/// Text input with white background, thin border and gray hint.
class AppTextBox extends StatelessWidget {
  const AppTextBox({
    Key? key,
    required this.controller,
    required this.hint,
    this.multiline = false,
    this.height,
    this.keyboardType,
    this.obscureText = false,
    this.suffix,
    this.validator,
    this.readOnly = false,
    this.onTap,
    this.enabled = true,
    this.disablePaste = false,
  }) : super(key: key);

  final TextEditingController controller;
  final String hint;
  final bool multiline;
  final double? height;
  final TextInputType? keyboardType;
  final bool obscureText;
  final Widget? suffix;
  final FormFieldValidator<String>? validator;
  final bool readOnly;
  final VoidCallback? onTap;
  final bool enabled;

  /// Blocks copy/paste (no selection handles or paste menu), e.g. for a
  /// "confirm email" field that must be typed.
  final bool disablePaste;

  @override
  Widget build(BuildContext context) {
    OutlineInputBorder b(Color c) =>
        OutlineInputBorder(borderRadius: BorderRadius.circular(AppUi.fieldRadius), borderSide: BorderSide(color: c));
    final field = TextFormField(
      controller: controller,
      validator: validator,
      readOnly: readOnly,
      enabled: enabled,
      onTap: onTap,
      enableInteractiveSelection: !disablePaste,
      contextMenuBuilder: disablePaste ? null : (context, state) => AdaptiveTextSelectionToolbar.editableText(editableTextState: state),
      obscureText: obscureText,
      keyboardType: multiline ? TextInputType.multiline : keyboardType,
      maxLines: multiline ? null : 1,
      expands: multiline && height != null,
      textAlignVertical: multiline ? TextAlignVertical.top : TextAlignVertical.center,
      style: AppUi.fieldText(context, size: AppUi.formFont),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: AppUi.fieldHint(context, size: 14),
        filled: true,
        fillColor: AppUi.fieldFill(context),
        isDense: true,
        suffixIcon: suffix,
        // Show the whole validation message (password rule was cut off).
        errorMaxLines: 3,
        contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
        border: b(AppUi.border(context)),
        enabledBorder: b(AppUi.border(context)),
        disabledBorder: b(AppUi.border(context)),
        focusedBorder: b(AppUi.blue),
        errorBorder: b(Colors.red),
        focusedErrorBorder: b(Colors.red),
      ),
    );
    if (height == null) return field;
    return SizedBox(height: height, child: field);
  }
}

/// Tappable read-only box that shows a value (or hint) with a trailing icon.
/// Used for date pickers and dropdown-like selectors.
class AppPickerBox extends StatelessWidget {
  const AppPickerBox({Key? key, required this.text, required this.onTap, this.isHint = false, this.icon})
      : super(key: key);

  final String text;
  final bool isHint;
  final IconData? icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(AppUi.fieldRadius),
      child: Container(
        height: AppUi.buttonHeight,
        padding: const EdgeInsets.symmetric(horizontal: 14),
        decoration: BoxDecoration(
          color: AppUi.fieldFill(context),
          borderRadius: BorderRadius.circular(AppUi.fieldRadius),
          border: Border.all(color: AppUi.border(context)),
        ),
        child: Row(
          children: [
            Expanded(
              child: Text(
                text,
                // Same font and size as the text fields next to it.
                style: isHint
                    ? AppUi.fieldHint(context)
                    : AppUi.fieldText(context, size: AppUi.formFont),
              ),
            ),
            if (icon != null) Icon(icon, size: 20, color: AppUi.brandRed),
          ],
        ),
      ),
    );
  }
}

/// Opens the standard bottom sheet: rounded top, drag handle, crimson title,
/// scrollable body that respects the keyboard and the system nav bar.
Future<T?> showAppBottomSheet<T>({
  required BuildContext context,
  required String title,
  required WidgetBuilder builder,
}) {
  return showModalBottomSheet<T>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    backgroundColor: AppUi.surface(context),
    barrierColor: Colors.black54,
    shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(AppUi.sheetRadius))),
    builder: (ctx) => Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.of(ctx).viewInsets.bottom),
      child: SafeArea(
        top: false,
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Center(
                child: Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(color: AppUi.border(ctx), borderRadius: BorderRadius.circular(2)),
                ),
              ),
              const SizedBox(height: 12),
              Text(
                title,
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: AppUi.titleRed(ctx)),
              ),
              const SizedBox(height: 16),
              builder(ctx),
            ],
          ),
        ),
      ),
    ),
  );
}

/// Centered warning dialog (icon badge, crimson title, message, Cancel/Confirm).
/// [onConfirm] runs while the Confirm button shows the loader; the dialog
/// closes itself first so presenters can navigate freely.
Future<void> showAppConfirmDialog({
  required BuildContext context,
  required String title,
  required String message,
  required FutureOr<void> Function() onConfirm,
  IconData icon = Icons.warning_amber_rounded,
  String? confirmLabel,
}) {
  return showDialog(
    context: context,
    barrierColor: Colors.black54,
    builder: (ctx) => Dialog(
      backgroundColor: AppUi.surface(ctx),
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 56,
              height: 56,
              decoration: BoxDecoration(color: AppUi.iconTint(ctx), shape: BoxShape.circle),
              child: Icon(icon, color: AppUi.titleRed(ctx), size: 30),
            ),
            const SizedBox(height: 16),
            Text(title,
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: AppUi.titleRed(ctx))),
            const SizedBox(height: 10),
            Text(message,
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 14.5, fontWeight: FontWeight.w500, height: 1.4, color: AppUi.valueText(ctx))),
            const SizedBox(height: 24),
            Row(
              children: [
                Expanded(child: AppOutlinedButton(label: S.of(ctx).cancel, onPressed: () => Navigator.of(ctx).pop())),
                const SizedBox(width: 12),
                Expanded(
                  child: AppButton(
                    label: confirmLabel ?? S.of(ctx).confirm,
                    onPressed: () {
                      Navigator.of(ctx).pop();
                      return onConfirm();
                    },
                    showLoader: false,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    ),
  );
}

/// The row of square tab cards at the top of Claims / Units screens.
/// Compact (sized to content) and identical height on every screen.
class AppTabCards extends StatelessWidget {
  const AppTabCards({Key? key, required this.items, required this.selected, required this.onSelected})
      : super(key: key);

  final List<AppTabItem> items;
  final int selected;
  final ValueChanged<int> onSelected;

  static const double height = 70;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      child: Row(
        children: [
          for (var i = 0; i < items.length; i++) ...[
            if (i > 0) const SizedBox(width: 8),
            Expanded(child: _card(context, items[i], i == selected, () => onSelected(i))),
          ],
        ],
      ),
    );
  }

  Widget _card(BuildContext context, AppTabItem item, bool isSelected, VoidCallback onTap) {
    final fg = isSelected ? Colors.white : AppUi.brandRed;
    return Material(
      color: isSelected ? AppUi.brandRed : AppUi.surface(context),
      elevation: isSelected ? 2 : 0.5,
      shadowColor: Colors.black26,
      borderRadius: BorderRadius.circular(AppUi.cardRadius),
      child: InkWell(
        borderRadius: BorderRadius.circular(AppUi.cardRadius),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 8),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Smaller icons (client note).
              SizedBox(height: 18, child: FittedBox(child: item.iconBuilder(fg))),
              const SizedBox(height: 5),
              AutoSizeText(
                item.title,
                maxLines: 2,
                minFontSize: 8,
                wrapWords: false,
                textAlign: TextAlign.center,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 12,
                  height: 1.2,
                  fontWeight: FontWeight.w500,
                  color: isSelected ? Colors.white : AppUi.valueText(context),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class AppTabItem {
  const AppTabItem({required this.title, required this.iconBuilder});

  final String title;
  final Widget Function(Color color) iconBuilder;
}

/// Light-blue info box with an "i" icon (building guidance messages).
/// Renders nothing when [message] is null or empty.
class GuidanceNotice extends StatelessWidget {
  const GuidanceNotice({Key? key, required this.message, this.margin}) : super(key: key);

  final String? message;
  final EdgeInsetsGeometry? margin;

  @override
  Widget build(BuildContext context) {
    final text = message?.trim() ?? '';
    if (text.isEmpty) return const SizedBox.shrink();
    final dark = AppUi.isDark(context);
    return Container(
      width: double.infinity,
      margin: margin ?? const EdgeInsets.only(bottom: AppUi.gap),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: dark ? const Color(0xFF16283A) : const Color(0xFFE6F2FB),
        borderRadius: BorderRadius.circular(AppUi.cardRadius),
        border: Border.all(color: dark ? const Color(0xFF2A4A6B) : const Color(0xFFB9DAF3)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.info_rounded, color: Color(0xFF4A9FE0), size: 22),
          const SizedBox(width: 10),
          Expanded(
            child: Text(text, style: TextStyle(fontSize: 14, height: 1.4, color: AppUi.valueText(context))),
          ),
        ],
      ),
    );
  }
}

/// Label inside a square selection tile (building / unit / category / type).
/// Shrinks long words to fit instead of breaking them ("Plumbi-ng") and
/// never draws outside the tile. Pass one [group] for all tiles of a grid
/// so the text size stays the same across the grid.
class TileLabel extends StatelessWidget {
  const TileLabel(this.text, {Key? key, required this.color, this.maxLines = 2, this.group}) : super(key: key);

  final String text;
  final Color color;
  final int maxLines;

  /// Tiles of one grid share a group so they all use the same font size.
  final AutoSizeGroup? group;

  @override
  Widget build(BuildContext context) {
    return AutoSizeText(
      text,
      textAlign: TextAlign.center,
      maxLines: maxLines,
      group: group,
      minFontSize: 9,
      stepGranularity: 0.5,
      wrapWords: false,
      overflow: TextOverflow.ellipsis,
      style: TextStyle(fontSize: 12, height: 1.15, color: color),
    );
  }
}
