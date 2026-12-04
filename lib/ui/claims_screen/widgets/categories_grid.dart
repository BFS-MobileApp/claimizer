import 'package:Cliamizer/network/models/categories_response.dart';
import 'package:Cliamizer/ui/claims_screen/ClaimsProvider.dart';
import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';
import 'package:Cliamizer/app_widgets/ui_kit/ui_kit.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';
import 'package:sizer/sizer.dart';

import '../../../app_widgets/NoDataFoundGrid.dart';
import '../../../app_widgets/app_headline.dart';
import '../../../generated/l10n.dart';
import '../../../res/colors.dart';
import '../ClaimsPresenter.dart';
import 'claims_loading.dart';

/// Claim category step.
///
/// When the company defined category groups (GET claims/category-groups),
/// categories are shown as collapsible groups: the default group is open,
/// empty groups are hidden and categories without a group come last with no
/// header. Companies without groups keep the original flat grid.
class CategoriesGrid extends StatelessWidget {
  const CategoriesGrid({Key? key, required this.onSelected, required this.presenter, required this.id})
      : super(key: key);
  final ClaimsPresenter presenter;
  final Function(int) onSelected;
  final int id;

  @override
  Widget build(BuildContext context) {
    return Consumer<ClaimsProvider>(
      builder: (ctx, pr, w) => Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          AppHeadline(title: S.of(context).selectClaimCategory),
          const SizedBox(height: 8),
          if (pr.categoriesList.isNotEmpty)
            _buildContent(context, pr)
          else if (pr.dataLoaded)
            NoDataWidgetGrid(onRefresh: () async => presenter.getCategoryApiCall(id))
          else
            const TileGridSkeleton(childAspectRatio: 1.1),
        ],
      ),
    );
  }

  Widget _buildContent(BuildContext context, ClaimsProvider pr) {
    // Global indexes into pr.categoriesList, grouped.
    final byGroup = <int, List<int>>{};
    final ungrouped = <int>[];
    final groupIds = pr.categoryGroups.map((g) => g.id).toSet();
    for (var i = 0; i < pr.categoriesList.length; i++) {
      final gid = pr.categoriesList[i].categoryGroupId;
      if (gid != null && groupIds.contains(gid)) {
        byGroup.putIfAbsent(gid, () => []).add(i);
      } else {
        ungrouped.add(i);
      }
    }
    final visibleGroups = pr.categoryGroups.where((g) => byGroup.containsKey(g.id)).toList();

    // No groups configured (or none used): original flat grid.
    if (visibleGroups.isEmpty) {
      return _grid(context, pr, List.generate(pr.categoriesList.length, (i) => i));
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (final group in visibleGroups) _groupSection(context, pr, group, byGroup[group.id]!),
        if (ungrouped.isNotEmpty) ...[
          const SizedBox(height: 4),
          _grid(context, pr, ungrouped),
        ],
      ],
    );
  }

  Widget _groupSection(BuildContext context, ClaimsProvider pr, CategoryGroup group, List<int> indexes) {
    final expanded = pr.expandedGroupId == group.id;
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      decoration: BoxDecoration(
        color: AppUi.surface(context),
        borderRadius: BorderRadius.circular(AppUi.cardRadius),
        border: Border.all(color: AppUi.border(context)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          InkWell(
            borderRadius: BorderRadius.circular(AppUi.cardRadius),
            onTap: () => pr.setExpandedGroup(expanded ? null : group.id),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
              child: Row(
                children: [
                  Container(
                    width: 3.5,
                    height: 18,
                    decoration: BoxDecoration(color: AppUi.brandRed, borderRadius: BorderRadius.circular(2)),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      group.name,
                      style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: AppUi.valueText(context)),
                    ),
                  ),
                  Icon(
                    expanded ? Icons.keyboard_arrow_up_rounded : Icons.keyboard_arrow_down_rounded,
                    color: AppUi.labelText(context),
                  ),
                ],
              ),
            ),
          ),
          if (expanded)
            Padding(
              padding: const EdgeInsets.fromLTRB(8, 0, 8, 8),
              child: _grid(context, pr, indexes),
            ),
        ],
      ),
    );
  }

  Widget _grid(BuildContext context, ClaimsProvider pr, List<int> indexes) {
    return GridView.builder(
      itemCount: indexes.length,
      shrinkWrap: true,
      padding: EdgeInsets.zero,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
        childAspectRatio: 1.1,
        maxCrossAxisExtent: 34.w,
        crossAxisSpacing: 8.0,
        mainAxisSpacing: 8.0,
      ),
      itemBuilder: (context, i) => _tile(context, pr, indexes[i]),
    );
  }

  Widget _tile(BuildContext context, ClaimsProvider pr, int index) {
    final category = pr.categoriesList[index];
    final selected = pr.selectedClaimCategoryIndex == index;
    return GestureDetector(
      onTap: () {
        pr.selectedClaimCategoryIndex = index;
        onSelected(index);
        pr.selectedCategory = category.name;
        pr.currentStep < 4 ? pr.currentStep += 1 : null;
      },
      child: Container(
        padding: const EdgeInsets.all(6),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: selected ? MColors.primary_color : AppUi.surface(context),
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: AppUi.border(context), width: 1.2),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (category.icon.isNotEmpty) SvgPicture.network(category.icon, width: 30),
            const SizedBox(height: 6),
            Flexible(
              child: TileLabel(group: _tileGroup, maxLines: 3, category.name, color: selected ? Colors.white : AppUi.valueText(context)),
            ),
          ],
        ),
      ),
    );
  }
}

/// Shared text size for every tile of this grid.
final AutoSizeGroup _tileGroup = AutoSizeGroup();
