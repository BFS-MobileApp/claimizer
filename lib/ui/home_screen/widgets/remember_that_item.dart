import 'package:Cliamizer/CommonUtils/image_utils.dart';
import 'package:Cliamizer/network/models/StatisticsResponse.dart';
import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:sizer/sizer.dart';

import '../../../generated/l10n.dart';
import '../../../res/app_ui.dart';

class RememberThatItem extends StatelessWidget {
  const RememberThatItem({Key? key, required this.index, this.aboutToExpireUnits}) : super(key: key);
  final int index;
  final AboutToExpireUnits? aboutToExpireUnits;

  @override
  Widget build(BuildContext context) {
    return Container(
      // Fixed size (not a % of the screen): fits the same on every phone.
      width: 85.w > 340 ? 340 : 85.w,
      padding: EdgeInsets.all(14),
      margin: EdgeInsetsDirectional.only(start: index == 0 ? 20 : 0),
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(20), color: AppUi.surface(context)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                  padding: EdgeInsets.all(8),
                  decoration:
                      BoxDecoration(borderRadius: BorderRadius.circular(200), color: Colors.blue.withOpacity(.2)),
                  child: SvgPicture.asset(
                    ImageUtils.getSVGPath('remember'),
                    width: 16,
                    height: 16,
                  )),
              SizedBox(
                width: 10,
              ),
              Expanded(
                  child: Text(
                S.of(context)!.youNeedToRenewUnit + " " + aboutToExpireUnits!.id.toString(),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(color: AppUi.valueText(context), fontSize: 12.5, fontWeight: FontWeight.w500),
              )),
              SizedBox(
                width: 10,
              ),
              SvgPicture.asset(
                ImageUtils.getSVGPath('alert'),
                width: 16,
                height: 16,
              )
            ],
          ),
          Divider(color: AppUi.divider(context), height: 16),
          Flexible(
            child: AutoSizeText(
              '${S.of(context).contractEndsOn.trim()} ${AppUi.ltr(aboutToExpireUnits!.endAt)}',
              maxLines: 2,
              minFontSize: 10,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(fontSize: 13, color: AppUi.labelText(context)),
            ),
          ),
        ],
      ),
    );
  }
}
