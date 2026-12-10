import 'package:Cliamizer/res/colors.dart';
import 'package:Cliamizer/ui/units_screen/units_provider.dart';
import 'package:flutter/material.dart';
import 'package:Cliamizer/res/app_ui.dart';
import 'package:provider/provider.dart';
import '../../../generated/l10n.dart';
import '../../../network/models/NewLinkListRequestResponse.dart';
import '../../../res/styles.dart';

class BuildBuildingUnitDropDown extends StatefulWidget {

  BuildBuildingUnitDropDown({Key? key}) : super(key: key);

  @override
  State<BuildBuildingUnitDropDown> createState() => _BuildBuildingUnitDropDownState();
}

class _BuildBuildingUnitDropDownState extends State<BuildBuildingUnitDropDown> {
  @override
  void initState() {
    super.initState();
    final pr = Provider.of<UnitProvider>(context, listen: false);
    if (pr.selectedUnit == null || pr.selectedUnit == '') {
      setState(() {
        pr.selectedUnit = pr.buildingUnitsList[0].code;
      });
  }}
  @override
  Widget build(BuildContext context) {
    return Consumer<UnitProvider>(
      builder: (context, pr, child){
        print(pr.selectedUnit);
        return Container(
          height: AppUi.buttonHeight,
          padding: const EdgeInsets.symmetric(horizontal: 14),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(AppUi.fieldRadius),
            border: Border.all(color: AppUi.border(context)),
            color: AppUi.fieldFill(context),
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              isExpanded: true,
              style: AppUi.fieldText(context, size: 15),
              dropdownColor: AppUi.surface(context),
              hint: Text(S.of(context).selectUnit, style: AppUi.fieldHint(context, size: 14)),
              value: pr.buildingUnitsList.any((e) => e.code == pr.selectedUnit)
                  ? pr.selectedUnit
                  : null,
              onChanged: (String? newValue) {
                setState(() {
                  pr.selectedUnit = newValue!;
                });
              },
              items: pr.buildingUnitsList.map((UnitsList value) {
                return DropdownMenuItem<String>(
                  value: value.code,
                  child: Text(value.propertyName),
                );
              }).toList(),
            ),

          ),
        );
      },
    );
  }
}
