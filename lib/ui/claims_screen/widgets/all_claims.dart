import 'package:Cliamizer/CommonUtils/status_colors.dart';
import 'package:Cliamizer/app_widgets/NoDataFound.dart';
import 'package:Cliamizer/app_widgets/ui_kit/ui_kit.dart';
import 'package:Cliamizer/ui/claims_details_screen/ClaimsDetailsScreen.dart';
import 'package:Cliamizer/ui/claims_screen/ClaimsPresenter.dart';
import 'package:Cliamizer/ui/claims_screen/ClaimsProvider.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../CommonUtils/utils.dart';
import '../../../generated/l10n.dart';

/// "My Claims" list — same card design as the link-requests list.
class AllClaims extends StatefulWidget {
  AllClaims({Key? key, required this.presenter, required this.provider}) : super(key: key);
  final ClaimsPresenter presenter;
  ClaimsProvider provider;

  @override
  State<AllClaims> createState() => _AllClaimsState();
}

class _AllClaimsState extends State<AllClaims> {
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    widget.provider = context.read<ClaimsProvider>();
    super.initState();
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<ClaimsProvider>(
      builder: (ctx, pr, w) => MediaQuery.removePadding(
        removeTop: true,
        context: context,
        child: pr.claimsLoading
            ? const CardListSkeleton(rows: 8)
            : pr.claimsList.isNotEmpty
            ? RefreshIndicator(
                onRefresh: () async {
                  pr.searchController.text = "";
                  widget.presenter.getClaims();
                },
                child: ListView.builder(
                  controller: _scrollController,
                  physics: const AlwaysScrollableScrollPhysics(),
                  padding: const EdgeInsets.only(bottom: AppUi.gap),
                  itemCount: pr.claimsList.length,
                  itemBuilder: (context, index) {
                    final claim = pr.claimsList[index];
                    final status = claim.status ?? '';
                    return InfoCard(
                      onTap: () => Navigator.push(
                        context,
                        CupertinoPageRoute(
                          builder: (_) => ClaimsDetailsScreen(id: claim.id, claimsDataBean: claim),
                        ),
                      ),
                      child: Column(
                        children: [
                          CardHeader(
                            title: '${S.of(context).claimNumber} ${AppUi.ltr(claim.referenceId)}',
                            trailing: StatusChip(label: status, color: StatusColors.of(context, status)),
                          ),
                          InfoRow(label: S.of(context).priority, value: claim.priority),
                          InfoRow(label: S.of(context).unitName, value: claim.unit?.name),
                          InfoRow(label: S.of(context).buildingName, value: claim.unit?.building),
                          InfoRow(label: S.of(context).claimCategory, value: claim.category?.name),
                          InfoRow(label: S.of(context).claimSubCategory, value: claim.subCategory?.name),
                          InfoRow(label: S.of(context).claimType, value: claim.type?.name),
                          InfoRow(
                            label: S.of(context).availableTime,
                            value: '${claim.availableDate ?? ''} ${claim.availableTime ?? ''}'.trim(),
                          ),
                          InfoRow(label: S.of(context).createdAt, value: Utils.formatDate(claim.createdAt)),
                        ],
                      ),
                    );
                  },
                ),
              )
            : NoDataWidget(onRefresh: () async => widget.presenter.getClaims()),
      ),
    );
  }
}
