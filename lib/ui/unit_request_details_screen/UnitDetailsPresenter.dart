import 'dart:io';

import 'package:Cliamizer/base/presenter/base_presenter.dart';
import 'package:Cliamizer/network/models/ClaimDetailsResponse.dart';
import 'package:Cliamizer/network/models/UnitRequestDetailsResponse.dart';
import 'package:Cliamizer/network/models/general_response.dart';
import 'package:dio/dio.dart';
import 'package:event_bus/event_bus.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:sizer/sizer.dart';
import '../../CommonUtils/image_utils.dart';
import '../../CommonUtils/log_utils.dart';
import '../../CommonUtils/model_eventbus/EventBusUtils.dart';
import '../../CommonUtils/model_eventbus/ReloadHomeEevet.dart';
import '../../CommonUtils/preference/Prefs.dart';
import '../../app_widgets/LoginRequiredDialog.dart';
import '../../generated/l10n.dart';
import '../../network/api/network_api.dart';
import '../../network/exception/error_status.dart';
import '../../network/network_util.dart';
import '../../res/colors.dart';
import '../../res/gaps.dart';
import '../../res/styles.dart';
import '../../app_widgets/ui_kit/ui_kit.dart';
import 'UnitDetailsScreen.dart';


class UnitDetailsPresenter extends BasePresenter<UnitRequestDetailsScreenState> {
  getUnitRequestDetailsDataApiCall(int id) async {
    Map<String, dynamic> header = Map();
    await Prefs.getUserToken.then((token)  {
      view.showProgress(isDismiss: false);
      header['Authorization'] = "Bearer $token";
      requestFutureData<UnitRequestDetailsResponse>(
        Method.get,
        endPoint: Api.getUnitRequestDetailsApiCall(id),
        options: Options(headers: header),
        onSuccess: (data)  {
          Log.d("${data.data!.id}");
          if (data != null) {
            view.provider.setData(data.data!);
            view.provider.isDateLoaded = true;
            view.closeProgress();
          }else{
            view.closeProgress();
          }
        },
        onError: (code, msg) {
          Log.d(msg);
          if(code == ErrorStatus.UNKNOWN_ERROR)
            view.provider.internetStatus = false;
          view.closeProgress();
          if(code == ErrorStatus.UNAUTHORIZED)
            showDialog( context: view.context,builder: (_)=>
                LoginRequiredDialog( message: S.of(view.context)!.sessionTimeoutPleaseLogin),barrierDismissible: false);
        },
      );
    });
  }

  Future<Map<String, dynamic>> _authHeader() async =>
      <String, dynamic>{'Authorization': "Bearer ${await Prefs.getUserToken}"};

  void _handleError(int code, dynamic msg) {
    Log.d(msg);
    if (code == ErrorStatus.UNKNOWN_ERROR) view.provider.internetStatus = false;
    if (code == ErrorStatus.UNAUTHORIZED) {
      showDialog(
          context: view.context,
          builder: (_) => LoginRequiredDialog(message: S.of(view.context).sessionTimeoutPleaseLogin),
          barrierDismissible: false);
    } else {
      view.showToasts(
          msg?.toString().isNotEmpty == true ? msg.toString() : S.of(view.context).anErrorOccurredTryAgainLater,
          'error');
    }
  }

  /// Posts an update on the link request; closes the sheet on success.
  Future<void> doPostCommentApiCall(dynamic bodyParams, int unitID) async {
    await requestFutureData<GeneralResponse>(Method.post,
        endPoint: Api.doAddCommentToUnitRequestApiCall,
        params: bodyParams,
        options: Options(headers: await _authHeader()), onSuccess: (data) {
      Navigator.pop(view.context);
      view.showToasts(S.of(view.context).commentAdded, 'success');
      getUnitRequestDetailsDataApiCall(unitID);
    }, onError: _handleError);
  }

  /// Unlinks the unit; closes the sheet on success.
  Future<void> unlinkUnitRequestApiCall(Map<String, dynamic> params) async {
    await requestFutureData<GeneralResponse>(
      Method.post,
      endPoint: Api.unlinkUnitRequestDetailsApiCall,
      options: Options(headers: await _authHeader()),
      params: params,
      onSuccess: (data) {
        Navigator.pop(view.context);
        view.showToasts(S.of(view.context).unitRequestUnlinked, "success");
        view.provider.unlinkDate = DateTime.now();
        view.provider.unlinkReason.clear();
        passReloadByEventPath(isRefresh: true);
        getUnitRequestDetailsDataApiCall(view.widget.unitRequestDataBean!.id!);
      },
      onError: _handleError,
    );
  }

  /// Renews the link request; closes the sheet and shows a confirmation.
  Future<void> renewUnitLinkRequestApiCall(FormData bodyParams, int unitID) async {
    await requestFutureData<GeneralResponse>(Method.post,
        endPoint: Api.renewUnitLinkRequestApiCall,
        params: bodyParams,
        options: Options(headers: await _authHeader()), onSuccess: (data) {
      if (data.status == "fail") {
        view.showToasts(data.message ?? S.of(view.context).anErrorOccurredTryAgainLater, 'error');
        return;
      }
      Navigator.pop(view.context);
      view.provider.contractNo.clear();
      view.provider.renewNotes.clear();
      view.provider.endDate = DateTime.now();
      view.provider.contractImg = File('');
      view.provider.identityImg = File('');
      showDialog(
        context: view.context,
        builder: (context) => AlertDialog(
          insetPadding: EdgeInsets.all(20),
          contentPadding: EdgeInsets.all(16),
          backgroundColor: AppUi.surface(context),
          elevation: 0,
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              SvgPicture.asset(ImageUtils.getSVGPath("done")),
              Gaps.vGap16,
              Text(S.current.thankYouForSubmittingYourRequest,
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: AppUi.valueText(context))),
              Gaps.vGap8,
              Text(
                S.current.OneOfOurCustomerServices,
                style: TextStyle(fontSize: 13, color: AppUi.labelText(context)),
                textAlign: TextAlign.center,
              ),
              Gaps.vGap30,
              AppButton(
                label: S.current.backToHome,
                showLoader: false,
                onPressed: () {
                  Navigator.pop(context);
                  getUnitRequestDetailsDataApiCall(unitID);
                  passReloadByEventPath(isRefresh: true);
                },
              ),
            ],
          ),
        ),
      );
    }, onError: (code, msg) {
      if (code == 422) {
        view.showToasts(msg?.toString().isNotEmpty == true ? msg.toString() : S.current.anErrorOccurredTryAgainLater, 'warning');
      } else {
        _handleError(code, msg);
      }
    });
  }

  void passReloadByEventPath({bool? isRefresh,}) {
    EventBus eventBus = EventBusUtils.getInstance();
    eventBus.fire(ReloadEvent(isRefresh: true));
    print("IS REFRESHHHHHHHHHHHHHHH $isRefresh");
  }
}
