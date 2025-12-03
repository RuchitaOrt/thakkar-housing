import 'package:flutter/material.dart';
import 'package:thakker_housing/Utils/APIManager.dart';
import 'package:thakker_housing/Utils/ShowDialog.dart';
import 'package:thakker_housing/Utils/internetConnection.dart';
import 'package:thakker_housing/main.dart';
import 'package:thakker_housing/model/GetCommercialLicenseeListResponse.dart';
import 'package:thakker_housing/model/GetCommercialLicensorListResponse.dart';
import 'package:thakker_housing/model/GetCommercialSellerListResponse.dart';
import 'package:thakker_housing/model/GetCommericalBuyrerResponse.dart';
import 'package:thakker_housing/model/GetDashboardCount.dart';
import 'package:thakker_housing/model/GetLocationNameDropdownListResponse.dart';
import 'package:thakker_housing/model/ResidentialBuyerGetUserListResponse.dart';
import 'package:thakker_housing/model/ResidentialLicenseeGetUserListResponse.dart';
import 'package:thakker_housing/model/ResidentialLicensorGetUserListResponse.dart';
import 'package:thakker_housing/model/ResidentialSellerGetUserListResponse.dart';
import 'package:thakker_housing/model/THCCommercialBuyerViewResponse.dart' as viewComBuy;

class AppProvider extends ChangeNotifier {
  bool _isLoading = false;
  DashboardModel? _dashboardList;

  DashboardModel? get dashboardList => _dashboardList;
  Future<void> getDashboardCountAPI() async {
    // selectedSingleChips="";
    _isLoading = true;
    notifyListeners();

    var status1 = await ConnectionDetector.checkInternetConnection();

    if (status1) {
      var jsonbody = "";
      await APIManager().apiRequest(
        routeGlobalKey.currentContext!,
        API.GetDashboardCount,
        (response) {
          DashboardCountModel resp = response;
          _dashboardList = resp!.dashboardModel!;
          _isLoading = false;
          notifyListeners();
        },
        (error) {
          _isLoading = false;

          notifyListeners();
          showToast("Server Not Responding");
        },
        path: jsonbody,
      );
    } else {
      _isLoading = false;

      notifyListeners();
      showToast("Please check internet connection");
    }
  }

//Get Commerical Buyer Response

  bool isComBuyerLoading = false;
  List<CommercialBuyerData>? _comBuyerList;

  List<CommercialBuyerData>? get comBuyerList => _comBuyerList;
  Future<void> getCommericalBuyerListAPI() async {
    // selectedSingleChips="";
    isComBuyerLoading = true;
    notifyListeners();

    var status1 = await ConnectionDetector.checkInternetConnection();

    if (status1) {
      var jsonbody = "";
      await APIManager().apiRequest(
        routeGlobalKey.currentContext!,
        API.THCCommercialBuyerGetAll,
        (response) {
          GetCommercialBuyerResponse resp = response;
          print("GetCommercialBuyerResponse ${resp.data!.length}");
          if (resp.status == "Success") {
            _comBuyerList = resp.data!;
            isComBuyerLoading = false;
            notifyListeners();
          }
        },
        (error) {
          isComBuyerLoading = false;

          notifyListeners();
          showToast("Server Not Responding");
        },
        path: jsonbody,
      );
    } else {
      isComBuyerLoading = false;

      notifyListeners();
      showToast("Please check internet connection");
    }
  }

  //Commerical Licensee

  bool isComLicenseeLoading = false;
  List<CommercialLicenseeData>? _comLicenseeList;

