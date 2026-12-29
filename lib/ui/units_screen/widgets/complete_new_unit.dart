import 'dart:io';

import 'package:Cliamizer/ui/units_screen/units_presenter.dart';
import 'package:Cliamizer/ui/units_screen/units_provider.dart';
import 'package:Cliamizer/app_widgets/ui_kit/ui_kit.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import '../../../generated/l10n.dart';
import '../../../res/gaps.dart';
import 'build_building_units_dropdown.dart';

class CompleteNewUnit extends StatelessWidget {
  const CompleteNewUnit({Key? key, required this.provider, required this.presenter}) : super(key: key);
  final UnitProvider provider;
  final UnitPresenter presenter;

  @override
  Widget build(BuildContext context) {
    final dateFormat = DateFormat('yyyy-MM-dd', 'en');
    return Consumer<UnitProvider>(
      builder: (context, pr, child) => Container(
        color: AppUi.page(context),
        child: ListView(
          padding: const EdgeInsets.only(bottom: AppUi.pagePadding),
          children: [
            // One section title + one card: same fonts, sizes and gaps as
            // every other form (client note: less empty space, one font).
            SectionTitle(S.of(context).newLinkRequest),
            const SizedBox(height: AppUi.gap),
            InfoCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  _label(context, S.of(context).companyName),
                  AppTextBox(controller: pr.companyName, hint: S.of(context).companyName, readOnly: true),
                  _label(context, S.of(context).buildingName),
                  AppTextBox(controller: pr.buildingName, hint: S.of(context).buildingName, readOnly: true),
                  if (pr.isBuilding) ...[
                    _label(context, S.of(context).unitName),
                    BuildBuildingUnitDropDown(),
                  ],
                  if (provider.showUnitNumber) ...[
                    _label(context, S.of(context).unitName),
                    AppTextBox(
                      controller: TextEditingController(text: pr.unitNumber),
                      hint: S.of(context).unitName,
                      readOnly: true,
                    ),
                  ],
                  _label(context, S.of(context).contractNo),
                  AppTextBox(
                    controller: pr.contractNo,
                    hint: S.of(context).enterContractNoHere,
                    readOnly: pr.validated,
                  ),
                  const SizedBox(height: AppUi.gap),
                  Row(
                    children: [
                      Expanded(
                        child: AppPickerBox(
                          text: pr.isHasStartDate ? dateFormat.format(pr.startDate) : S.of(context).startDate,
                          isHint: !pr.isHasStartDate,
                          icon: Icons.calendar_month_rounded,
                          onTap: () async {
                            if (pr.validated) return;
                            final picked = await showDatePicker(
                              context: context,
                              initialDate: pr.startDate,
                              firstDate: DateTime(1900),
                              lastDate: DateTime.now().add(const Duration(days: 100000)),
                            );
                            if (picked != null) {
                              pr.startDate = picked;
                              pr.hasStartDate = true;
                            }
                          },
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: AppPickerBox(
                          text: pr.isHasEndDate ? dateFormat.format(pr.endDate) : S.of(context).endDate,
                          isHint: !pr.isHasEndDate,
                          icon: Icons.calendar_month_rounded,
                          onTap: () async {
                            if (pr.validated) return;
                            final picked = await showDatePicker(
                              context: context,
                              initialDate: pr.endDate,
                              firstDate: DateTime(1900),
                              lastDate: DateTime.now().add(const Duration(days: 100000)),
                            );
                            if (picked != null) {
                              pr.endDate = picked;
                              pr.hasEndDate = true;
                            }
                          },
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppUi.gap),
                  AttachmentPicker(
                    title: S.of(context).contractCopy,
                    maxFiles: 1,
                    boxHeight: 96,
                    files: [if (pr.contractImg.path.isNotEmpty) pr.contractImg],
                    onChanged: (f) => pr.contractImg = f.isEmpty ? File('') : f.first,
                  ),
                  const SizedBox(height: AppUi.gap),
                  AttachmentPicker(
                    title: S.of(context).idImage,
                    maxFiles: 1,
                    boxHeight: 96,
                    files: [if (pr.identityImg.path.isNotEmpty) pr.identityImg],
                    onChanged: (f) => pr.identityImg = f.isEmpty ? File('') : f.first,
                  ),
                  _label(context, S.of(context).requestNotes, required: false),
                  AppTextBox(
                    controller: pr.description,
                    hint: S.of(context).typeComment,
                    multiline: true,
                    height: 100,
                  ),
                ],
              ),
            ),
            Row(
              children: [
                Expanded(
                  child: AppOutlinedButton(
                    label: S.of(context).back,
                    onPressed: () {
                      pr.isQrCodeValid = !pr.isQrCodeValid;
                      pr.contractNo.clear();
                      pr.companyName.clear();
                      pr.buildingName.clear();
                      pr.description.clear();
                      pr.startDate = DateTime.now();
                      pr.endDate = DateTime.now();
                      pr.identityImg = File('');
                      pr.contractImg = File('');
                      pr.contractFiles = [];
                      pr.identityFiles = [];
                    },
                  ),
                ),
                const SizedBox(width: AppUi.gap),
                Expanded(
                  child: AppButton(
                    label: S.of(context).confirm,
                    onPressed: () async {
                      if (pr.contractNo.text.isEmpty || !pr.isHasStartDate || !pr.isHasEndDate) {
                        presenter.view.showToasts(S.of(context).enterAllData, 'error');
                        return;
                      }
                      if (pr.endDate.isBefore(pr.startDate)) {
                        presenter.view.showToasts(S.of(context).dateErrorMessage, 'error');
                        return;
                      }
                      final formData = FormData.fromMap({
                        "unit_code": pr.isBuilding
                            ? pr.selectedUnit
                            : pr.qrCode.text == ''
                                ? pr.buildingUnitCode
                                : pr.qrCode.text,
                        "contract_number": pr.contractNo.text,
                        "start_at": pr.startDate.toString(),
                        "end_at": pr.endDate.toString(),
                        "request_remarks": pr.description.text,
                      });
                      if (pr.contractImg.path.isNotEmpty) {
                        formData.files.addAll(await buildMultipartFiles([pr.contractImg], (_) => 'contract_attach'));
                      }
                      if (pr.identityImg.path.isNotEmpty) {
                        formData.files.addAll(await buildMultipartFiles([pr.identityImg], (_) => 'client_gov_id'));
                      }
                      await presenter.completeLinkRequestApiCall(formData, context);
                    },
                  ),
                ),
              ],
            ),
            Gaps.vGap16,
          ],
        ),
      ),
    );
  }

  /// Field label: same font/size/colour everywhere, red star when required.
  Widget _label(BuildContext context, String text, {bool required = true}) {
    return Padding(
      padding: const EdgeInsets.only(top: AppUi.gap, bottom: 6),
      child: Text.rich(
        TextSpan(children: [
          if (required) const TextSpan(text: '* ', style: TextStyle(color: AppUi.brandRed)),
          TextSpan(text: text),
        ]),
        style: TextStyle(fontSize: AppUi.formFont, fontWeight: FontWeight.w600, color: AppUi.valueText(context)),
      ),
    );
  }
}
