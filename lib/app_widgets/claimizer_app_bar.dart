import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../res/colors.dart';
import 'ui_kit/app_back_button.dart';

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
        const AppBackButton(),
        const SizedBox(width: 8),
        Expanded(
          child: Center(
            child: AutoSizeText(
              capitalize(title),
              maxLines: 1,
              minFontSize: 12,
              overflow: TextOverflow.ellipsis,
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
