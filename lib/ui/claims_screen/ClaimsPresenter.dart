import 'package:Cliamizer/CommonUtils/server_message.dart';
import 'dart:io';
import 'dart:typed_data';
import 'package:Cliamizer/CommonUtils/image_utils.dart';
import 'package:Cliamizer/base/presenter/base_presenter.dart';
import 'package:Cliamizer/generated/l10n.dart';
import 'package:Cliamizer/network/models/UnitRequestResponse.dart';
import 'package:Cliamizer/network/models/buildings_response.dart';
import 'package:Cliamizer/network/models/categories_response.dart';
import 'package:Cliamizer/network/models/claim_available_time_response.dart';
import 'package:Cliamizer/network/models/claim_request_response.dart';
import 'package:Cliamizer/network/models/claims_response.dart';
import 'package:Cliamizer/network/models/general_response.dart';
import 'package:Cliamizer/res/colors.dart';
import 'package:Cliamizer/res/gaps.dart';
import 'package:Cliamizer/res/styles.dart';
import 'package:Cliamizer/ui/claims_screen/widgets/success_dialog.dart';
import 'package:Cliamizer/ui/home_screen/HomeProvider.dart';
import 'package:Cliamizer/ui/home_screen/HomeScreen.dart';
import 'package:Cliamizer/ui/main_screens/MainScreen.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:intl/intl.dart';
import 'package:lottie/lottie.dart';
import 'package:provider/provider.dart';
import 'package:sizer/sizer.dart';
import '../../CommonUtils/model_eventbus/EventBusUtils.dart';
import '../../CommonUtils/model_eventbus/ReloadHomeEevet.dart';
import '../../CommonUtils/preference/Prefs.dart';
import '../../app_widgets/NoDataFound.dart';
import '../../network/api/network_api.dart';
import '../../network/models/GlobalSettingsResponse.dart';
import '../../network/models/claim_type_response.dart';
import '../../network/models/units_response.dart';
import '../../network/network_util.dart';
import 'claims_screen.dart';

class ClaimsPresenter extends BasePresenter<ClaimsScreenState> {

  Future getGlobalSettings() async {
    Map<String, dynamic> header = Map();
    await Prefs.getUserToken.then((token) {
      header['Authorization'] = "Bearer $token";
    });
    await requestFutureData<GlobalSettingsResponse>(
      Method.get,
      endPoint: Api.globalSettingsApiCall,
      options: Options(headers: header),
      onSuccess: (data) {
        if (data != null) {
          view.provider.maxFileSize = data.maxFileSize;
        }
      },
      onError: (code, msg) {
        // Silently fail or handle error if needed
      },
    );
  }

  getClaims(){
    Map<String, dynamic> params = Map();
    print('ahmeeeeeeeeeeed'+view.provider.homeFilter);
    params['search'] = view.provider.searchController.text.toString();
    if(view.provider.homeFilter!=null&&view.provider.homeFilter!='all'){
      params['status'] = view.provider.homeFilter;
    }
    print('ahmeeeeeeeeeeed'+view.provider.homeFilter);
    getAllClaimsApiCall(params);
  }


  Future getAllClaimsApiCall(Map<String, dynamic> params) async {
    print('~~~~~~~~~ called');
    Map<String, dynamic> header = Map();
    await Prefs.getUserToken.then((token) {
      header['Authorization'] = "Bearer $token";
    });
    // Skeleton in the list instead of a full-screen loader.
    view.provider.claimsLoading = true;
    await requestFutureData<ClaimsResponse>(Method.get,
        queryParams: params, options: Options(headers: header), endPoint: Api.claimsApiCall, onSuccess: (data) {
      view.provider.claimsList = data.data;
    }, onError: (code, msg) {});
    if (view.mounted) view.provider.claimsLoading = false;
    getBuildingsApiCall();
  }


  formatDate(String date) {
    if (date != null || date.isNotEmpty) return DateFormat('yyyy-MM-dd').format(DateTime.parse(date));
    return null;
  }

