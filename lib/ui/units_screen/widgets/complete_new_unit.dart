import 'dart:io';

import 'package:Cliamizer/ui/units_screen/units_presenter.dart';
import 'package:Cliamizer/ui/units_screen/units_provider.dart';
import 'package:Cliamizer/ui/units_screen/widgets/build_description_field.dart';
import 'package:Cliamizer/app_widgets/ui_kit/ui_kit.dart';
import 'package:Cliamizer/ui/units_screen/widgets/unit_number_item.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sizer/sizer.dart';
import '../../../generated/l10n.dart';
import '../../../res/colors.dart';
import '../../../res/gaps.dart';
import 'build_building_units_dropdown.dart';
import 'build_start_end_date_picker_fields.dart';
import 'building_name_field.dart';
import 'company_name_field.dart';
import 'contract_number_field.dart';

class CompleteNewUnit extends StatelessWidget {
  const CompleteNewUnit({Key? key, required this.provider, required this.presenter}) : super(key: key);
  final UnitProvider provider;
  final UnitPresenter presenter;

  @override
  Widget build(BuildContext context) {
    return Consumer<UnitProvider>(
      builder: (context, pr, child) => Container(
        color: AppUi.page(context),
        child: ListView(
          padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 3.w),
          children: [
            // Page Title
            Container(
              padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 4.w),
              decoration: BoxDecoration(
                color: AppUi.surface(context),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Container(
                    width: 1.w,
                    height: 5.w,
                    margin: EdgeInsetsDirectional.only(end: 3.w),
                    decoration: BoxDecoration(
                      color: MColors.primary_color,
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                  Text(
                    S.current!.newLinkRequest,
                    style: TextStyle(
                      fontSize: 14.5,
                      fontWeight: FontWeight.w700,
                      color: Theme.of(context).brightness == Brightness.dark ? Colors.white70 : Colors.black87,
                    ),
                  ),
                ],
              ),
            ),

            Gaps.vGap8,

            // Form Card
            Container(
              padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 4.w),
              decoration: BoxDecoration(
                color: AppUi.surface(context),
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 6,
                    offset: Offset(0, 2),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildFieldLabel(S.current!.companyName),
                  Gaps.vGap8,
                  CompanyNameField(provider: provider),

                  Gaps.vGap16,
                  _buildFieldLabel(S.current!.buildingName),
                  Gaps.vGap8,
                  BuildingNameField(provider: provider),

                  Gaps.vGap16,
                  Visibility(
                    visible: pr.isBuilding,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildFieldLabel(S.current!.unitName ?? "Unit Name"),
                        Gaps.vGap8,
                        BuildBuildingUnitDropDown(),
                        Gaps.vGap16,
                      ],
                    ),
                  ),

                  if (provider.showUnitNumber) ...[
                    _buildFieldLabel("Unit Number"),
                    Gaps.vGap8,
                    UnitNumberItem(provider: provider),
                    Gaps.vGap16,
                  ],

                  _buildFieldLabel(S.current!.contractNo),
                  Gaps.vGap8,
                  ContractField(provider: provider),

                  Gaps.vGap16,
                  StartEndDatePickerField(provider: provider),

                  Gaps.vGap16,
                  AttachmentPicker(
                    title: S.of(context).contractCopy,
                    maxFiles: 1,
                    boxHeight: 96,
                    files: [if (pr.contractImg.path.isNotEmpty) pr.contractImg],
                    onChanged: (f) => pr.contractImg = f.isEmpty ? File('') : f.first,
                  ),

                  Gaps.vGap16,
                  AttachmentPicker(
                    title: S.of(context).idImage,
                    maxFiles: 1,
                    boxHeight: 96,
                    files: [if (pr.identityImg.path.isNotEmpty) pr.identityImg],
                    onChanged: (f) => pr.identityImg = f.isEmpty ? File('') : f.first,
                  ),

                  Gaps.vGap16,
                  Text(
                    S.current!.requestNotes,
                    style: TextStyle(
                      fontSize: 12.5,
                      fontWeight: FontWeight.w600,
                      color: Theme.of(context).brightness == Brightness.dark ? Colors.white70 : Colors.black87,
                    ),
                  ),
                  Gaps.vGap8,
                  BuildDescriptionField(provider: provider),
                ],
              ),
            ),

            Gaps.vGap16,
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

  Widget _buildFieldLabel(String label) => Builder(builder: (context) => _fieldLabel(context, label));

  Widget _fieldLabel(BuildContext context, String label) {
    return RichText(
      text: TextSpan(
        children: [
          TextSpan(
            text: '* ',
            style: TextStyle(
              fontSize: 9.5,
              fontWeight: FontWeight.w600,
              color: MColors.primary_color,
            ),
          ),
          TextSpan(
            text: label,
            style: TextStyle(
              fontSize: 12.5,
              fontWeight: FontWeight.w600,
              color: Theme.of(context).brightness == Brightness.dark ? Colors.white70 : Colors.black87,
            ),
          ),
        ],
      ),
    );
  }
}
