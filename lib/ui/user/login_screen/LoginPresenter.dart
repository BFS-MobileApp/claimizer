import 'package:Cliamizer/CommonUtils/server_message.dart';
import 'dart:convert';

import 'package:Cliamizer/base/presenter/base_presenter.dart';
import 'package:Cliamizer/network/models/LoginResponse.dart';
import 'package:Cliamizer/network/models/general_response.dart';
import 'package:Cliamizer/network/models/social_media_login_response.dart';
import 'package:Cliamizer/network/models/units_response.dart';
import 'package:Cliamizer/ui/main_screens/MainScreen.dart';
import 'package:Cliamizer/ui/units_screen/units_screen.dart';
import 'package:Cliamizer/ui/user/login_screen/LoginScreen.dart';
import 'package:dio/dio.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/cupertino.dart';
import 'package:http/http.dart' as http;
import '../../../CommonUtils/preference/Prefs.dart';
import '../../../generated/l10n.dart';
import '../../../network/api/network_api.dart';
import '../../../network/network_util.dart';
import '../../../network/temp_user_session.dart';
import '../temp_user_screen/TempUserScreen.dart';

class LoginPresenter extends BasePresenter<LoginScreenState> {

  Future doLoginApiCall(Map<String, dynamic> bodyParams) async {
    List<String> myList = [];
    myList = await Prefs.getDeleteAccount();
    if(myList.contains(bodyParams['email'])){
      view.closeProgress();
      view.provider.setError('Account Doesn''t Exist');
    } else {
      TempUserSession.secret = null;
      view.showProgress(isDismiss: false);
      final identifier = (bodyParams['email'] ?? '').toString().trim();
      var handled = false;
      await requestFutureData<LoginResponse>(Method.post, endPoint: Api.loginApiCall, params: bodyParams, handleAuthErrors: false,
          onSuccess: (data) {
            handled = true;
            view.closeProgress();
            // Temporary user (scenario 3): never go to Home directly; open the
            // account completion screen first.
            final secret = TempUserSession.take();
            if (secret != null) {
              _openTempUserScreen(secret);
              return;
            }
            if (data.data?.role?.contains("employee") == true) {
              view.provider.setError('You Don''t Have Permission to LogIn');
              return;
            }
            // Scenario 4: temp username/password after the account was
            // activated -> normal login data comes back, but the tenant must
            // use the email (+ new password) from now on.
            // The backend now sends the message to show; the local text is
            // only a fallback when it sends none.
            if (_isTempUsername(identifier)) {
              final serverMessage = ServerMessage.localize((data.message ?? '').toString().trim());
              view.provider.setError(serverMessage.isNotEmpty ? serverMessage : S.current.loginWithEmailNotTemp);
              return;
            }
            view.showProgress(isDismiss: false);
            saveUser(data);
            sendFcmToken();
            getExistingUnitsApiCall({});
          }, onError: (code, msg) {
            handled = true;
            view.closeProgress();
            final secret = TempUserSession.take();
            if (secret != null) {
              _openTempUserScreen(secret);
              return;
            }
            view.provider.setError(_loginErrorMessage(code, msg));
          },);
      // Response without "data" object (e.g. {"data": [], "secret": {...}}):
      // neither callback runs, so handle it here.
      if (!handled) {
        view.closeProgress();
        final secret = TempUserSession.take();
        if (secret != null) {
          _openTempUserScreen(secret);
        } else {
          view.provider.setError(S.current.anErrorOccurredTryAgainLater);
        }
      }
    }
  }

  /// Temp accounts log in with a username (e.g. "w9972"), real accounts
  /// with an email.
  bool _isTempUsername(String identifier) => identifier.isNotEmpty && !identifier.contains('@');

  void _openTempUserScreen(Map<String, dynamic> secret) {
    Navigator.push(view.context, CupertinoPageRoute(builder: (_) => TempUserScreen(secret: secret)));
  }

