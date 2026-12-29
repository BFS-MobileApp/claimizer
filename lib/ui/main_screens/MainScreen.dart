import 'package:Cliamizer/base/view/base_state.dart';
import 'package:Cliamizer/ui/more_screen/MoreScreen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';
import 'package:sizer/sizer.dart';

import '../../CommonUtils/LocalNotification.dart';
import '../../CommonUtils/image_utils.dart';
import '../../generated/l10n.dart';
import '../../res/colors.dart';
import '../claims_screen/claims_screen.dart';
import '../home_screen/HomeScreen.dart';
import '../main_screens/MainPresenter.dart';
import '../units_screen/units_screen.dart';
import 'MainProvider.dart';

final GlobalKey<MainScreenState> homeScreenKey = GlobalKey<MainScreenState>();

class MainScreen extends StatefulWidget {
  final bool langChanged;

  int index = 0;

  MainScreen({this.langChanged = false ,required this.index});

  static const String TAG = "/MainScreen";

  @override
  MainScreenState createState() => MainScreenState();
}

class MainScreenState extends BaseState<MainScreen, MainPresenter>
    with AutomaticKeepAliveClientMixin, TickerProviderStateMixin {
  DateTime currentBackPressTime = DateTime.now();
  MainProvider pr = MainProvider();

  @override
  void initState() {
    pr = context.read<MainProvider>();
    pr.attachTabController(TabController(vsync: this, length: 4, initialIndex: widget.index));
    pr.tabController.addListener(_handleTabSelection);
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => LocalNotification.onMainScreenReady());
  }

  void _handleTabSelection() {
    setState(() {

    });
  }

  void changeTab(int index) {
    setState(() {
      pr.tabController.index = index;
    });
  }


  @override
  Widget build(BuildContext context) {
    // final PageController controller = PageController();
    super.build(context);
    return Consumer<MainProvider>(
      builder: (context, mainProvider, _) {
        return WillPopScope(
          onWillPop:()=> mPresenter.onWillPop(),
          child: DefaultTabController(
            length: 4,
            child: Scaffold(
              body: TabBarView(
                physics: NeverScrollableScrollPhysics(),
                controller: pr.tabController,
                children: [
                  HomeScreen(),
                  ClaimsScreen(),
                  UnitsScreen(),
                  MoreScreen(),
                ],
              ),
              // Android 15 (targetSdk 35) draws apps edge-to-edge, so the
              // system navigation bar overlaps the app unless we add its
              // inset (seen on Galaxy S25 Ultra). viewPadding.bottom is 0 on
              // devices without an overlapping bar.
              bottomNavigationBar: Container(
                height: 64 + MediaQuery.of(context).viewPadding.bottom,
                padding: EdgeInsets.only(
                  top: 4,
                  left: 1.w,
                  right: 1.w,
                  bottom: MediaQuery.of(context).viewPadding.bottom + 4,
                ),
                color: Theme.of(context).bottomNavigationBarTheme.backgroundColor,
                child: TabBar(
                  controller: pr.tabController,
                  labelStyle:  Theme.of(context).bottomNavigationBarTheme.unselectedLabelStyle,
                  isScrollable: false,
                  unselectedLabelColor: Theme.of(context).bottomNavigationBarTheme.selectedItemColor,
                  labelColor: Colors.red,
                  automaticIndicatorColorAdjustment: true,
                  indicatorWeight: 3,
                  indicatorSize: TabBarIndicatorSize.label,
                  tabs: [
                    Tab(
                      icon: SvgPicture.asset(
                        ImageUtils.getSVGPath('home'),
                        color: pr.tabController.index == 0
                            ? Colors.red
                            : Colors.red,


                        width: 14.5,
                      ),
                      text: S.of(context)!.home,
                    ),
                    Tab(
                      icon: SvgPicture.asset(
                        ImageUtils.getSVGPath('claims'),
                        color: pr.tabController.index == 0
                            ? Colors.red
                            : Colors.red,


                        width: 12.5,
                      ),
                      text: S.of(context)!.claims,
                    ),
                    Tab(
                      icon: SvgPicture.asset(
                        ImageUtils.getSVGPath('units'),
                        color: pr.tabController.index == 0
                            ? Colors.red
                            : Colors.red,

                        width: 18,
                      ),
                      text: S.of(context)!.units,
                    ),
                    Tab(
                      icon: Icon(
                        Icons.more_horiz_rounded,
                        color: pr.tabController.index == 0
                            ? Colors.red
                            : Colors.red,

                        size: 18,
                      ),
                      text: S.of(context)!.more,
                    ),
                  ],
                  // labelPadding: EdgeInsets.symmetric(horizontal: 1.0),
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  @override
  MainPresenter createPresenter() {
    return MainPresenter();
  }

  @override
  bool get wantKeepAlive => false;
}
