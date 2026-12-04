import 'package:Cliamizer/base/view/base_state.dart';
import 'package:Cliamizer/ui/units_screen/units_provider.dart';
import 'package:Cliamizer/ui/units_screen/widgets/complete_new_unit.dart';
import 'package:Cliamizer/ui/units_screen/widgets/existing_unit_list.dart';
import 'package:Cliamizer/ui/units_screen/widgets/search_qr_code_view.dart';
import 'package:Cliamizer/ui/units_screen/widgets/unit_link_request.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:provider/provider.dart';
import '../../CommonUtils/image_utils.dart';
import '../../generated/l10n.dart';
import '../../res/colors.dart';
import '../../app_widgets/ui_kit/ui_kit.dart';
import '../home_screen/HomeProvider.dart';
import 'units_presenter.dart';

class UnitsScreen extends StatefulWidget {
  static const String TAG = "/UnitsScreen";

  const UnitsScreen({Key? key}) : super(key: key);

  @override
  State<UnitsScreen> createState() => UnitsScreenState();
}

class UnitsScreenState extends BaseState<UnitsScreen, UnitPresenter>
    with AutomaticKeepAliveClientMixin, TickerProviderStateMixin {
  UnitProvider provider = UnitProvider();
  HomeProvider homeProvider = HomeProvider();

  @override
  void initState() {
    provider = context.read<UnitProvider>();
    homeProvider = context.read<HomeProvider>();
    // New session of the Units tab (e.g. after login): check again whether the
    // tenant has units, unless the dashboard already sent us to "Add Your Unit".
    if (provider.selectedIndex != UnitProvider.tabAddUnit) provider.autoRedirectChecked = false;
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      mPresenter.getGlobalSettings();
    });
  }
  void showErrorDialog({required String message}) {
    showDialog(
      context: context,
      barrierDismissible: true,
      builder: (ctx) => Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 56,
                height: 56,
                decoration: BoxDecoration(
                  color: const Color(0xffDA1414).withOpacity(0.10),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.error_outline_rounded,
                  color: Color(0xffDA1414),
                  size: 32,
                ),
              ),
              const SizedBox(height: 16),
              Text(
                S.current!.requestFailed,   // add this key to your l10n
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: MColors.primary_text_color,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                message,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 13,
                  color: MColors.light_text_color,
                ),
              ),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () => Navigator.of(ctx).pop(),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xffDA1414),
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    padding: const EdgeInsets.symmetric(vertical: 12),
                  ),
                  child: Text(
                    S.current!.ok,   // reuse existing key
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
  void _search(UnitProvider pr) {
    if (pr.selectedIndex == UnitProvider.tabMyUnits) {
      mPresenter.getExistingUnitsApiCall({'search': pr.searchController.text.toString()});
    } else if (pr.selectedIndex == UnitProvider.tabLinkRequests) {
      mPresenter.getUnitRequestsApiCall({'search': pr.unitLinkSearchController.text.toString()});
    }
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    final tabs = [
      AppTabItem(
        title: S.of(context).myUnits,
        iconBuilder: (c) => SvgPicture.asset(ImageUtils.getSVGPath('existing_unit'), color: c, height: 22),
      ),
      AppTabItem(
        title: S.of(context).linkRequests,
        iconBuilder: (c) => SvgPicture.asset(ImageUtils.getSVGPath('unit_link_request'), color: c, height: 22),
      ),
      AppTabItem(
        title: S.of(context).addYourUnit,
        iconBuilder: (c) => Icon(Icons.add_home_rounded, color: c, size: 24),
      ),
    ];
    return Scaffold(
      backgroundColor: AppUi.page(context),
      body: SafeArea(
        bottom: false,
        child: Consumer<UnitProvider>(
          builder: (context, pr, child) => Padding(
            padding: const EdgeInsets.fromLTRB(AppUi.pagePadding, AppUi.pagePadding, AppUi.pagePadding, 0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                SectionTitle(S.of(context).unitsProperty),
                const SizedBox(height: AppUi.gap),
                AppTabCards(items: tabs, selected: pr.selectedIndex, onSelected: (i) => pr.selectedIndex = i),
                const SizedBox(height: AppUi.gap),
                if (pr.selectedIndex != UnitProvider.tabAddUnit) ...[
                  AppSearchField(
                    controller: pr.selectedIndex == UnitProvider.tabMyUnits
                        ? pr.searchController
                        : pr.unitLinkSearchController,
                    onSearch: () => _search(pr),
                    onChanged: (value) => pr.searchValue = value,
                  ),
                  const SizedBox(height: AppUi.gap),
                ],
                Expanded(
                  child: pr.selectedIndex == UnitProvider.tabAddUnit
                      ? !pr.isQrCodeValid
                          ? SearchAboutUnitByQR(provider: provider, presenter: mPresenter)
                          : CompleteNewUnit(provider: provider, presenter: mPresenter)
                      : pr.selectedIndex == UnitProvider.tabMyUnits
                          ? ExistingUnitList(presenter: mPresenter, provider: pr)
                          : UnitLinkRequest(presenter: mPresenter, homeProvider: homeProvider, provider: pr),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  @override
  createPresenter() {
    return UnitPresenter();
  }

  @override
  bool get wantKeepAlive => true;
}
