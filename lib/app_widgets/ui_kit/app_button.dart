import 'dart:async';

import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

import '../../generated/l10n.dart';
import '../../res/app_ui.dart';

/// Full-screen, non-dismissible red loader shown while a request is running.
///
/// Uses an [OverlayEntry] (not a dialog route) so it never interferes with
/// `Navigator.pop` calls made by presenters while it is visible.
class AppLoadingOverlay {
  AppLoadingOverlay._();

  static Future<T> run<T>(BuildContext context, Future<T> Function() task) async {
    final overlay = Overlay.maybeOf(context, rootOverlay: true);
    OverlayEntry? entry;
    if (overlay != null) {
      entry = OverlayEntry(
        builder: (_) => Stack(
          children: [
            const ModalBarrier(dismissible: false, color: Colors.black38),
            Center(child: Lottie.asset('assets/images/png/loading.json', width: 64)),
          ],
        ),
      );
      overlay.insert(entry);
    }
    try {
      return await task();
    } finally {
      entry?.remove();
    }
  }
}

/// Capsule action button used everywhere in the app.
///
/// When [onPressed] returns a Future the button locks itself on the first tap
/// (synchronously, so fast double taps are ignored), shows the red loader and
/// a "Sending..." label, and unlocks only when the Future completes. Callers
/// keep the button disabled after success by navigating away / closing the
/// sheet; on failure it re-enables automatically so the user can retry.
class AppButton extends StatefulWidget {
  const AppButton({
    Key? key,
    required this.label,
    required this.onPressed,
    this.icon,
    this.color = AppUi.blue,
    this.height = AppUi.buttonHeight,
    this.expand = true,
    this.showLoader = true,
    this.loadingLabel,
    this.fontSize = 16,
  }) : super(key: key);

  final String label;
  final IconData? icon;
  final Color color;
  final double height;
  final bool expand;
  final bool showLoader;
  final String? loadingLabel;
  final double fontSize;
  final FutureOr<void> Function()? onPressed;

  @override
  State<AppButton> createState() => _AppButtonState();
}

class _AppButtonState extends State<AppButton> {
  bool _busy = false;

  Future<void> _handleTap() async {
    if (_busy || widget.onPressed == null) return;
    _busy = true; // lock before any await
    final result = widget.onPressed!();
    if (result is! Future) {
      _busy = false;
      return;
    }
    if (mounted) setState(() {});
    try {
      if (widget.showLoader) {
        await AppLoadingOverlay.run(context, () => result);
      } else {
        await result;
      }
    } finally {
      _busy = false;
      if (mounted) setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    final label = _busy ? (widget.loadingLabel ?? S.of(context).sending) : widget.label;
    final button = ElevatedButton(
      onPressed: widget.onPressed == null || _busy ? null : _handleTap,
      style: ElevatedButton.styleFrom(
        backgroundColor: widget.color,
        foregroundColor: Colors.white,
        disabledBackgroundColor: widget.color.withOpacity(0.6),
        disabledForegroundColor: Colors.white,
        elevation: 0,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(widget.height / 2)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (_busy)
            const SizedBox(
              width: 18,
              height: 18,
              child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
            )
          else if (widget.icon != null)
            Icon(widget.icon, size: 20),
          if (_busy || widget.icon != null) const SizedBox(width: 8),
          Flexible(
            // Long labels shrink a little to stay complete on narrow phones.
            child: AutoSizeText(
              label,
              maxLines: 1,
              minFontSize: 11,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(fontSize: widget.fontSize, fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
    return SizedBox(width: widget.expand ? double.infinity : null, height: widget.height, child: button);
  }
}

/// Secondary capsule button (white with light-gray outline).
class AppOutlinedButton extends StatelessWidget {
  const AppOutlinedButton({
    Key? key,
    required this.label,
    required this.onPressed,
    this.height = AppUi.buttonHeight,
    this.expand = true,
  }) : super(key: key);

  final String label;
  final VoidCallback? onPressed;
  final double height;
  final bool expand;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: expand ? double.infinity : null,
      height: height,
      child: OutlinedButton(
        onPressed: onPressed,
        style: OutlinedButton.styleFrom(
          backgroundColor: AppUi.surface(context),
          foregroundColor: AppUi.valueText(context),
          side: BorderSide(color: AppUi.border(context), width: 1.2),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(height / 2)),
        ),
        child: Text(label, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
      ),
    );
  }
}
