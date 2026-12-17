import 'package:Cliamizer/res/app_ui.dart';
import 'package:Cliamizer/ui/claims_screen/ClaimsProvider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../../../CommonUtils/image_utils.dart';
import '../../../res/colors.dart';
import '../../../res/styles.dart';

class BuildDatePicker extends StatelessWidget {
  BuildDatePicker({Key? key, required this.provider}) : super(key: key);
  final ClaimsProvider provider;

  @override
  Widget build(BuildContext context) {
    return Consumer<ClaimsProvider>(
      builder: (context, pr, child) => GestureDetector(
        onTap: () async {
          final DateTime? picked = await showDatePicker(
            context: context,
            initialDate: pr.selectedDate ?? DateTime.now(),
            firstDate: DateTime.now(), // Disables all past dates
            lastDate: DateTime.now().add(Duration(days: 100000)),
          );
          if (picked != null) {
            pr.selectedDate = picked;
          }
        },
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: AppUi.border(context)),
            color: AppUi.fieldFill(context),
          ),
          padding: EdgeInsets.all(10.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                DateFormat('yyyy-MM-dd', 'en').format(pr.selectedDate),
                style: AppUi.fieldText(context),
              ),
              SvgPicture.asset(ImageUtils.getSVGPath("calendar")),
            ],
          ),
        ),
      ),
    );
  }
}
