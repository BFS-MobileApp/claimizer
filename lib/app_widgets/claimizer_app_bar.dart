import 'package:Cliamizer/res/setting.dart';
import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
import '../CommonUtils/image_utils.dart';
import '../res/colors.dart';

class ClaimizerAppBar extends StatelessWidget {
  final String title;

  const ClaimizerAppBar({
    Key? key,
    required this.title,
  }) : super(key: key);
  String capitalize(String s){
    if(title != '') {
      return s[0].toUpperCase() + s.substring(1);
    }else {
      return '';
    }
  }
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        InkWell(
            onTap: () {
              Navigator.pop(context);
            },
            child: Setting.mobileLanguage.value != Locale("en")
                ? RotatedBox(
                    quarterTurns: 2,
                    child: SvgPicture.asset(
    color: Theme.of(context).iconTheme.color,
                      ImageUtils.getSVGPath("back_icon"),
                    ),
                  )
                : SvgPicture.asset(
              color: Theme.of(context).iconTheme.color,
                    ImageUtils.getSVGPath("back_icon"),
                  )),
        Expanded(
          child: Center(
            child: AutoSizeText(
              capitalize(title),
              style: GoogleFonts.montserrat(
                fontWeight: FontWeight.w700,
                // Maroon is unreadable on a dark page.
                color: Theme.of(context).brightness == Brightness.dark ? const Color(0xFFE6E6E6) : MColors.dark_text_color,
              ),
            ),
          ),
        ),

      ],
    );
  }
}
