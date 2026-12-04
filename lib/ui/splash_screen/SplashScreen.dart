import 'dart:async';

import 'package:Cliamizer/base/view/base_state.dart';
import 'package:Cliamizer/ui/user/login_screen/LoginScreen.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:http/http.dart' as http;
import 'package:new_version_plus/new_version_plus.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:sizer/sizer.dart';

import '../../CommonUtils/SizeConfig2.dart';
import '../../CommonUtils/client_logo_cache.dart';
import '../../CommonUtils/image_utils.dart';
import '../../CommonUtils/preference/Prefs.dart';
import '../../app_widgets/force_update_page.dart';
import '../../generated/l10n.dart';
import '../../res/app_ui.dart';
import '../main_screens/MainScreen.dart';
import 'SplashPresenter.dart';
import 'SplashProvider.dart';

/// Unified splash (same layout for all three apps):
///  1. App logo + name appear in the middle.
///  2. If a client logo is cached, the app logo moves up and
///     "In Partnership With" + client logo appear under it.
///  3. "From Be Falcon Solutions / www.befalcon.com / Version" appears at the
///     bottom.
class SplashScreen extends StatefulWidget {
  @override
  SplashScreenState createState() => SplashScreenState();
}

class SplashScreenState extends BaseState<SplashScreen, SplashPresenter>
    with AutomaticKeepAliveClientMixin, TickerProviderStateMixin {
  SplashProvider mProvider = SplashProvider();

  late final AnimationController _controller =
      AnimationController(vsync: this, duration: const Duration(milliseconds: 2600));
  Timer? _navigationTimer;
  String appVersion = "";
  String _clientLogo = "";

  /// SVG markup when the client logo is an SVG file (null for PNG/JPG).
  String? _clientSvg;
  bool _ready = false;

  @override
  void initState() {
    super.initState();
    checkVersion(context);
    mPresenter.setAppLanguage();
    _start();
  }

  Future<void> _start() async {
    try {
      final saved = await ClientLogoCache.url;
      if (kDebugMode) debugPrint('Splash client logo URL: "$saved"');
      // Show the partnership section only if the logo really loads.
      _clientLogo = saved.isEmpty ? "" : (await _loadLogo(saved) ? saved : "");
    } catch (_) {
      _clientLogo = "";
    }
    try {
      appVersion = (await PackageInfo.fromPlatform()).version;
    } catch (_) {}
    if (!mounted) return;
    setState(() => _ready = true);
    _controller.forward();
    _navigationTimer = Timer(
      Duration(milliseconds: _hasClientLogo ? 3600 : 3000),
      isUserLoggedIn,
    );
  }

  bool get _hasClientLogo => _clientLogo.isNotEmpty;

  /// Loads the logo (from cache when possible) within a short timeout.
  /// Returns false when it cannot be shown (bad URL, unreachable host, 404,
  /// unsupported format), so the splash falls back to the app logo only.
  Future<bool> _loadLogo(String url) async {
    try {
      if (url.toLowerCase().split('?').first.endsWith('.svg')) {
        final res = await http.get(Uri.parse(url)).timeout(const Duration(seconds: 3));
        if (res.statusCode == 200 && res.body.contains('<svg')) {
          _clientSvg = res.body;
          return true;
        }
        return false;
      }
      var failed = false;
      await precacheImage(
        CachedNetworkImageProvider(url),
        context,
        onError: (_, __) => failed = true,
      ).timeout(const Duration(seconds: 3));
      return !failed;
    } catch (e) {
      if (kDebugMode) debugPrint('Splash client logo failed to load: $e');
      return false;
    }
  }

  Animation<double> _interval(double begin, double end) =>
      CurvedAnimation(parent: _controller, curve: Interval(begin, end, curve: Curves.easeOut));

  @override
  void dispose() {
    _navigationTimer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    SizeConfig().init(context);
    final logoFade = _interval(0.0, 0.25);
    final moveUp = _interval(0.30, 0.55);
    final clientFade = _interval(0.45, 0.70);
    final falconFade = _hasClientLogo ? _interval(0.70, 0.95) : _interval(0.40, 0.70);

    return Scaffold(
      backgroundColor: AppUi.page(context),
      body: !_ready
          ? const SizedBox.shrink()
          : AnimatedBuilder(
              animation: _controller,
              builder: (context, _) => SafeArea(
                child: Stack(
                  children: [
                    // 1 + 2a: app logo + name, slides up when a client logo exists.
                    Align(
                      alignment: Alignment(0, _hasClientLogo ? -0.45 * moveUp.value : -0.05),
                      child: Opacity(opacity: logoFade.value, child: _appLogo(context)),
                    ),
                    // 2b: partnership + client logo.
                    if (_hasClientLogo)
                      Align(
                        alignment: const Alignment(0, 0.2),
                        child: Opacity(opacity: clientFade.value, child: _clientSection(context)),
                      ),
                    // 3: developer company info.
                    Positioned(
                      left: 0,
                      right: 0,
                      bottom: 24,
                      child: Opacity(opacity: falconFade.value, child: _falconInfo(context)),
                    ),
                  ],
                ),
              ),
            ),
    );
  }

  Widget _appLogo(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Image.asset(ImageUtils.getImagePath("logo"), width: 26.w, height: 26.w),
        const SizedBox(height: 12),
        Text(
          S.of(context).appTitle,
          style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: AppUi.brandRed),
        ),
      ],
    );
  }

  Widget _clientSection(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(S.of(context).inPartnershipWith, style: TextStyle(fontSize: 13, color: AppUi.subText(context))),
        const SizedBox(height: 12),
        if (_clientSvg != null)
          SvgPicture.string(_clientSvg!, width: 30.w, height: 30.w, fit: BoxFit.contain)
        else
          CachedNetworkImage(
            imageUrl: _clientLogo,
            width: 30.w,
            height: 30.w,
            fit: BoxFit.contain,
            errorWidget: (_, __, ___) => const SizedBox.shrink(),
            placeholder: (_, __) => SizedBox(width: 30.w, height: 30.w),
          ),
      ],
    );
  }

  Widget _falconInfo(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(S.of(context).fromLabel, style: TextStyle(fontSize: 12, color: AppUi.subText(context))),
        const SizedBox(height: 2),
        Text(S.of(context).beFalconSolutions,
            style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: AppUi.valueText(context))),
        const SizedBox(height: 2),
        const Text('www.befalcon.com',
            style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: AppUi.blue)),
        if (appVersion.isNotEmpty) ...[
          const SizedBox(height: 2),
          Text('${S.of(context).versionLabel}: $appVersion',
              style: TextStyle(fontSize: 12, color: AppUi.subText(context))),
        ],
      ],
    );
  }

  Future<void> checkVersion(BuildContext context) async {
    try {
      final newVersion = NewVersionPlus(
        androidId: 'com.app.claimizer',
        iOSId: '6475397389',
      );
      final status = await newVersion.getVersionStatus();
      if (status != null && status.canUpdate && mounted) {
        _navigationTimer?.cancel();
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => ForceUpdatePage(updateUrl: status.appStoreLink)),
        );
      }
    } catch (_) {}
  }

  @override
  SplashPresenter createPresenter() => SplashPresenter();

  Future isUserLoggedIn() async {
    if (!mounted) return;
    await Prefs.isLogin ? _openHomeScreen(context) : _openLoginScreen(context);
  }

  _openLoginScreen(context) {
    Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => LoginScreen()));
  }

  @override
  bool get wantKeepAlive => true;

  _openHomeScreen(BuildContext context) {
    Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => MainScreen(index: 0)));
  }
}
