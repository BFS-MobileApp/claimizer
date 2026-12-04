import 'package:Cliamizer/ui/claims_screen/ClaimsProvider.dart';
import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';
import 'package:Cliamizer/app_widgets/ui_kit/ui_kit.dart';
import 'package:Cliamizer/res/app_ui.dart';
import 'package:flutter_svg/svg.dart';
import 'package:provider/provider.dart';
import 'package:sizer/sizer.dart';

import '../../../app_widgets/NoDataFoundGrid.dart';
import '../../../app_widgets/app_headline.dart';
import '../../../generated/l10n.dart';
import '../../../res/colors.dart';

class SubcategoryGrid extends StatelessWidget {
  const SubcategoryGrid({Key? key,required this.onSelected}) : super(key: key);

  final Function(int) onSelected;

  @override
  Widget build(BuildContext context) {
    return Consumer<ClaimsProvider>(
        builder: (ctx, pr, w) => Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                AppHeadline(title: S.of(context)!.selectClaimSubcategory),
                pr.subCategoryList.isNotEmpty
                    ? GridView.builder(
                  itemCount: pr.subCategoryList.length,
                        shrinkWrap: true,
                        physics: NeverScrollableScrollPhysics(),
                        gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
                          maxCrossAxisExtent: 34.w,
                          childAspectRatio: 1.1,
                          crossAxisSpacing: 8.0,
                          mainAxisSpacing: 8.0,
                        ),
                        itemBuilder: (BuildContext context, int index) {
                          return GestureDetector(
                            onTap: () {
                              pr.selectedClaimSubCategoryIndex = index;
                              onSelected(pr.subCategoryList[index].id);
                              pr.selectedSubCategory = pr.subCategoryList[index].name;
                              pr.currentStep < 5 ? pr.currentStep += 1 : null;
                            },
                            child: Container(
                              padding: EdgeInsets.all(8),
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                  color:
                                      pr.selectedClaimSubCategoryIndex == index ? MColors.primary_color : AppUi.surface(context),
                                  borderRadius: BorderRadius.circular(8),
                                  border: Border.all(color: AppUi.border(context), width: 1.2)),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  if (pr.subCategoryList[index]?.icon != null)
                                    SvgPicture.network(
                                      pr.subCategoryList[index]?.icon ?? '',
                                      width: 30,
                                    ),
                                  const SizedBox(height: 6),
                                  Flexible(
                                    child: TileLabel(group: _tileGroup, maxLines: 3,
                                      pr.subCategoryList[index].name,
                                      color: pr.selectedClaimSubCategoryIndex == index ? Colors.white : AppUi.valueText(context),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      )
                    : NoDataWidgetGrid(onRefresh: ()async{}),
              ],
            ));
  }
}

/// Shared text size for every tile of this grid.
final AutoSizeGroup _tileGroup = AutoSizeGroup();
