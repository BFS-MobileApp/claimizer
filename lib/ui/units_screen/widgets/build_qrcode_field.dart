import 'package:Cliamizer/app_widgets/ui_kit/ui_kit.dart';
import 'package:Cliamizer/ui/scanner_screen/scanner_screen.dart';
import 'package:Cliamizer/ui/units_screen/units_provider.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../generated/l10n.dart';

/// Unit link / QR code input. Small font so a long link fits in the box,
/// gray hint like the other inputs.
class BuildQRCodeField extends StatelessWidget {
  const BuildQRCodeField({Key? key, required this.provider}) : super(key: key);
  final UnitProvider provider;

  @override
  Widget build(BuildContext context) {
    OutlineInputBorder b(Color c) =>
        OutlineInputBorder(borderRadius: BorderRadius.circular(AppUi.fieldRadius), borderSide: BorderSide(color: c));
    return Consumer<UnitProvider>(
      builder: (context, pr, child) => TextFormField(
        controller: pr.qrCode,
        minLines: 2,
        maxLines: 4,
        style: AppUi.fieldText(context, size: 12),
        decoration: InputDecoration(
          hintText: S.of(context).pasteQrCodeHere,
          hintStyle: AppUi.fieldHint(context, size: 13),
          filled: true,
          fillColor: AppUi.fieldFill(context),
          contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
          prefixIcon: IconButton(
            icon: const Icon(Icons.qr_code_rounded, color: AppUi.brandRed),
            onPressed: () => Navigator.push(
              context,
              CupertinoPageRoute(builder: (_) => ScannerScreen(onScanDone: (value) => pr.qrCode.text = value)),
            ),
          ),
          border: b(AppUi.border(context)),
          enabledBorder: b(AppUi.border(context)),
          focusedBorder: b(AppUi.blue),
        ),
      ),
    );
  }
}
