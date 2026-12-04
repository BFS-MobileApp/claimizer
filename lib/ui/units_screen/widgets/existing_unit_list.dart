import 'package:Cliamizer/app_widgets/NoDataFound.dart';
import 'package:Cliamizer/app_widgets/ui_kit/ui_kit.dart';
import 'package:Cliamizer/ui/units_screen/units_presenter.dart';
import 'package:Cliamizer/ui/units_screen/units_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../generated/l10n.dart';

/// "My Units" list (default Units tab).
class ExistingUnitList extends StatefulWidget {
  ExistingUnitList({Key? key, required this.presenter, required this.provider}) : super(key: key);
  final UnitPresenter presenter;
  UnitProvider provider;

  @override
  State<ExistingUnitList> createState() => _ExistingUnitListState();
}

class _ExistingUnitListState extends State<ExistingUnitList> {
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    widget.provider = context.read<UnitProvider>();
    // First time the Units tab opens: no linked units -> go to "Add Your Unit".
    final redirect = !widget.provider.autoRedirectChecked;
    widget.provider.autoRedirectChecked = true;
    widget.presenter.getExistingUnitsApiCall(
      {'search': widget.provider.searchController.text.toString()},
      redirectIfEmpty: redirect,
    );
    super.initState();
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  Future<void> _reload() =>
      widget.presenter.getExistingUnitsApiCall({'search': widget.provider.searchController.text.toString()});

  @override
  Widget build(BuildContext context) {
    return Consumer<UnitProvider>(
      builder: (context, pr, child) {
        if (pr.unitsLoading) return const CardListSkeleton(rows: 7);
        if (pr.unitsList.isEmpty) return NoDataWidget(onRefresh: _reload);
        return RefreshIndicator(
          onRefresh: () async {
            pr.searchController.clear();
            await _reload();
          },
          child: ListView.builder(
            physics: const AlwaysScrollableScrollPhysics(),
            controller: _scrollController,
            padding: const EdgeInsets.only(bottom: AppUi.gap),
            itemCount: pr.unitsList.length,
            itemBuilder: (context, index) {
              final unit = pr.unitsList[index];
              return InfoCard(
                child: Column(
                  children: [
                    // Unit number + building on top (no contract number).
                    CardHeader(title: unit.name ?? '', subtitle: unit.building),
                    InfoRow(label: S.of(context).unitName, value: unit.name),
                    InfoRow(label: S.of(context).buildingName, value: unit.building),
                    InfoRow(label: S.of(context).unitType, value: unit.type),
                    InfoRow(label: S.of(context).company, value: unit.company),
                    InfoRow(label: S.of(context).contractNo, value: unit.id?.toString()),
                    InfoRow(label: S.of(context).startAt, value: unit.startAt),
                    InfoRow(label: S.of(context).endAt, value: unit.endAt),
                  ],
                ),
              );
            },
          ),
        );
      },
    );
  }
}