  /// Temp-user / login failures (client scenarios 1, 2 and 4):
  ///  1. username does not exist      -> "user does not exist"
  ///  2. wrong password               -> "password is incorrect"
  ///  4. temp user already activated  -> "already activated, log in with email"
  /// The server's own message is shown when it sends one; the localized
  /// texts are the fallback when it returns only a status code.
  String _loginErrorMessage(int code, dynamic msg) {
    final serverMessage = ServerMessage.localize((msg ?? '').toString().trim());
    if (serverMessage.isNotEmpty && serverMessage != 'Some Thing Wrong Happened') return serverMessage;
    switch (code) {
      case 404:
        return S.current.userNotFound;
      case 401:
      case 422:
        return S.current.wrongPassword;
      case 403:
      case 409:
        return S.current.accountAlreadyActivated;
      default:
        return S.current.anErrorOccurredTryAgainLater;
    }
  }

  Future getExistingUnitsApiCall(Map<String, dynamic> params) async {
    Map<String, dynamic> header = Map();
    await Prefs.getUserToken.then((token) {
      header['Authorization'] = "Bearer $token";
    });
    await requestFutureData<UnitsResponse>(Method.get, queryParams:params,options: Options(headers: header), endPoint: Api.unitsApiCall,
        onSuccess: (data) {
          view.closeProgress();
          if (data != null) {
            view.provider.unitsList = data.data;
            view.showToasts(S.of(view.context)!.loggedInSuccessfully,'success');
            if(data.data.isEmpty){
              Navigator.pushAndRemoveUntil(
                  view.context, CupertinoPageRoute(builder: (context) => MainScreen(index: 2,)), (route) => false);
          } else {
              Navigator.pushAndRemoveUntil(
                  view.context, CupertinoPageRoute(builder: (context) => MainScreen(index: 0,)), (route) => false);
            }
         }
        }, onError: (code, msg) {
          view.closeProgress();
        });
  }

  Future doLoginApiCallWithSocial(Map<String, dynamic> bodyParams , String socialMedial) async {
    view.showProgress(isDismiss: false);
    var url = Uri.https('claimizer.com', '/api/v2/token');
    print(bodyParams['email']);
    print(bodyParams['name']);
    var response = await http.post(url, body: {'email': bodyParams['email'], 'name':bodyParams['name']});
    if(response.statusCode == 200){
      SocialMedialLogin login = SocialMedialLogin.fromJson(jsonDecode(response.body));
      Map<String, dynamic> exitingParams = Map();
      saveSocialMediaUser(login , socialMedial);
      sendFcmToken();
      getExistingUnitsApiCall(exitingParams);
    } else {
      view.closeProgress();
      view.closeProgress();

      try {
        final decoded = jsonDecode(response.body);

        if (decoded is Map && decoded.containsKey('message')) {
          final serverMessage = decoded['message'] ?? 'Error';
          print('SERVER MESSAGE => $serverMessage');
          view.provider.setError(serverMessage);
        } else {
          view.provider.setError('Unexpected error occurred');
        }
      } catch (e) {
        print('PARSE ERROR => $e');
        view.provider.setError('Server error. Please try again later.');
      }
    }
  }

  Future sendFcmToken() async {
    String? token = await FirebaseMessaging.instance.getToken();
    print('@@@@@!!!!!!###%%$token');
    Map<String, dynamic> header = Map();
    await Prefs.getUserToken.then((token) {
      header['Authorization'] = "Bearer $token";
    });
    await requestFutureData<GeneralResponse>(Method.post,params: {'token':token},
        options: Options(headers: header), endPoint: Api.fcmToken, onSuccess: (data) {
         print(data.message);
        }, onError: (code, msg) {
          view.closeProgress();
        });
  }

  void saveSocialMediaUser(SocialMedialLogin response , String social){
    Prefs.setCurrentUser(jsonEncode(response.toJson()));
    Prefs.setUserToken(response.token);
    Prefs.setUserName(response.user.name!);
    Prefs.setUserImage(response.user.imageUrl ?? "");
    Prefs.setIfSocialLogin(social);
    Prefs.setIsLogin(true).then((value) => print("login status $value"));
  }

  void saveUser(LoginResponse response) async {
    Prefs.setCurrentUser(jsonEncode(response.toJson()));
    Prefs.setUserToken(response.data!.token!);
    Prefs.setUserName(response.data!.name!);
    Prefs.setIsLogin(true).then((value) => print("login status $value"));
  }
}
