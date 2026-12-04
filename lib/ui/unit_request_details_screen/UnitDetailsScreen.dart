import 'dart:io';

import 'package:Cliamizer/CommonUtils/status_colors.dart';
import 'package:Cliamizer/app_widgets/ui_kit/ui_kit.dart';
import 'package:Cliamizer/base/view/base_state.dart';
import 'package:Cliamizer/network/models/UnitRequestResponse.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:oktoast/oktoast.dart';
import 'package:provider/provider.dart';

import '../../app_widgets/claimizer_app_bar.dart';
import '../../generated/l10n.dart';
import 'UnitDetailsPresenter.dart';
import 'UnitDetailsProvider.dart';

class UnitRequestDetailsScreen extends StatefulWidget {
  static const String TAG = "/UnitRequestDetailsScreen";
  final int? id;
  final UnitRequestDataBean? unitRequestDataBean;

  UnitRequestDetailsScreen({
    Key? key,
    this.id,
    this.unitRequestDataBean,
  }) : super(key: key);

  @override
  State<UnitRequestDetailsScreen> createState() => UnitRequestDetailsScreenState();
}

class UnitRequestDetailsScreenState extends BaseState<UnitRequestDetailsScreen, UnitDetailsPresenter>
    with AutomaticKeepAliveClientMixin, TickerProviderStateMixin {
  UnitDetailsProvider provider = UnitDetailsProvider();
  final DateFormat _dateFormatEN = DateFormat('yyyy-MM-dd', 'en');

  static const _invalidStatuses = ["rejected", "canceled", "cancelled", "terminated", "مفسوخ", "مرفوض", "ملغي"];

  @override
  void initState() {
    super.initState();
    provider = context.read<UnitDetailsProvider>();
    mPresenter.getUnitRequestDetailsDataApiCall(widget.unitRequestDataBean!.id!);
  }

  Future<DateTime?> _pickDate(DateTime initial) {
    return showDatePicker(
      context: context,
      initialDate: initial,
      firstDate: DateTime(1900),
      lastDate: DateTime.now().add(const Duration(days: 100000)),
    );
  }

  // ── Update ────────────────────────────────────────────────────────────────
  void _openUpdateSheet() {
    final requestId = widget.unitRequestDataBean!.id!;
    showUpdateSheet(
      context: context,
      title: S.of(context).update,
      hint: S.of(context).enterYourUpdateHere,
      onSubmit: (text, files) async {
        final formData = FormData();
        formData.fields
          ..add(MapEntry('comment', text))
          ..add(MapEntry('request_id', requestId.toString()));
        formData.files.addAll(await buildMultipartFiles(files, (i) => 'files[$i]'));
        await mPresenter.doPostCommentApiCall(formData, requestId);
      },
    );
  }

  // ── Unlink ────────────────────────────────────────────────────────────────
  void _openUnlinkSheet(UnitDetailsProvider pr) {
    pr.unlinkReason.clear();
    pr.unlinkDate = DateTime.now();
    showAppBottomSheet(
      context: context,
      title: '${S.of(context).unlinkUnit} ${pr.instance?.unitName ?? ''}',
      builder: (ctx) => ChangeNotifierProvider<UnitDetailsProvider>.value(
        value: pr,
        child: Consumer<UnitDetailsProvider>(
          builder: (ctx, p, _) => Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _statusDropdown(ctx, p),
              const SizedBox(height: AppUi.gap),
              AppPickerBox(
                text: _dateFormatEN.format(p.unlinkDate),
                icon: Icons.calendar_month_rounded,
                onTap: () async {
                  final picked = await _pickDate(p.unlinkDate);
                  if (picked != null) p.unlinkDate = picked;
                },
              ),
              const SizedBox(height: AppUi.gap),
              AppTextBox(
                controller: p.unlinkReason,
                hint: S.of(ctx).enterUnlinkReasonHere,
                multiline: true,
                height: 110,
              ),
              const SizedBox(height: 24),
              AppButton(
                label: S.of(ctx).confirm,
                onPressed: () {
                  if (p.unlinkReason.text.trim().isEmpty) {
                    showToast(S.of(ctx).enterMissingData, position: ToastPosition.center);
                    return null;
                  }
                  return mPresenter.unlinkUnitRequestApiCall({
                    'id': p.instance!.id,
                    'unlink_status': p.unlinkStatus.isEmpty ? 'finished' : p.unlinkStatus,
                    'unlink_reason': p.unlinkReason.text.trim(),
                    'unlink_date': p.unlinkDate.toString(),
                  });
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _statusDropdown(BuildContext context, UnitDetailsProvider p) {
    OutlineInputBorder b(Color c) =>
        OutlineInputBorder(borderRadius: BorderRadius.circular(AppUi.fieldRadius), borderSide: BorderSide(color: c));
    return DropdownButtonFormField<String>(
      value: p.unlinkStatus.isEmpty ? 'finished' : p.unlinkStatus,
      isExpanded: true,
      dropdownColor: AppUi.surface(context),
      icon: Icon(Icons.arrow_drop_down, color: AppUi.labelText(context)),
      style: TextStyle(fontSize: 16, color: AppUi.valueText(context)),
      decoration: InputDecoration(
        filled: true,
        fillColor: AppUi.fieldFill(context),
        contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        border: b(AppUi.border(context)),
        enabledBorder: b(AppUi.border(context)),
        focusedBorder: b(AppUi.blue),
      ),
      onChanged: (v) => p.unlinkStatus = v ?? 'finished',
      items: [
        DropdownMenuItem(value: 'finished', child: Text(S.of(context).finished)),
        DropdownMenuItem(value: 'terminated', child: Text(S.of(context).terminated)),
        DropdownMenuItem(value: 'canceled', child: Text(S.of(context).canceled)),
      ],
    );
  }

  // ── Renew ─────────────────────────────────────────────────────────────────
  void _openRenewSheet(UnitDetailsProvider pr) {
    pr.contractNo.clear();
    pr.renewNotes.clear();
    pr.endDate = DateTime.now();
    var contractFiles = <File>[];
    var idFiles = <File>[];
    showAppBottomSheet(
      context: context,
      title: S.of(context).renew,
      builder: (ctx) => ChangeNotifierProvider<UnitDetailsProvider>.value(
        value: pr,
        child: StatefulBuilder(
          builder: (ctx, setSheetState) => Consumer<UnitDetailsProvider>(
            builder: (ctx, p, _) => Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                AppTextBox(controller: p.contractNo, hint: S.of(ctx).enterContractNoHere),
                const SizedBox(height: AppUi.gap),
                AppPickerBox(
                  text: _dateFormatEN.format(p.endDate),
                  icon: Icons.calendar_month_rounded,
                  onTap: () async {
                    final picked = await _pickDate(p.endDate);
                    if (picked != null) p.endDate = picked;
                  },
                ),
                const SizedBox(height: 16),
                AttachmentPicker(
                  title: S.of(ctx).contractCopy,
                  files: contractFiles,
                  maxFiles: 1,
                  boxHeight: 96,
                  onChanged: (f) => setSheetState(() => contractFiles = f),
                ),
                const SizedBox(height: 16),
                AttachmentPicker(
                  title: S.of(ctx).idImage,
                  files: idFiles,
                  maxFiles: 1,
                  boxHeight: 96,
                  onChanged: (f) => setSheetState(() => idFiles = f),
                ),
                const SizedBox(height: 16),
                AppTextBox(
                  controller: p.renewNotes,
                  hint: S.of(ctx).enterRenewNotesHere,
                  multiline: true,
                  height: 100,
                ),
                const SizedBox(height: 24),
                AppButton(
                  label: S.of(ctx).renew,
                  onPressed: () async {
                    if (p.contractNo.text.trim().isEmpty) {
                      showToast(S.of(ctx).pleaseEnterContractNumber, position: ToastPosition.center);
                      return;
                    }
                    final data = <String, dynamic>{
                      "contract_no": p.contractNo.text.trim(),
                      "note": p.renewNotes.text.trim(),
                      "end_at": p.endDate.toString(),
                      "id": p.instance!.id,
                    };
                    final formData = FormData.fromMap(data);
                    if (contractFiles.isNotEmpty) {
                      formData.files.addAll(await buildMultipartFiles(contractFiles, (_) => 'contract_attach'));
                    }
                    if (idFiles.isNotEmpty) {
                      formData.files.addAll(await buildMultipartFiles(idFiles, (_) => 'client_gov_id'));
                    }
                    await mPresenter.renewUnitLinkRequestApiCall(formData, widget.unitRequestDataBean!.id!);
                  },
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
    return Consumer<UnitDetailsProvider>(builder: (context, pr, child) {
      final r = pr.instance;
      return Scaffold(
        backgroundColor: AppUi.page(context),
        body: SafeArea(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(AppUi.pagePadding, 8, AppUi.pagePadding, 8),
                child: ClaimizerAppBar(title: S.of(context).unitLinkRequestDetails),
              ),
              Expanded(child: r == null ? const SizedBox.shrink() : _buildBody(context, pr)),
            ],
          ),
        ),
      );
    });
  }

  Widget _buildBody(BuildContext context, UnitDetailsProvider pr) {
    final r = pr.instance!;
    final status = r.status ?? '';
    final isActive = !_invalidStatuses.contains(status.toLowerCase());
    final remarks = r.userRemarks?.toString();
    final updates = (r.comments ?? const [])
        .map((c) => UpdateEntry(html: c.content ?? '', createdAt: c.createdAt ?? '', files: c.files ?? const []))
        .toList();

    final buttons = <Widget>[
      if (isActive)
        AppButton(
          label: S.of(context).update,
          icon: Icons.refresh_rounded,
          color: AppUi.blue,
          showLoader: false,
          onPressed: _openUpdateSheet,
        ),
      if (isActive)
        AppButton(
          label: S.of(context).unlinkUnit,
          icon: Icons.link_off_rounded,
          color: AppUi.red,
          showLoader: false,
          onPressed: () => _openUnlinkSheet(pr),
        ),
      if (isActive)
        AppButton(
          label: S.of(context).renew,
          icon: Icons.history_rounded,
          color: AppUi.green,
          showLoader: false,
          onPressed: () => _openRenewSheet(pr),
        ),
    ];

    return ListView(
      padding: const EdgeInsets.fromLTRB(AppUi.pagePadding, 4, AppUi.pagePadding, AppUi.pagePadding),
      children: [
        InfoCard(
          child: Column(
            children: [
              CardHeader(
                title: '${S.of(context).unitRequestCode} ${AppUi.ltr(r.refCode)}',
                trailing: StatusChip(label: status, color: StatusColors.of(context, status)),
              ),
              InfoRow(label: S.of(context).yourUnit, value: r.unitName),
              InfoRow(label: S.of(context).yourBuilding, value: r.buildingName),
              InfoRow(label: S.of(context).unitType, value: r.unitType),
              InfoRow(label: S.of(context).company, value: r.company),
              InfoRow(label: S.of(context).contractNo, value: r.contractNumber),
              InfoRow(label: S.of(context).startDate, value: r.startAt),
              InfoRow(label: S.of(context).endDate, value: r.endAt),
            ],
          ),
        ),
        SectionTitle(S.of(context).userRemarks),
        const SizedBox(height: 8),
        InfoCard(
          child: Text(
            remarks == null || remarks.trim().isEmpty || remarks == 'null' ? S.of(context).na : remarks,
            style: TextStyle(fontSize: 14, height: 1.4, color: AppUi.valueText(context)),
          ),
        ),
        SectionTitle(S.of(context).imagesAndDocuments),
        const SizedBox(height: 8),
        InfoCard(
          child: RemoteFilesStrip(urls: [r.contractAttach ?? '', r.clientGovId ?? '']),
        ),
        UpdatesSection(entries: updates),
        const SizedBox(height: 4),
        for (var i = 0; i < buttons.length; i++) ...[
          if (i > 0) const SizedBox(height: AppUi.gap),
          buttons[i],
        ],
      ],
    );
  }

  @override
  UnitDetailsPresenter createPresenter() => UnitDetailsPresenter();

  @override
  bool get wantKeepAlive => true;
}