  List<CommercialLicenseeData>? get comLicenseeList => _comLicenseeList;
  Future<void> getCommericalLicenseeListAPI() async {
    // selectedSingleChips="";
    isComLicenseeLoading = true;
    notifyListeners();

    var status1 = await ConnectionDetector.checkInternetConnection();

    if (status1) {
      var jsonbody = "";
      await APIManager().apiRequest(
        routeGlobalKey.currentContext!,
        API.GetCommercialLicenseeList,
        (response) {
          GetCommercialLicenseeListResponse resp = response;
          print("GetCommercialLicenseeList ${resp.data!.length}");
          if (resp.status == "Success") {
            _comLicenseeList = resp.data!;
            isComLicenseeLoading = false;
            notifyListeners();
          }
        },
        (error) {
          isComLicenseeLoading = false;

          notifyListeners();
          showToast("Server Not Responding");
        },
        path: jsonbody,
      );
    } else {
      isComLicenseeLoading = false;

      notifyListeners();
      showToast("Please check internet connection");
    }
  }

  //commerrical Licensor

  bool isComLicensorLoading = false;
  List<LicensorData>? _comLicensorList;

  List<LicensorData>? get comLicensorList => _comLicensorList;
  Future<void> getCommericalLicensorListAPI() async {
    // selectedSingleChips="";
    isComLicensorLoading = true;
    notifyListeners();

    var status1 = await ConnectionDetector.checkInternetConnection();

    if (status1) {
      var jsonbody = "";
      await APIManager().apiRequest(
        routeGlobalKey.currentContext!,
        API.GetCommercialLicensorList,
        (response) {
          GetCommercialLicensorListResponse resp = response;
          print("GetCommercialLicensorListResponse ${resp.data!.length}");
          if (resp.status == "Success") {
            _comLicensorList = resp.data!;
            print(_comLicensorList!.length.toString());
            isComLicensorLoading = false;
            notifyListeners();
          }
        },
        (error) {
          isComLicensorLoading = false;

          notifyListeners();
          print(error.toString());
          showToast("Server Not Responding");
        },
        path: jsonbody,
      );
    } else {
      isComLicensorLoading = false;

      notifyListeners();
      showToast("Please check internet connection");
    }
  }

  //Commerical Seller

  bool isComSellerLoading = false;
  List<CommercialSellorData>? _comSellerList;

  List<CommercialSellorData>? get comSellerList => _comSellerList;
  Future<void> getCommericalSellerListAPI() async {
    // selectedSingleChips="";
    isComSellerLoading = true;
    notifyListeners();

    var status1 = await ConnectionDetector.checkInternetConnection();

    if (status1) {
      var jsonbody = "";
      await APIManager().apiRequest(
        routeGlobalKey.currentContext!,
        API.THCCommercialSellerGetAll,
        (response) {
          GetCommercialSellerListResponse resp = response;
          print("THCCommercialSellerGetAll ${resp.data!.length}");
          if (resp.status == "Success") {
            _comSellerList = resp.data!;
            print(_comSellerList!.length.toString());
            isComSellerLoading = false;
            notifyListeners();
          }
        },
        (error) {
          isComSellerLoading = false;

          notifyListeners();
          print(error.toString());
          showToast("Server Not Responding");
        },
        path: jsonbody,
      );
    } else {
      isComSellerLoading = false;

      notifyListeners();
      showToast("Please check internet connection");
    }
  }

  //RESIDENTIAL BUYER

  bool isResBuyerLoading = false;
  List<ResidentialBuyerData>? _resBuyerList;

  List<ResidentialBuyerData>? get resBuyerList => _resBuyerList;
  Future<void> getResidentialBuyerListAPI() async {
    // selectedSingleChips="";
    isResBuyerLoading = true;
    notifyListeners();

    var status1 = await ConnectionDetector.checkInternetConnection();

    if (status1) {
      var jsonbody = "";
      await APIManager().apiRequest(
        routeGlobalKey.currentContext!,
        API.ResidentialBuyerGetUserList,
        (response) {
          ResidentialBuyerGetUserListResponse resp = response;
          print("ResidentialBuyerGetUserListResponse ${resp.data!.length}");
          if (resp.status == "Success") {
            _resBuyerList = resp.data!;
            isResBuyerLoading = false;
            notifyListeners();
          }
        },
        (error) {
          isResBuyerLoading = false;

          notifyListeners();
          showToast("Server Not Responding");
        },
        path: jsonbody,
      );
    } else {
      isResBuyerLoading = false;

      notifyListeners();
      showToast("Please check internet connection");
    }
  }

//Residentail Licensor

