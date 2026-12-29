import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../CommonUtils/image_utils.dart';

/// The one back button of the app (rounded box + arrow, as in Claim Details).
/// The arrow is mirrored in Arabic and follows the theme's text color.
class AppBackButton extends StatelessWidget {
  const AppBackButton({Key? key, this.onTap}) : super(key: key);

  /// Defaults to closing the current screen.
  final VoidCallback? onTap;

  static const double size = 39;

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).iconTheme.color ?? Colors.black;
    return Semantics(
      button: true,
      label: MaterialLocalizations.of(context).backButtonTooltip,
      child: InkWell(
        borderRadius: BorderRadius.circular(10),
        onTap: onTap ?? () => Navigator.pop(context),
        child: RotatedBox(
          quarterTurns: Directionality.of(context) == TextDirection.rtl ? 2 : 0,
          child: SvgPicture.asset(
            ImageUtils.getSVGPath('back_icon'),
            width: size,
            height: size,
            colorFilter: ColorFilter.mode(color, BlendMode.srcIn),
          ),
        ),
      ),
    );
  }
}
