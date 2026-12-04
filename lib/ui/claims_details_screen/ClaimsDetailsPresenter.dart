import 'package:Cliamizer/base/presenter/base_presenter.dart';
import 'package:Cliamizer/network/models/ClaimDetailsResponse.dart';
import 'package:Cliamizer/network/models/general_response.dart';
import 'package:dio/dio.dart';
import 'package:event_bus/event_bus.dart';
import 'package:flutter/material.dart';
import '../../CommonUtils/log_utils.dart';
import '../../CommonUtils/model_eventbus/EventBusUtils.dart';
import '../../CommonUtils/model_eventbus/ReloadClaimsEevet.dart';
import '../../CommonUtils/model_eventbus/ReloadHomeEevet.dart';
import '../../CommonUtils/preference/Prefs.dart';
import '../../app_widgets/LoginRequiredDialog.dart';
import '../../generated/l10n.dart';
import '../../network/api/network_api.dart';
import '../../network/exception/error_status.dart';
import '../../network/network_util.dart';
import 'ClaimsDetailsScreen.dart';


class ClaimsDetailsPresenter extends BasePresenter<ClaimsDetailsScreenState> {
  getClaimDetailsDataApiCall(String id) async {
    print('yes here');
    Map<String, dynamic> header = Map();
    await Prefs.getUserToken.then((token)  {
      view.showProgress(isDismiss: false);
      header['Authorization'] = "Bearer $token";
      requestFutureData<ClaimDetailsResponse>(
        Method.get,
        endPoint: Api.getClaimDetailsApiCall(id),
        options: Options(headers: header),
        onSuccess: (data) {
          view.closeProgress();
          Log.d("${data.data!.id}");
          if (data != null) {
            view.provider.guidanceMessage = data.guidanceMessage;
            view.provider.setData(data.data);
            view.provider.isDateLoaded = true;
          }
        },
        onError: (code, msg) {
          view.closeProgress();
          if (code == ErrorStatus.NOT_FOUND || code == ErrorStatus.PARSE_ERROR) {
            view.showToasts(S.of(view.context)!.noClaimFound, "error");
            Navigator.pop(view.context);
          }
          if (code == ErrorStatus.UNKNOWN_ERROR) view.provider.internetStatus = false;
          if (code == ErrorStatus.UNAUTHORIZED)
            showDialog(
                context: view.context,
                builder: (_) => LoginRequiredDialog(message: S.of(view.context)!.sessionTimeoutPleaseLogin),
                barrierDismissible: false);
          Log.d(msg);
        },
      );
    });
  }

  /// Posts a claim update. Completes after the response is handled; on
  /// success the update sheet is closed and the details are reloaded.
  Future<void> doPostCommentApiCall(dynamic bodyParams, String claimId, BuildContext ctx) async {
    final header = <String, dynamic>{'Authorization': "Bearer ${await Prefs.getUserToken}"};
    await requestFutureData<GeneralResponse>(Method.post,
        endPoint: Api.doAddCommentToClaimApiCall,
        params: bodyParams,
        options: Options(headers: header), onSuccess: (data) {
      Navigator.pop(view.context);
      view.showToasts(S.of(view.context).commentAdded, 'success');
      getClaimDetailsDataApiCall(claimId);
    }, onError: (code, msg) {
      Log.d(msg);
      if (code == ErrorStatus.UNAUTHORIZED) {
        showDialog(
            context: view.context,
            builder: (_) => LoginRequiredDialog(message: S.of(view.context).sessionTimeoutPleaseLogin),
            barrierDismissible: false);
      } else {
        view.showToasts(msg?.toString().isNotEmpty == true ? msg.toString() : S.of(view.context).anErrorOccurredTryAgainLater, 'error');
      }
    });
  }

  Future<void> addRateApiCall({
    required int rate,
    required String feedback,
    required String claimId,
    required BuildContext ctx,
    required String referenceId,
  }) async {
    final header = <String, dynamic>{'Authorization': "Bearer ${await Prefs.getUserToken}"};
    final bodyParams = <String, dynamic>{
      "rate": rate.toString(),
      "feedback": feedback,
      "claim_id": claimId,
    };
    await requestFutureData<GeneralResponse>(
      Method.post,
      endPoint: Api.doAddRatingApiCall(claimId),
      params: bodyParams,
      options: Options(headers: header),
      onSuccess: (data) {
        Navigator.pop(view.context);
        view.showToasts(S.of(view.context).rateAdded, 'success');
        getClaimDetailsDataApiCall(referenceId);
      },
      onError: (code, msg) {
        Log.d("Rating Error: $msg");
        if (code == ErrorStatus.UNAUTHORIZED) {
          showDialog(
            context: view.context,
            builder: (_) => LoginRequiredDialog(message: S.of(view.context).sessionTimeoutPleaseLogin),
            barrierDismissible: false,
          );
        } else {
          view.showToasts(S.of(view.context).anErrorOccurredTryAgainLater, 'error');
        }
      },
    );
  }

  /// Cancels (status new) or closes (status completed) the claim, then
  /// leaves the details screen.
  Future<void> closeClaimApiCall(String code) async {
    final header = <String, dynamic>{'Authorization': "Bearer ${await Prefs.getUserToken}"};
    await requestFutureData<GeneralResponse>(
      Method.post,
      endPoint: Api.closeClaimDetailsApiCall(code),
      options: Options(headers: header),
      onSuccess: (data) {
        Navigator.pop(view.context);
        passReloadByEventPath();
        view.showToasts(S.of(view.context).claimClosed, "success");
      },
      onError: (code, msg) {
        Log.d(msg);
        if (code == ErrorStatus.UNKNOWN_ERROR) view.provider.internetStatus = false;
        if (code == ErrorStatus.UNAUTHORIZED) {
          showDialog(
              context: view.context,
              builder: (_) => LoginRequiredDialog(message: S.of(view.context).sessionTimeoutPleaseLogin),
              barrierDismissible: false);
        } else {
          view.showToasts(S.of(view.context).anErrorOccurredTryAgainLater, 'error');
        }
      },
    );
  }

  void passReloadByEventPath({bool? isRefresh,}) {
    EventBus eventBus = EventBusUtils.getInstance();
    eventBus.fire(ReloadEvent(isRefresh: true));
    eventBus.fire(ReloadClaimsEvent(isRefresh:true));
  }
}
