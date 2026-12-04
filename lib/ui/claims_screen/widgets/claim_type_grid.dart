import 'package:Cliamizer/ui/claims_screen/ClaimsPresenter.dart';
import 'package:Cliamizer/ui/claims_screen/ClaimsProvider.dart';
import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';
import 'package:Cliamizer/app_widgets/ui_kit/ui_kit.dart';
import 'package:Cliamizer/res/app_ui.dart';
import 'package:provider/provider.dart';
import 'package:sizer/sizer.dart';

import '../../../app_widgets/NoDataFoundGrid.dart';
import '../../../app_widgets/app_headline.dart';
import '../../../generated/l10n.dart';
import '../../../res/colors.dart';
import 'claims_loading.dart';

class ClaimTypeGrid extends StatelessWidget {
  const ClaimTypeGrid({Key? key,required this.onSelected,required this.id,required this.presenter}) : super(key: key);
  final int id;
  final ClaimsPresenter presenter;
  final Function(int) onSelected;

  @override
  Widget build(BuildContext context) {
    return Consumer<ClaimsProvider>(
        builder: (ctx, pr, w) => Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                AppHeadline(title: S.of(context)!.selectClaimType),
                pr.claimTypeList.isNotEmpty
                    ? GridView.builder(
                        itemCount: pr.claimTypeList.length,
                        shrinkWrap: true,
                        physics: NeverScrollableScrollPhysics(),
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 3,
                          childAspectRatio: 1.5,
                          crossAxisSpacing: 8.0,
                          mainAxisSpacing: 8.0,
                        ),
                        itemBuilder: (BuildContext context, int index) {
                          return GestureDetector(
                            onTap: () {
                              pr.selectedClaimTypeIndex = index;
                              onSelected(pr.claimTypeList[index].id!);
                              pr.selectedType = pr.claimTypeList[index].name!;
                              pr.currentStep < 6 ? pr.currentStep += 1 : null;
                            },
                            child: Container(
                              padding: EdgeInsets.all(8),
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                  color: pr.selectedClaimTypeIndex == index ? MColors.primary_color : AppUi.surface(context),
                                  borderRadius: BorderRadius.circular(8),
                                  border: Border.all(color: AppUi.border(context), width: 1.2)),
                              child: TileLabel(group: _tileGroup, 
                                pr.claimTypeList[index].name ?? '',
                                maxLines: 3,
                                color: pr.selectedClaimTypeIndex == index ? Colors.white : AppUi.valueText(context),
                              ),
                            ),
                          );
                        },
                      )
                    : pr.dataLoaded
                        ? NoDataWidgetGrid(
                            onRefresh: () async {
                              presenter.getClaimTypeApiCall(id);
                            },
                          )
                        : const TileGridSkeleton(),
              ],
            ));
  }
}

/// Shared text size for every tile of this grid.
final AutoSizeGroup _tileGroup = AutoSizeGroup();