  Future completeLinkRequestApiCall(FormData bodyParams , BuildContext context) async {
    print('dodddddddddddo');
    Map<String, dynamic> header = Map();
    await Prefs.getUserToken.then((token) {
      print('token = '+token);
      header['Authorization'] = "Bearer $token";
    });
    view.showProgress(isDismiss: false);
    await requestFutureData<GeneralResponse>(Method.post,
        endPoint: Api.renewUnitLinkRequestApiCall,
        params: bodyParams,
        options: Options(headers: header), onSuccess: (data) {
          view.closeProgress();
          if (data != null) {
            if (data.status == "success") {
              view.closeProgress();
              showDialog(
                context: view.context,
                builder: (context) => AlertDialog(
                  insetPadding: EdgeInsets.all(20),
                  contentPadding: EdgeInsets.all(16),
                  backgroundColor: MColors.whiteE,
                  elevation: 0,
                  content: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      SvgPicture.asset(ImageUtils.getSVGPath("done")),
                      Gaps.vGap16,
                      Text(S.current!.unitRenewSuccessfully,
                          style: MTextStyles.textMain18.copyWith(
                            color: MColors.black,
                          )),
                      Gaps.vGap8,
                      /*Text(
                        S.current!.OneOfOurCustomerServices,
                        style: MTextStyles.textSubtitle,
                        textAlign: TextAlign.center,
                      ),*/
                      Gaps.vGap30,
                      ElevatedButton(
                        onPressed: () {
                          Navigator.pop(context);
                          view.provider.selectedIndex = 0;
                          Map<String, dynamic> params = Map();
                          params['search'] = view.provider.searchController.text.toString();
                          //getUnitRequestsApiCall(params);
                          view.closeProgress();
                          Navigator.of(context).pushAndRemoveUntil(MaterialPageRoute(builder: (context) =>
                              MainScreen(index: 0,)), (Route<dynamic> route) => false);
                          view.closeProgress();
                        },
                        child: Text(
                          S.current!.backToHome,
                          style: MTextStyles.textWhite14.copyWith(fontWeight: FontWeight.w700),
                        ),
                        style: ButtonStyle(
                            backgroundColor: MaterialStateProperty.all<Color>(MColors.primary_color),
                            elevation: MaterialStatePropertyAll(0),
                            shape: MaterialStateProperty.all<RoundedRectangleBorder>(RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            )),
                            padding: MaterialStateProperty.all<EdgeInsets>(
                                EdgeInsets.symmetric(horizontal: 4.w, vertical: 3.w))),
                      )
                    ],
                  ),
                ),
              );
              view.provider.selectedUnit = '';
            } else if (data.status == "fail") {
              view.showToasts(data.message!, 'error');
            }
          }
        }, onError: (code, msg) {
          view.closeProgress();
          if (code == 422) {
            view.showToasts(S.current!.anErrorOccurredTryAgainLater, 'warning');
          } else {
            view.showToasts(S.current!.anErrorOccurredTryAgainLater, 'error');
          }
        });
  }

  Future getUnitRequestsApiCall(Map<String, dynamic> params) async {
    Map<String, dynamic> header = Map();
    await Prefs.getUserToken.then((token) {
      header['Authorization'] = "Bearer $token";
    });
    view.showProgress(isDismiss: false);
    await requestFutureData<UnitRequestsResponse>(Method.get,
        options: Options(headers: header),queryParams: params, endPoint: Api.unitRequestApiCall, onSuccess: (data) {
          view.closeProgress();
          if (data != null) {
            view.provider.unitsRequestList = data.data!;
          }
        }, onError: (code, msg) {
          view.closeProgress();
        });
  }
  Future getBuildingsApiCall() async {
    view.provider.dataLoaded = false;
    Map<String, dynamic> header = Map();
    await Prefs.getUserToken.then((token) {
      header['Authorization'] = "Bearer $token";
    });
    view.provider.buildingsLoading = true;
    view.provider.noBuildingsConfirmed = false;
    await requestFutureData<BuildingsResponse>(Method.get,
        options: Options(headers: header), endPoint: Api.buildingsApiCall, onSuccess: (data) {
      view.provider.dataLoaded = true;
      if (data != null) {
        view.provider.noBuildingsConfirmed = (data.data ?? []).isEmpty;
        view.provider.buildingsList.clear();
        view.provider.buildingsList = data.data!;
        if(view.provider.buildingsList.length == 1){
          view.provider.selectedBuilding = view.provider.buildingsList.first.name!;
          view.provider.selectedBuildingIndex = view.provider.buildingsList.first.id!;
          getUnitsApiCall(view.provider.selectedBuildingIndex);
          view.provider.currentStep = 1;
        }
      }
    }, onError: (code, msg) {
      view.provider.dataLoaded = true;
    });
    if (view.mounted) view.provider.buildingsLoading = false;
  }

  Future getUnitsApiCall(int buildingId) async {
    view.provider.dataLoaded = false;
    Map<String, dynamic> header = Map();
    await Prefs.getUserToken.then((token) {
      header['Authorization'] = "Bearer $token";
    });
    view.provider.clearUnitsList();
    await requestFutureData<UnitsResponse>(Method.get,
        queryParams: {'building': buildingId},
        options: Options(headers: header),
        endPoint: Api.unitsApiCall, onSuccess: (data) {
      view.provider.dataLoaded = true;
      if (data != null) {
        view.provider.unitsList = data.data;
        if(view.provider.unitsList.length == 1){
          view.provider.selectedUnit = view.provider.unitsList.first.name;
          view.provider.selectedUnitIndex = view.provider.unitsList.first.id;
          view.provider.companyId = view.provider.unitsList.first.companyId;
          getCategoryApiCall(view.provider.selectedUnitIndex
          );
          view.provider.currentStep = 2;
        }
      }
    }, onError: (code, msg) {
      view.provider.dataLoaded = true;
    });
  }

  Future getCategoryApiCall(int unitId) async {
    view.provider.dataLoaded = false;
    Map<String, dynamic> header = Map();
    await Prefs.getUserToken.then((token) {
      header['Authorization'] = "Bearer $token";
    });
    view.provider.clearCategoryList();
    view.provider.categoryGroups = [];

    // 1) Groups (optional: companies without groups get the flat grid).
    var groups = <CategoryGroup>[];
    await requestFutureData<CategoryGroupsResponse>(Method.get,
        queryParams: {'property_unit_id': unitId},
        options: Options(headers: header),
        endPoint: Api.categoryGroupsApiCall,
        onSuccess: (data) => groups = data.data,
        onError: (code, msg) {});

    // 2) Categories. Without a group filter the API returns only the default
    //    group's categories (plus ungrouped ones), so each group is loaded
    //    with its own category_group_id, in parallel, and tagged with it.
    Future<List<CategoryDataBean>> load({int? groupId}) async {
      var result = <CategoryDataBean>[];
      await requestFutureData<CategoriesResponse>(Method.get,
          queryParams: {
            'property_unit_id': unitId,
            'per_page': 1000,
            if (groupId != null) 'category_group_id': groupId,
          },
          options: Options(headers: header),
          endPoint: Api.categoriesApiCall,
          onSuccess: (data) => result = data.data ?? [],
          onError: (code, msg) {});
      if (groupId != null) {
        for (final c in result) {
          c.categoryGroupId = groupId;
        }
      }
      return result;
    }

    final results = await Future.wait([
      load(), // default request: keeps categories that have no group
      for (final g in groups) load(groupId: g.id),
    ]);

    // Merge, group results first (in group order), no duplicates.
    final merged = <CategoryDataBean>[];
    final seen = <int>{};
    for (final list in [...results.skip(1), results.first]) {
      for (final c in list) {
        if (seen.add(c.id)) merged.add(c);
      }
    }
    view.provider.categoryGroups = groups;
    view.provider.categoriesList = merged;

    // Open the default group (or the first one that has categories).
    final used = merged.map((c) => c.categoryGroupId).toSet();
    final visible = groups.where((g) => used.contains(g.id)).toList();
    final defaultGroup = visible.where((g) => g.isDefault).toList();
    view.provider.expandedGroupId =
        defaultGroup.isNotEmpty ? defaultGroup.first.id : (visible.isNotEmpty ? visible.first.id : null);
    view.provider.dataLoaded = true;
  }

  Future getClaimTypeApiCall(int subCategoryId) async {
    view.provider.dataLoaded = false;
    Map<String, dynamic> header = Map();
    await Prefs.getUserToken.then((token) {
      header['Authorization'] = "Bearer $token";
    });
    view.provider.clearTypeList();
    await requestFutureData<ClaimTypeResponse>(Method.get,
        queryParams: {'subcategory_id': subCategoryId, 'per_page': 1000},
        options: Options(headers: header),
        endPoint: Api.claimTypeApiCall, onSuccess: (data) {
      view.provider.dataLoaded = true;

      if (data != null) {
        view.provider.claimTypeList = data.data!;
      }
    }, onError: (code, msg) {
      view.provider.dataLoaded = true;
    });
  }

  Future getClaimAvailableTimeApiCall() async {
    Map<String, dynamic> header = Map();
    await Prefs.getUserToken.then((token) {
      header['Authorization'] = "Bearer $token";
    });
    view.showProgress(isDismiss: false);
    await requestFutureData<ClaimAvailableTimeResponse>(Method.get,
        queryParams: {'company_id': view.provider.companyId},
        options: Options(headers: header),
        endPoint: Api.claimAvailableTimeApiCall, onSuccess: (data) {
      view.closeProgress();
      if (data != null) {
        view.provider.claimAvailableTimeList = data.data!;
        view.provider.selectedTimeValue = (data.data!.isNotEmpty ? data.data![0].name : "Select Time");
      }
    }, onError: (code, msg) {
      view.closeProgress();
    });
  }

  Future postClaimRequestApiCall(dynamic formData) async {
    print('hereeeeeeeeeeee');
    Map<String, dynamic> header = Map();
    await Prefs.getUserToken.then((token) {
      header['Authorization'] = "Bearer $token";
    });
    // No full-screen progress dialog here: the Confirm button shows its own
    // loader and stays disabled until this future completes.
    await requestFutureData<ClaimsRequestResponse>(Method.post,
        params: formData, options: Options(headers: header), endPoint: Api.claimsApiCall, onSuccess: (data) {
      // Only a response with the new claim id is a real success. A rejected
      // claim (e.g. "The file.0 must be a file of type ...") can come back as
      // HTTP 200: stay on the Confirm step, keep the form, show the message.
      if (!_claimCreated(data)) {
        final msg = (data?.message ?? '').toString().trim();
        view.showToasts(ServerMessage.localize(msg.isEmpty ? S.current.anErrorOccurredTryAgainLater : msg), "error");
        return;
      }
      if (data != null) {
        print('~~~~~~~~~~~~~~${data.id}');
        showDialog(
          context: view.context,
          barrierDismissible: false,
          builder: (context) => ClaimCreatedDialog(
            presenter: view.mPresenter,
            claimsRequestResponse: data,
          ),
        );
        view.provider.file = File('');
        view.provider.imageFiles = [];
        view.provider.description.clear();
        EventBusUtils.getInstance().fire(ReloadEvent(isRefresh: true));
      }
    }, onError: (code, msg) {
      final text = (msg ?? '').toString().trim();
      view.showToasts(ServerMessage.localize(text.isEmpty ? S.current.anErrorOccurredTryAgainLater : text), "error");
    });
  }

  static bool _claimCreated(ClaimsRequestResponse? data) {
    if (data == null) return false;
    final s = data.success;
    if (s == false || s == 0 || ['false', 'fail', 'failed', 'error', '0'].contains(s?.toString().toLowerCase().trim())) {
      return false;
    }
    return (data.id ?? '').trim().isNotEmpty && data.id != 'null';
  }
  showProgress() {
    showDialog(
      context: view.context,
      builder: (context) {
        return WillPopScope(
          onWillPop: () async => false,
          child: Container(
            height: 30.h,
            alignment: Alignment.center,
            child: Lottie.asset('assets/images/png/loading.json', width: 10.w),
          ),
        );
      },
    );
  }

  Color getClaimStatusColorFromString(String status) {
    HomeProvider homeProvider = view.context.read<HomeProvider>();
    switch (status) {
      case 'new':
      case 'جديد':
        return HexColor(homeProvider.claimStatusColors.newClaims ?? '#ff9500');
      case 'assigned':
      case 'تم اختيار فني':
      case 'renewing':
      case 'active':
        return HexColor(homeProvider.claimStatusColors.assigned ?? '#ff9500');
      case 'started':
      case 'بدأت':
        return HexColor(homeProvider.claimStatusColors.started ?? '#ff9500');
      case 'completed':
      case 'مكتمل':
        return HexColor(homeProvider.claimStatusColors.completed ?? '#ff9500');
      case 'closed':
      case 'مغلق':
        return HexColor(homeProvider.claimStatusColors.closed ?? '#ff9500');
      case 'cancelled':
      case 'ملغي':
        return HexColor(homeProvider.claimStatusColors.cancelled ?? '#ff9500');
      default:
        return Color(0xff44A4F2).withOpacity(0.08);
    }
  }

  Widget showMessage(){
    if(view.provider.claimsList.isEmpty)
      return Center(child: NoDataWidget(onRefresh: ()async{}),);
    return showProgress();
  }

  // 1. compress file and get Uint8List
  Future<Uint8List?> compressFile(File file) async {
    var result = await FlutterImageCompress.compressWithFile(
      file.absolute.path,
      minWidth: 720,
      minHeight: 720,
      quality: 94,
    );
    print(file.lengthSync());
    return result;
  }
}
