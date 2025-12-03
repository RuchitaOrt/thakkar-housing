

import 'package:flutter/material.dart';
import 'package:thakker_housing/Utils/APIManager.dart';
import 'package:thakker_housing/Utils/ShowDialog.dart';
import 'package:thakker_housing/Utils/internetConnection.dart';
import 'package:thakker_housing/main.dart';

import 'package:thakker_housing/model/GetLocationNameListResponse.dart';
import 'package:thakker_housing/model/ViewLocationNameResponse.dart' as view;


class LocationProvider extends ChangeNotifier {
 TextEditingController locationController = TextEditingController();

   String? validateLocationField(String? value) {
    if (value == null || value.isEmpty) {
      return 'Location cannot be empty';
    } 
    return null;
  }
bool isLocationtLoading = false;
  
  List<LocationData>? _locationList;
  List<LocationData>? get locationList => _locationList;

  /// Fetch all roles
  Future<void> getLocationListAPI() async {
    isLocationtLoading = true;
    notifyListeners();

    bool status = await ConnectionDetector.checkInternetConnection();
    if (!status) {
      showToast("Please check internet connection");
      isLocationtLoading = false;
      notifyListeners();
      return;
    }

    await APIManager().apiRequest(
      routeGlobalKey.currentContext!,
      API.GetLocationNameList,
      (response) {
        GetLocationNameListResponse resp = response;
        print("GetLocationNameListResponse: ${resp.data?.length ?? 0}");

        _locationList = resp.data ?? [];
        isLocationtLoading = false;
        notifyListeners();
      },
      (error) {
        isLocationtLoading = false;
        showToast("Server Not Responding");
        notifyListeners();
      },
      path: "",
    );
  }


//View Location


bool isLocationViewLoading = false;
  Future<void> getLocationViewData(String id) async {
    isLocationViewLoading = true;
    notifyListeners();

    bool status = await ConnectionDetector.checkInternetConnection();
    if (!status) {
      showToast("Please check internet connection");
      isLocationViewLoading = false;
      notifyListeners();
      return;
    }

    await APIManager().apiRequest(
      routeGlobalKey.currentContext!,
      API.ViewLocationName,
      (response) {
        view.ViewLocationNameResponse resp = response;

        print("View Location Message: ${resp.message}");
        print("View Location Data: ${resp.data}");

        // ✅ Create new controller instance so UI updates properly
        locationController = TextEditingController(
          text: resp.data?.location ?? '',
        );

        isLocationViewLoading = false;
        notifyListeners();
      },
      (error) {
        isLocationViewLoading = false;
        showToast("Server Not Responding");
        notifyListeners();
      },
      path: "/$id",
    );
  }


}
