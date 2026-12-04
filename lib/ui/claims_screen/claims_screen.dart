import 'dart:io';

import 'package:Cliamizer/base/view/base_state.dart';
import 'package:Cliamizer/ui/claims_screen/ClaimsProvider.dart';
import 'package:Cliamizer/ui/claims_screen/widgets/all_claims.dart';
import 'package:Cliamizer/ui/claims_screen/widgets/build_date_picker.dart';
import 'package:Cliamizer/ui/claims_screen/widgets/build_description_field.dart';
import 'package:Cliamizer/ui/claims_screen/widgets/build_drop_time.dart';
import 'package:Cliamizer/app_widgets/ui_kit/ui_kit.dart';
import 'package:image_picker/image_picker.dart';
import 'package:Cliamizer/ui/claims_screen/widgets/building_grid.dart';
import 'package:Cliamizer/ui/claims_screen/widgets/categories_grid.dart';
import 'package:Cliamizer/ui/claims_screen/widgets/claim_type_grid.dart';
import 'package:Cliamizer/ui/claims_screen/widgets/subcategory_grid.dart';
import 'package:Cliamizer/ui/claims_screen/widgets/units_grid.dart';
import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:sizer/sizer.dart';
import '../../CommonUtils/FullScreenImage.dart';
import '../../CommonUtils/image_utils.dart';
import '../../CommonUtils/model_eventbus/EventBusUtils.dart';
import '../../CommonUtils/model_eventbus/ReloadClaimsEevet.dart';
import '../../app_widgets/app_headline.dart';
import '../../app_widgets/custom_stepper.dart' as appStepper;
import '../../generated/l10n.dart';
import '../../res/colors.dart';
import '../../res/gaps.dart';
import '../../res/setting.dart';
import '../../res/styles.dart';
import 'ClaimsPresenter.dart';

class ClaimsScreen extends StatefulWidget {
  static const String TAG = "/ClaimsScreen";

  const ClaimsScreen({Key? key}) : super(key: key);

  @override
  State<ClaimsScreen> createState() => ClaimsScreenState();
}

