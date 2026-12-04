import 'dart:async';

import 'package:Cliamizer/CommonUtils/status_colors.dart';
import 'package:Cliamizer/app_widgets/NoDataFound.dart';
import 'package:Cliamizer/app_widgets/ui_kit/ui_kit.dart';
import 'package:Cliamizer/ui/home_screen/HomeProvider.dart';
import 'package:Cliamizer/ui/units_screen/units_presenter.dart';
import 'package:Cliamizer/ui/units_screen/units_provider.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../../../CommonUtils/model_eventbus/EventBusUtils.dart';
import '../../../CommonUtils/model_eventbus/ReloadHomeEevet.dart';
import '../../../generated/l10n.dart';
import '../../unit_request_details_screen/UnitDetailsScreen.dart';

/// "Link Requests" list — the reference card design for the whole app.
class UnitLinkRequest extends StatefulWidget {
  UnitLinkRequest({Key? key, required this.presenter, required this.homeProvider, required this.provider})
      : super(key: key);
  final UnitPresenter presenter;
  final HomeProvider homeProvider;
  UnitProvider provider;

  @override
  State<UnitLinkRequest> createState() => _UnitLinkRequestState();
}

class _UnitLinkRequestState extends State<UnitLinkRequest> {
  final ScrollController _scrollController = ScrollController();
  StreamSubscription? _reloadSubscription;

  @override
  void initState() {
    widget.provider = context.read<UnitProvider>();
    _reloadSubscription = EventBusUtils.getInstance().on<ReloadEvent>().listen((event) {
      if (!mounted) return;
      if (event.isRefresh != null || event.isLangChanged != null) _reload();
    });
    _reload();
    super.initState();
  }

  @override
  void dispose() {
    _reloadSubscription?.cancel();
    _scrollController.dispose();
    super.dispose();
  }

  Future<void> _reload() =>
      widget.presenter.getUnitRequestsApiCall({'search': widget.provider.unitLinkSearchController.text.toString()});

  String _formatDate(String? date) {
    if (date == null || date.isEmpty) return '';
    try {
      return DateFormat('d/M/y h:mm a', 'en').format(DateTime.parse(date).toLocal());
    } catch (_) {
      return date;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<UnitProvider>(
      builder: (context, pr, child) {
        if (pr.requestsLoading) return const CardListSkeleton(rows: 8);
        if (pr.unitsRequestList.isEmpty) return NoDataWidget(onRefresh: _reload);
        return RefreshIndicator(
          onRefresh: () async {
            pr.unitLinkSearchController.clear();
            await _reload();
          },
          child: ListView.builder(
            controller: _scrollController,
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.only(bottom: AppUi.gap),
            itemCount: pr.unitsRequestList.length,
            itemBuilder: (context, index) {
              final item = pr.unitsRequestList[index];
              final status = item.status ?? '';
              return InfoCard(
                onTap: () => Navigator.push(
                  context,
                  CupertinoPageRoute(
                    builder: (context) => UnitRequestDetailsScreen(id: item.id!, unitRequestDataBean: item),
                  ),
                ),
                child: Column(
                  children: [
                    CardHeader(
                      title: '${S.of(context).unitRequestCode} ${AppUi.ltr(item.refCode)}',
                      trailing: StatusChip(label: status, color: StatusColors.of(context, status)),
                    ),
                    InfoRow(label: S.of(context).unitName, value: item.unitName),
                    InfoRow(label: S.of(context).buildingName, value: item.buildingName),
                    InfoRow(label: S.of(context).unitType, value: item.unitType),
                    InfoRow(label: S.of(context).company, value: item.company),
                    InfoRow(label: S.of(context).contractNo, value: item.contractNumber),
                    InfoRow(label: S.of(context).startAt, value: item.startAt),
                    InfoRow(label: S.of(context).endAt, value: item.endAt),
                    InfoRow(label: S.of(context).createdAt, value: _formatDate(item.createdAt)),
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
