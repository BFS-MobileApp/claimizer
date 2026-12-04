import 'package:Cliamizer/res/app_ui.dart';
import 'package:Cliamizer/ui/claims_screen/ClaimsProvider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../generated/l10n.dart';
import '../../../network/models/claim_available_time_response.dart';

class BuildTimeDropDown extends StatelessWidget {
  const BuildTimeDropDown({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Consumer<ClaimsProvider>(
      builder: (context, pr, child) => Container(
        // Same look as the other inputs (date field above, text boxes).
        height: AppUi.buttonHeight,
        padding: const EdgeInsets.symmetric(horizontal: 14),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(AppUi.fieldRadius),
          border: Border.all(color: AppUi.border(context)),
          color: AppUi.fieldFill(context),
        ),
        child: DropdownButtonHideUnderline(
          child: DropdownButton<String>(
            style: AppUi.fieldText(context, size: 15),
            dropdownColor: AppUi.surface(context),
            icon: Icon(Icons.arrow_drop_down, color: AppUi.labelText(context)),
            isExpanded: true,
            hint: Text(
              S.of(context)!.availableTime,
              style: TextStyle(fontSize: 14, color: AppUi.hintText(context)),
            ),
            value: pr.selectedTimeValue,
            onChanged: (String? newValue) {
              pr.selectedTimeValue = newValue!;
            },
            items: pr.claimAvailableTimeList.map((ClaimAvailableTimeDataBean value) {
              return DropdownMenuItem<String>(
                value: value.name,
                child: Text(value.name),
              );
            }).toList(),
          ),
        ),
      ),
    );
  }
}