class ClaimsScreenState extends BaseState<ClaimsScreen, ClaimsPresenter>
    with AutomaticKeepAliveClientMixin, TickerProviderStateMixin {
  final DateFormat _dateFormatEN = DateFormat('yyyy-MM-dd', 'en');
  final DateFormat _dateFormatAR = DateFormat('yyyy-MM-dd', 'ar');

  int selectedBuildingId = 0;
  int selectedUnitId = 0;
  int selectedCategoryId = 0;
  int selectedSubCategoryId = 0;
  int selectedTypeId = 0;

  ClaimsProvider provider = ClaimsProvider();

  final searchController = TextEditingController();

  @override
  void initState() {
    provider = context.read<ClaimsProvider>();
    if (provider.homeFilter.isNotEmpty) {
      provider.selectedIndex = 1;
    }
    EventBusUtils.getInstance().on<ReloadClaimsEvent>().listen((event) {
      if (event.isRefresh != null) {
        mPresenter.getClaims();
      }
    });
    WidgetsBinding.instance.addPostFrameCallback((_) {
      mPresenter.getGlobalSettings();
      mPresenter.getClaims();
    });
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
    provider.homeFilter = '';
    // Reset after the widget tree is unlocked (notifying listeners during
    // dispose throws "setState() called when widget tree was locked").
    final p = provider;
    Future.microtask(p.reset);
  }

  // ─── Validates all selected files. Returns true if all are within limit. ──
  bool _validateFileSizes(ClaimsProvider pr) {
    int maxFileSizeMb = pr.maxFileSize ?? 5;
    int maxFileSizeBytes = maxFileSizeMb * 1024 * 1024;

    // Check gallery files
    for (final xFile in pr.imageFiles) {
      final file = File(xFile.path);
      if (file.existsSync() && file.lengthSync() > maxFileSizeBytes) {
        showToasts("${S.current.fileSizeExceeded} ($maxFileSizeMb MB)", "Error");
        return false;
      }
    }

    // Check camera file
    if (pr.file.path.isNotEmpty) {
      final file = File(pr.file.path);
      if (file.existsSync() && file.lengthSync() > maxFileSizeBytes) {
        showToasts("${S.current.fileSizeExceeded} ($maxFileSizeMb MB)", "Error");
        return false;
      }
    }

    return true;
  }

  List<String> cardTitles = [
    S.current.addNewClaim,
    S.current.myClaims,
  ];
  List<String> cardImages = [
    'newclaims',
    'allclaims',
  ];

  @override
  Widget build(BuildContext context) {
    super.build(context);
    mPresenter.view.closeProgress();
    return Scaffold(
      backgroundColor: AppUi.page(context),
      body: SafeArea(
        bottom: false,
        child: Consumer<ClaimsProvider>(
          builder: (context, pr, child) => Padding(
            padding: const EdgeInsets.fromLTRB(AppUi.pagePadding, AppUi.pagePadding, AppUi.pagePadding, 0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                SectionTitle(S.of(context).claimManagement),
                const SizedBox(height: AppUi.gap),
                AppTabCards(
                  selected: pr.selectedIndex,
                  onSelected: (i) => pr.selectedIndex = i,
                  items: [
                    for (var i = 0; i < cardTitles.length; i++)
                      AppTabItem(
                        title: cardTitles[i],
                        iconBuilder: (c) => SvgPicture.asset(ImageUtils.getSVGPath(cardImages[i]), color: c, height: 22),
                      ),
                  ],
                ),
                const SizedBox(height: AppUi.gap),
                if (pr.selectedIndex != 0) ...[
                  AppSearchField(
                    controller: pr.searchController,
                    onSearch: () => mPresenter.getClaims(),
                    onChanged: (value) => pr.searchValue = value,
                  ),
                  const SizedBox(height: AppUi.gap),
                ],
                Expanded(
                  child: pr.selectedIndex == 0
                      ? pr.isStepsFinished
                          ? _buildReviewStep(context, pr)
                          : _buildStepperStep(context, pr)
                      : AllClaims(presenter: mPresenter, provider: pr),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  bool isImage(String path) {
    final ext = path.toLowerCase();
    return ext.endsWith('.jpg') || ext.endsWith('.jpeg') || ext.endsWith('.png');
  }

  // --- Review / Summary screen ---------------------------------------------
  List<File> _selectedFiles(ClaimsProvider pr) => [
        if (pr.file.path.isNotEmpty) pr.file,
        ...pr.imageFiles.map((x) => File(x.path)),
      ];

  Future<void> _submitClaim(ClaimsProvider pr) async {
    if (!_validateFileSizes(pr)) return;
    final formData = FormData();
    final files = _selectedFiles(pr);
    for (var i = 0; i < files.length; i++) {
      final path = files[i].path;
      if (isImage(path)) {
        final compressed = await mPresenter.compressFile(files[i]);
        formData.files.add(MapEntry(
          'file[$i]',
          compressed != null
              ? MultipartFile.fromBytes(compressed, filename: AttachmentRules.fileName(path))
              : await MultipartFile.fromFile(path, filename: AttachmentRules.fileName(path)),
        ));
      } else {
        formData.files.addAll(await buildMultipartFiles([files[i]], (_) => 'file[$i]'));
      }
    }
    formData.fields.addAll([
      MapEntry("unit_id", (selectedUnitId == 0 ? provider.selectedUnitIndex : selectedUnitId).toString()),
      MapEntry("category_id", selectedCategoryId.toString()),
      MapEntry("sub_category_id", selectedSubCategoryId.toString()),
      MapEntry("claim_type_id", selectedTypeId.toString()),
      MapEntry("description", provider.description.text),
      MapEntry(
        "available_date",
        provider.selectedDate != ''
            ? DateFormat('yyyy-MM-dd', 'en').format(provider.selectedDate)
            : DateFormat('yyyy-MM-dd', 'en').format(DateTime.now()),
      ),
      MapEntry("available_time", provider.selectedTimeValue.toString()),
    ]);
    await mPresenter.postClaimRequestApiCall(formData);
  }

  Widget _buildReviewStep(BuildContext context, ClaimsProvider pr) {
    final files = _selectedFiles(pr);
    final date = pr.selectedDate == ''
        ? DateFormat('yyyy-MM-dd', 'en').format(DateTime.now())
        : Setting.mobileLanguage.value == Locale("en")
            ? _dateFormatEN.format(pr.selectedDate)
            : _dateFormatAR.format(pr.selectedDate);
    return ListView(
      padding: const EdgeInsets.only(bottom: AppUi.pagePadding),
      children: [
        Text(S.of(context).newClaimsDetails,
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: AppUi.titleRed(context))),
        const SizedBox(height: AppUi.gap),
        InfoCard(
          child: Column(
            children: [
              InfoRow(label: S.of(context).yourBuilding, value: pr.selectedBuilding),
              InfoRow(label: S.of(context).yourUnit, value: pr.selectedUnit),
              InfoRow(label: S.of(context).claimCategory, value: pr.selectedCategory),
              InfoRow(label: S.of(context).claimSubCategory, value: pr.selectedSubCategory),
              InfoRow(label: S.of(context).claimType, value: pr.selectedType),
              InfoRow(label: S.of(context).availableTime, value: '$date ${pr.selectedTimeValue ?? ''}'),
            ],
          ),
        ),
        if (pr.description.text.isNotEmpty) ...[
          SectionTitle(S.of(context).description),
          const SizedBox(height: 8),
          InfoCard(
            child: Text(pr.description.text, style: TextStyle(fontSize: 14, color: AppUi.valueText(context))),
          ),
        ],
        SectionTitle(S.of(context).imagesAndDocuments),
        const SizedBox(height: 8),
        InfoCard(
          child: files.isEmpty
              ? Text(S.of(context).noFiles, style: TextStyle(fontSize: 13, color: AppUi.labelText(context)))
              : Wrap(
                  spacing: 10,
                  runSpacing: 10,
                  children: files.map((f) => _buildImageItem(context, f.path)).toList(),
                ),
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            Expanded(
              child: AppOutlinedButton(
                label: S.of(context).back,
                onPressed: () => pr.isStepsFinished = !pr.isStepsFinished,
              ),
            ),
            const SizedBox(width: AppUi.gap),
            Expanded(
              child: AppButton(label: S.of(context).confirm, onPressed: () => _submitClaim(pr)),
            ),
          ],
        ),
      ],
    );
  }

  // ─── Stepper screen ────────────────────────────────────────────────────────
  Widget _buildStepperStep(BuildContext context, ClaimsProvider pr) {
    return Container(
      padding: EdgeInsets.zero,
      margin: EdgeInsets.zero,
      decoration: BoxDecoration(
          color: Theme.of(context).scaffoldBackgroundColor,
          borderRadius: BorderRadius.circular(8)),
      child: Column(
        children: [
          Padding(
            padding: EdgeInsetsDirectional.only(start: 20),
            child: Row(
              children: [
                Visibility(
                  visible: pr.currentStep != 0,
                  child: InkWell(
                    onTap: () => pr.currentStep > 0 ? --pr.currentStep : null,
                    child: Setting.mobileLanguage.value != Locale("en")
                        ? RotatedBox(
                      quarterTurns: 2,
                      child: SvgPicture.asset(
                        ImageUtils.getSVGPath("back_icon"),
                        width: 30,
                        color: Theme.of(context).indicatorColor,
                      ),
                    )
                        : SvgPicture.asset(
                      ImageUtils.getSVGPath("back_icon"),
                      width: 30,
                      color: Theme.of(context).indicatorColor,
                    ),
                  ),
                ),
                Expanded(
                  child: Center(
                    child: Text(S.of(context).addNewClaim,
                        style: Theme.of(context).appBarTheme.titleTextStyle),
                  ),
                ),
              ],
            ),
          ),
          Gaps.vGap12,
          Expanded(
            child: Theme(
              data: Theme.of(context).copyWith(
                  canvasColor: Theme.of(context).scaffoldBackgroundColor,
                  colorScheme: Theme.of(context).colorScheme.copyWith(
                      primary: MColors.primary_color, secondary: Colors.teal)),
              child: appStepper.Stepper(
                  elevation: 0,
                  type: appStepper.StepperType.horizontal,
                  physics: BouncingScrollPhysics(),
                  currentStep: pr.currentStep,
                  controlsBuilder: (context, details) {
                    return pr.currentStep != 5
                        ? const SizedBox.shrink()
                        : Padding(
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            child: AppButton(
                              label: S.of(context).confirm,
                              showLoader: false,
                              onPressed: () {
                                if (!pr.formKey.currentState!.validate()) return;
                                if (pr.selectedDate == null && pr.selectedTimeValue == null) {
                                  showToasts(S.of(context).youShouldSelectDateAndTime, "warning");
                                } else {
                                  if (!_validateFileSizes(pr)) return;
                                  pr.isStepsFinished = !pr.isStepsFinished;
                                }
                              },
                            ),
                          );
                  },
                  onStepTapped: (step) => pr.currentStep = step,
                  onStepContinue: () =>
                  pr.currentStep < 2 ? pr.currentStep += 1 : null,
                  onStepCancel: () =>
                  pr.currentStep > 0 ? pr.currentStep -= 1 : null,
                  steps: [
                    appStepper.Step(
                      title: Text(''),
                      content: BuildingGrid(
                          claimContext: this.context,
                          presenter: mPresenter,
                          onSelected: (id) {
                            selectedBuildingId = id;
                            mPresenter.getUnitsApiCall(id);
                          }),
                      isActive: pr.currentStep == 0,
                      state: pr.currentStep == 0
                          ? appStepper.StepState.indexed
                          : pr.currentStep > 0
                          ? appStepper.StepState.complete
                          : appStepper.StepState.disabled,
                    ),
                    appStepper.Step(
                      title: Text(''),
                      content: UnitsGrid(
                          id: selectedUnitId,
                          presenter: mPresenter,
                          onSelected: (id) {
                            selectedUnitId = id;
                            mPresenter.getCategoryApiCall(id);
                          }),
                      isActive: pr.currentStep == 1,
                      state: pr.currentStep == 1
                          ? appStepper.StepState.indexed
                          : pr.currentStep > 1
                          ? appStepper.StepState.complete
                          : appStepper.StepState.disabled,
                    ),
                    appStepper.Step(
                      title: Text(''),
                      content: CategoriesGrid(
                          presenter: mPresenter,
                          id: selectedCategoryId,
                          onSelected: (index) {
                            selectedCategoryId = pr.categoriesList[index].id;
                            pr.subCategoryList =
                            pr.categoriesList[index].subCategory!.data!;
                          }),
                      isActive: pr.currentStep == 2,
                      state: pr.currentStep == 2
                          ? appStepper.StepState.indexed
                          : pr.currentStep > 2
                          ? appStepper.StepState.complete
                          : appStepper.StepState.disabled,
                    ),
                    appStepper.Step(
                      title: Text(''),
                      content: SubcategoryGrid(
                        onSelected: (id) {
                          selectedSubCategoryId = id;
                          mPresenter.getClaimTypeApiCall(id);
                        },
                      ),
                      isActive: pr.currentStep == 3,
                      state: pr.currentStep == 3
                          ? appStepper.StepState.indexed
                          : pr.currentStep > 3
                          ? appStepper.StepState.complete
                          : appStepper.StepState.disabled,
                    ),
                    appStepper.Step(
                      title: Text(''),
                      content: ClaimTypeGrid(
                          presenter: mPresenter,
                          id: selectedTypeId,
                          onSelected: (id) {
                            selectedTypeId = id;
                            mPresenter.getClaimAvailableTimeApiCall();
                          }),
                      isActive: pr.currentStep == 4,
                      state: pr.currentStep == 4
                          ? appStepper.StepState.indexed
                          : pr.currentStep > 4
                          ? appStepper.StepState.complete
                          : appStepper.StepState.disabled,
                    ),
                    appStepper.Step(
                      title: Text(''),
                      content: Form(
                        key: pr.formKey,
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            AppHeadline(title: S.of(context).selectAvailableTime),
                            Gaps.vGap10,
                            Gaps.vGap12,
                            BuildDatePicker(provider: pr),
                            Gaps.vGap8,
                            BuildTimeDropDown(),
                            Gaps.vGap8,
                            BuildDescriptionField(provider: pr),
                            Gaps.vGap8,
                            AttachmentPicker(
                              files: _selectedFiles(pr),
                              onChanged: (files) {
                                pr.file = File('');
                                pr.imageFiles = files.map((f) => XFile(f.path)).toList();
                              },
                            ),
                          ],
                        ),
                      ),
                      isActive: pr.currentStep == 5,
                      state: pr.currentStep == 5
                          ? appStepper.StepState.indexed
                          : pr.currentStep > 5
                          ? appStepper.StepState.complete
                          : appStepper.StepState.disabled,
                    ),
                  ]),
            ),
          ),
        ],
      ),
    );
  }

  // ─── Helpers ───────────────────────────────────────────────────────────────
  Widget _reviewRow(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label,
            style: MTextStyles.textMain14.copyWith(color: MColors.black)),
        Gaps.vGap8,
        Text(value,
            style: MTextStyles.textMain14.copyWith(
                color: MColors.black, fontWeight: FontWeight.w400)),
      ],
    );
  }

  Widget _buildImageItem(BuildContext context, String imagePath) {
    final isImg = isImage(imagePath);
    return GestureDetector(
      onTap: () {
        if (isImg) {
          Navigator.push(context, MaterialPageRoute(builder: (_) => FullScreenImage(image: imagePath)));
        }
      },
      child: ClipRRect(
        borderRadius: BorderRadius.circular(10),
        child: isImg
            ? Image.file(File(imagePath), width: 64, height: 64, fit: BoxFit.cover)
            : PdfTile(name: AttachmentRules.fileName(imagePath)),
      ),
    );
  }

  Column buildDivider() {
    return Column(
      children: [
        Gaps.vGap16,
        Divider(color: MColors.dividerColor),
        Gaps.vGap16,
      ],
    );
  }

  @override
  createPresenter() => ClaimsPresenter();

  @override
  bool get wantKeepAlive => false;
}