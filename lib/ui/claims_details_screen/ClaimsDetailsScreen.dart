
import 'package:Cliamizer/CommonUtils/status_colors.dart';
import 'package:Cliamizer/CommonUtils/utils.dart';
import 'package:Cliamizer/app_widgets/ui_kit/ui_kit.dart';
import 'package:Cliamizer/base/view/base_state.dart';
import 'package:Cliamizer/ui/claims_details_screen/widgets/svg_image_widget.dart';
import 'package:Cliamizer/ui/claims_details_screen/widgets/technician_history.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:oktoast/oktoast.dart';
import 'package:provider/provider.dart';

import '../../app_widgets/claimizer_app_bar.dart';
import '../../generated/l10n.dart';
import '../../network/models/claims_response.dart';
import '../../res/assets_manager.dart';
import 'ClaimsDetailsPresenter.dart';
import 'ClaimsDetailsProvider.dart';

class ClaimsDetailsScreen extends StatefulWidget {
  static const String TAG = "/ClaimsDetailsScreen";
  final int? id;
  final ClaimsDataBean? claimsDataBean;

  ClaimsDetailsScreen({
    Key? key,
    this.id,
    this.claimsDataBean,
  }) : super(key: key);

  @override
  State<ClaimsDetailsScreen> createState() => ClaimsDetailsScreenState();
}