  bool isResLicensorLoading = false;
  List<ResidentialLicensorData>? _resLicensorList;

  List<ResidentialLicensorData>? get resLicensorList => _resLicensorList;
  Future<void> getResidentialLicensorListAPI() async {
    // selectedSingleChips="";
    isResLicensorLoading = true;
    notifyListeners();

    var status1 = await ConnectionDetector.checkInternetConnection();

    if (status1) {
      var jsonbody = "";
      await APIManager().apiRequest(
        routeGlobalKey.currentContext!,
        API.ResidentialLicensorGetUserList,
        (response) {
          ResidentialLicensorListResponse resp = response;
          print("ResidentialLicensorListResponse ${resp.data!.length}");
          if (resp.status == "Success") {
            _resLicensorList = resp.data!;
            isResLicensorLoading = false;
            notifyListeners();
          }
        },
        (error) {
          isResLicensorLoading = false;

          notifyListeners();
          showToast("Server Not Responding");
        },
        path: jsonbody,
      );
    } else {
      isResLicensorLoading = false;

      notifyListeners();
      showToast("Please check internet connection");
    }
  }



  //Residentail Licensee

  bool isResLicenseeLoading = false;
  List<ResidentialLicenseeData>? _resLicenseeList;

  List<ResidentialLicenseeData>? get resLicenseeList => _resLicenseeList;
  Future<void> getResidentialLicenseeListAPI() async {
    // selectedSingleChips="";
    isResLicenseeLoading = true;
    notifyListeners();

    var status1 = await ConnectionDetector.checkInternetConnection();

    if (status1) {
      var jsonbody = "";
      await APIManager().apiRequest(
        routeGlobalKey.currentContext!,
        API.THCResidentialLicenseeGetAll,
        (response) {
          ResidentialLicenseeGetUserListResponse resp = response;
          print("ResidentialLicensorListResponse ${resp.data!.length}");
          if (resp.status == "Success") {
            _resLicenseeList = resp.data!;
            isResLicenseeLoading = false;
            notifyListeners();
          }
        },
        (error) {
          isResLicenseeLoading = false;

          notifyListeners();
          showToast("Server Not Responding");
        },
        path: jsonbody,
      );
    } else {
      isResLicenseeLoading = false;

      notifyListeners();
      showToast("Please check internet connection");
    }
  }


  //Residentail Seller

  bool isResSellerLoading = false;
  List<ResidentialSellerData>? _resSellerList;

  List<ResidentialSellerData>? get resSellerList => _resSellerList;
  Future<void> getResidentialSellerListAPI() async {
    // selectedSingleChips="";
    isResSellerLoading = true;
    notifyListeners();

    var status1 = await ConnectionDetector.checkInternetConnection();

    if (status1) {
      var jsonbody = "";
      await APIManager().apiRequest(
        routeGlobalKey.currentContext!,
        API.ResidentialSellerGetUserList,
        (response) {
          ResidentialSellerGetUserListResponse resp = response;
          print("ResidentialSellerGetUserListResponse ${resp.data!.length}");
          if (resp.status == "Success") {
            _resSellerList = resp.data!;
            isResSellerLoading = false;
            notifyListeners();
          }
        },
        (error) {
          isResSellerLoading = false;

          notifyListeners();
          showToast("Server Not Responding");
        },
        path: jsonbody,
      );
    } else {
      isResSellerLoading = false;

      notifyListeners();
      showToast("Please check internet connection");
    }
  }

}