class ClaimsDetailsScreenState extends BaseState<ClaimsDetailsScreen, ClaimsDetailsPresenter>
    with AutomaticKeepAliveClientMixin, TickerProviderStateMixin {
  ClaimsDetailsProvider provider = ClaimsDetailsProvider();

  @override
  void initState() {
    super.initState();
    provider = context.read<ClaimsDetailsProvider>();
    mPresenter.getClaimDetailsDataApiCall(widget.claimsDataBean!.referenceId);
  }

  // ── Status helpers ────────────────────────────────────────────────────────
  bool _isAny(String status, List<String> values) => values.contains(status.toLowerCase().trim());

  bool _isClosedOrCancelled(String s) => _isAny(s, ['closed', 'مغلق', 'cancelled', 'canceled', 'ملغي']);

  bool _isNew(String s) => _isAny(s, ['new', 'جديد']);

  bool _isCompleted(String s) => _isAny(s, ['completed', 'مكتمل']);

  // ── Actions ───────────────────────────────────────────────────────────────
  void _openUpdateSheet() {
    showUpdateSheet(
      context: context,
      title: S.of(context).claimUpdate,
      hint: S.of(context).enterYourUpdateHere,
      onSubmit: (text, files) async {
        final formData = FormData();
        formData.fields
          ..add(MapEntry('comment', text))
          ..add(MapEntry('claim_id', widget.claimsDataBean!.id.toString()));
        formData.files.addAll(await buildMultipartFiles(files, (i) => 'file[$i]'));
        await mPresenter.doPostCommentApiCall(formData, widget.claimsDataBean!.referenceId, context);
      },
    );
  }

  void _confirmCancelOrClose({required bool isCancel, required String referenceId}) {
    showAppConfirmDialog(
      context: context,
      title: isCancel ? S.of(context).cancelThisClaim : S.of(context).closeThisClaim,
      message: isCancel ? S.of(context).cancelClaimWarning : S.of(context).closeClaimWarning,
      onConfirm: () => AppLoadingOverlay.run(context, () => mPresenter.closeClaimApiCall(referenceId)),
    );
  }

  void _openRatingDialog(String referenceId) {
    int rating = 0;
    final feedbackController = TextEditingController();
    showDialog(
      context: context,
      barrierDismissible: false,
      barrierColor: Colors.black54,
      builder: (dialogContext) => Dialog(
        backgroundColor: AppUi.surface(dialogContext),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
        child: StatefulBuilder(
          builder: (ctx, setDialogState) => SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Text(S.of(ctx).rateOurService,
                      style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: AppUi.valueText(ctx))),
                ),
                const SizedBox(height: 8),
                Center(
                  child: Text(S.of(ctx).howWouldYouRateOurService,
                      textAlign: TextAlign.center, style: TextStyle(fontSize: 14, color: AppUi.labelText(ctx))),
                ),
                const SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(5, (index) {
                    final selected = index < rating;
                    return GestureDetector(
                      onTap: () => setDialogState(() => rating = index + 1),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 4),
                        child: Icon(
                          selected ? Icons.star_rounded : Icons.star_border_rounded,
                          size: 36,
                          color: selected ? Colors.amber : AppUi.hintText(ctx),
                        ),
                      ),
                    );
                  }),
                ),
                const SizedBox(height: 20),
                SectionTitle(S.of(ctx).feedback),
                const SizedBox(height: 8),
                AppTextBox(
                  controller: feedbackController,
                  hint: S.of(ctx).writeYourFeedbackHere,
                  multiline: true,
                  height: 100,
                ),
                const SizedBox(height: 20),
                Row(
                  children: [
                    Expanded(
                      child: AppOutlinedButton(
                        label: S.of(ctx).cancel,
                        height: 44,
                        onPressed: () => Navigator.pop(dialogContext),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: AppButton(
                        label: S.of(ctx).submit,
                        height: 44,
                        onPressed: () {
                          if (rating == 0) {
                            showToast(S.of(ctx).pleaseSelectRating, position: ToastPosition.center);
                            return null;
                          }
                          return mPresenter.addRateApiCall(
                            rate: rating,
                            feedback: feedbackController.text.trim(),
                            claimId: widget.id.toString(),
                            ctx: ctx,
                            referenceId: referenceId,
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // ── UI ────────────────────────────────────────────────────────────────────
  @override
  Widget build(BuildContext context) {
    super.build(context);
    return Consumer<ClaimsDetailsProvider>(builder: (context, pr, child) {
      final claim = pr.instance;
      return Scaffold(
        backgroundColor: AppUi.page(context),
        body: SafeArea(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(AppUi.pagePadding, 8, AppUi.pagePadding, 8),
                child: Row(
                  children: [
                    Expanded(child: ClaimizerAppBar(title: S.of(context).claimDetails)),
                    if (claim != null)
                      GestureDetector(
                        onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => TechnicianHistory(
                              employeeList: claim.employees,
                              logList: claim.logs,
                              timeList: claim.times,
                            ),
                          ),
                        ),
                        child: SVGImageWidget(image: AssetsManager.timeHistory, width: 28, height: 28),
                      ),
                  ],
                ),
              ),
              Expanded(child: claim == null ? const SizedBox.shrink() : _buildBody(context, claim)),
            ],
          ),
        ),
      );
    });
  }

  Widget _buildBody(BuildContext context, dynamic claim) {
    final String status = claim.status ?? '';
    final files = (claim.files as List<dynamic>? ?? [])
        .map((f) => f is Map ? (f['file_url'] ?? '').toString() : f.toString())
        .toList();
    final updates = (claim.comments?.data ?? const [])
        .map<UpdateEntry>((c) => UpdateEntry(
              html: c.comment,
              createdAt: c.createdAt,
              files: (c.files ?? const [])
                  .map<String>((f) => f is Map ? (f['file_url'] ?? '').toString() : f.toString())
                  .toList(),
            ))
        .toList();

    return ListView(
      padding: const EdgeInsets.fromLTRB(AppUi.pagePadding, 4, AppUi.pagePadding, AppUi.pagePadding),
      children: [
        // ── Building guidance (only while the claim is not finished) ──
        if (!_isCompleted(status) && !_isClosedOrCancelled(status))
          GuidanceNotice(message: provider.guidanceMessage),
        // ── Request data ──
        InfoCard(
          child: Column(
            children: [
              CardHeader(
                title: '${S.of(context).claimNumber} ${AppUi.ltr(claim.referenceId)}', // same number as the list card
                subtitle: claim.unit?.building,
                trailing: StatusChip(label: status, color: StatusColors.of(context, status)),
              ),
              InfoRow(label: S.of(context).yourBuilding, value: claim.unit?.building),
              InfoRow(label: S.of(context).yourUnit, value: claim.unit?.name),
              InfoRow(label: S.of(context).claimCategory, value: claim.category?.name),
              InfoRow(label: S.of(context).claimSubCategory, value: claim.subCategory?.name),
              InfoRow(label: S.of(context).claimType, value: claim.type?.name),
              InfoRow(label: S.of(context).priority, value: claim.priority),
              InfoRow(
                label: S.of(context).availableTime,
                value: "${claim.availableDate ?? ''} - ${widget.claimsDataBean?.availableTime ?? ''}",
              ),
              InfoRow(label: S.of(context).createdAt, value: Utils.formatDate(claim.createdAt)),
            ],
          ),
        ),
        // ── Description ──
        SectionTitle(S.of(context).description),
        const SizedBox(height: 8),
        InfoCard(
          child: Text(
            (claim.description ?? '').toString().trim().isEmpty ? S.of(context).na : claim.description,
            style: TextStyle(fontSize: 14, height: 1.4, color: AppUi.valueText(context)),
          ),
        ),
        // ── Attachments ──
        SectionTitle(S.of(context).imagesAndDocuments),
        const SizedBox(height: 8),
        InfoCard(child: RemoteFilesStrip(urls: files)),
        // ── Updates ──
        UpdatesSection(entries: updates),
        // ── Rating ──
        if (claim.rate != null) _buildRatingCard(context, claim),
        const SizedBox(height: 4),
        // ── Actions ──
        ..._buildActions(context, claim, status),
      ],
    );
  }

  Widget _buildRatingCard(BuildContext context, dynamic claim) {
    final rate = double.tryParse(claim.rate.toString()) ?? 0;
    final String? feedback = claim.feedback?.toString();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SectionTitle(S.of(context).rating),
        const SizedBox(height: 8),
        InfoCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(S.of(context).myRating, style: TextStyle(fontSize: 13, color: AppUi.labelText(context))),
              const SizedBox(height: 6),
              Row(
                children: List.generate(5, (i) {
                  final icon = i + 1 <= rate
                      ? Icons.star_rounded
                      : (i + 0.5 <= rate ? Icons.star_half_rounded : Icons.star_border_rounded);
                  return Icon(icon, size: 24, color: i < rate ? Colors.amber : AppUi.hintText(context));
                }),
              ),
              if (feedback != null && feedback.trim().isNotEmpty) ...[
                const SizedBox(height: 10),
                Text(S.of(context).myFeedback, style: TextStyle(fontSize: 13, color: AppUi.labelText(context))),
                const SizedBox(height: 4),
                Text(feedback, style: TextStyle(fontSize: 14, color: AppUi.valueText(context))),
              ],
            ],
          ),
        ),
      ],
    );
  }

  List<Widget> _buildActions(BuildContext context, dynamic claim, String status) {
    final buttons = <Widget>[
      if (!_isClosedOrCancelled(status))
        AppButton(
          label: S.of(context).update,
          icon: Icons.refresh_rounded,
          color: AppUi.blue,
          showLoader: false,
          onPressed: _openUpdateSheet,
        ),
      if (_isNew(status))
        AppButton(
          label: S.of(context).cancelClaim,
          icon: Icons.delete_outline_rounded,
          color: AppUi.red,
          showLoader: false,
          onPressed: () => _confirmCancelOrClose(isCancel: true, referenceId: claim.referenceId),
        ),
      if (_isCompleted(status))
        AppButton(
          label: S.of(context).closeClaim,
          icon: Icons.task_alt_rounded,
          color: AppUi.red,
          showLoader: false,
          onPressed: () => _confirmCancelOrClose(isCancel: false, referenceId: claim.referenceId),
        ),
      if (claim.rate == null && _isClosedOrCancelled(status))
        AppButton(
          label: S.of(context).rate,
          icon: Icons.star_rounded,
          color: AppUi.green,
          showLoader: false,
          onPressed: () => _openRatingDialog(claim.referenceId),
        ),
    ];
    return [
      for (var i = 0; i < buttons.length; i++) ...[
        if (i > 0) const SizedBox(height: AppUi.gap),
        buttons[i],
      ],
    ];
  }

  @override
  ClaimsDetailsPresenter createPresenter() => ClaimsDetailsPresenter();

  @override
  bool get wantKeepAlive => true;
}
