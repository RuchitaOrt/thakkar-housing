import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:thakker_housing/Utils/APIManager.dart';
import 'package:thakker_housing/Utils/ShowDialog.dart';
import 'package:thakker_housing/Utils/internetConnection.dart';
import 'package:thakker_housing/enum/UserRole.dart';
import 'package:thakker_housing/main.dart';
import 'package:thakker_housing/model/AddCommercialBuyerResponse.dart';
import 'package:thakker_housing/model/AddCommercialLicenseeResponse.dart';
import 'package:thakker_housing/model/GetLocationNameDropdownListResponse.dart';
import 'package:thakker_housing/model/ResProjectNameResponse.dart';
import 'package:thakker_housing/model/ResidentialBuyerViewUserResponse.dart';
import 'package:thakker_housing/model/ResidentialLicenseeGetUserListResponse.dart';

import 'package:thakker_housing/model/ResidentialLicensorViewUserResponse.dart';

import 'package:thakker_housing/model/ResidentialSellerViewUserResponse.dart';

import 'package:thakker_housing/model/THCCommercialBuyerViewResponse.dart';
import 'package:thakker_housing/model/THCCommercialSellerViewResponse.dart';
import 'package:thakker_housing/model/THCResidentialLicenseeGetByIdResponse.dart';

import 'package:thakker_housing/model/ViewCommercialLicenseeResponse.dart';
import 'package:thakker_housing/model/ViewCommercialLicensorResponse.dart';

class ResidentialProvider extends ChangeNotifier {
  TextEditingController locationController = TextEditingController();
  TextEditingController dateController = TextEditingController();

  TextEditingController nameController = TextEditingController();

  TextEditingController mobile1Controller = TextEditingController();
  TextEditingController mobile2Controller = TextEditingController();
  TextEditingController personalemailController = TextEditingController();
  TextEditingController companyemailController = TextEditingController();
  TextEditingController buildingNameController = TextEditingController();

  TextEditingController aptNoController = TextEditingController();
  TextEditingController flatNoController = TextEditingController();
  TextEditingController propertyTypeController = TextEditingController();

  TextEditingController areaController = TextEditingController();
  TextEditingController parkingDetailController = TextEditingController();

  TextEditingController sourceTypeController = TextEditingController();

  TextEditingController priceController = TextEditingController();
  TextEditingController remarkController = TextEditingController();

  TextEditingController unitNoController = TextEditingController();

  String? _selectedLocation;
  Set<String> _selectedTypes = {}; // Store selected BHK/Type

  String? get selectedLocation => _selectedLocation;
  Set<String> get selectedTypes => _selectedTypes;
  RangeValues _sqftRange = const RangeValues(0, 1000); // Default 0 → 1000

  RangeValues get priceRange => _sqftRange;
  set selectedLocation(String? val) {
    _selectedLocation = val;
    notifyListeners();
  }

  void toggleType(String type, bool isSelected) {
    if (isSelected) {
      _selectedTypes.add(type);
    } else {
      _selectedTypes.remove(type);
    }
    notifyListeners();
  }

  void setSqftRange(RangeValues range) {
    _sqftRange = range;
    notifyListeners();
  }

  void clearFilters() {
    _selectedLocation = null;
    _selectedTypes.clear();
    notifyListeners();
  }

  List<String> selectedTransaction = [];

  String? _selectedRole;

  String? get selectedRole => _selectedRole;

  set selectedRole(String? val) {
    _selectedRole = val;
    notifyListeners();
  }

  String? _selectedSource;

  String? get selectedSource => _selectedSource;

  set selectedSource(String? val) {
    _selectedSource = val;
    notifyListeners();
  }

  String? _selectedParkingDetail;

  String? get selectedParkingDetail => _selectedParkingDetail;

  set selectedParkingDetail(String? val) {
    _selectedParkingDetail = val;
    notifyListeners();
  }

  List<String> selectedFurnishType = [];
  List<String> selectedPropertyType = [];
  List<String> selectedProjectType = [];
  String? validateLocationField(String? value) {
    if (value == null || value.isEmpty) {
      return 'Location cannot be empty';
    }
    return null;
  }

  String? validatedateField(String? value) {
    if (value == null || value.isEmpty) {
      return 'Date cannot be empty';
    }
    return null;
  }

  String? validateNameField(String? value) {
    if (value == null || value.isEmpty) {
      return 'Name cannot be empty';
    }
    return null;
  }

  String? validateMobileField(String? value) {
    if (value == null || value.isEmpty) {
      return 'Mobile cannot be empty';
    }
    return null;
  }

  String? validateBuildingNameField(String? value) {
    if (value == null || value.isEmpty) {
      return 'Building name cannot be empty';
    }
    return null;
  }

  String? validateAptnoField(String? value) {
    if (value == null || value.isEmpty) {
      return 'Apt No cannot be empty';
    }
    return null;
  }

  String? validatepropertyTypeField(String? value) {
    if (value == null || value.isEmpty) {
      return 'Property Type cannot be empty';
    }
    return null;
  }

  String? validateAreaField(String? value) {
    if (value == null || value.isEmpty) {
      return 'Area cannot be empty';
    }
    return null;
  }

  String? validatePriceField(String? value) {
    if (value == null || value.isEmpty) {
      return 'Price cannot be empty';
    }
    return null;
  }

  final List<Map<String, dynamic>> sellers = [
    {
      "Id": 1,
      "Name": "Alice Johnson",
      "Mobile 1": "9876543210",
      "Mobile 2": "9988776655",
      "Date": "2025-09-01",
      "Property Type": "2BHK",
      "Area(Sq ft)": "210",
      "Flat No": "3",
      "Building Name": "Sunrise Apartments",
      "Location": "Sector 21",
      "Added By": "Admin",
      "Furnish Type": "Furnished",
      "Active": "Yes",
      "Remarks": "343434",
    },
    {
      "Id": 2,
      "Name": "Bob Johnson",
      "Mobile 1": "9876543210",
      "Mobile 2": "9988776655",
      "Date": "2025-09-01",
      "Property Type": "2BHK",
      "Area(Sq ft)": "210",
      "Flat No": "3",
      "Building Name": "Sunrise Apartments",
      "Location": "Sector 21",
      "Added By": "Admin",
      "Furnish Type": "Furnished",
      "Active": "Yes",
      "Remarks": "343434",
    },
  ];
  Map<String, dynamic> createCommericalBuyerRequestBody() {
    return {
      "id": "0",
      "srNo": "0",
      "name": nameController.text,
      "personalEmail": personalemailController.text,
      "companyEmail": companyemailController.text,
      "contactNo1": mobile1Controller.text,
      "contactNo2": mobile2Controller.text,
      "area": areaController.text,
      "propertyType": propertyTypeController.text,
      "transactionType":"", //selectedTransaction.toString(),
      "sourceType": sourceTypeController.text,
      "remark": remarkController.text,
      "parking": parkingDetailController.text,
      "location": locationController.text,
      "date": dateController.text,
      "createdby": "Admin",
      "rowNo": 0,
      "errorMessage": "",
      "projectIds": "",
      "projectName": ""
    };
  }

  Map<String, dynamic> createCommericalLicenseeRequestBody() {
    return {
      "id": "0",
      "srNo": "0",
      "name": nameController.text,
      "personalEmail": personalemailController.text,
      "companyEmail": companyemailController.text,
      "contactNo1": mobile1Controller.text,
      "contactNo2": mobile2Controller.text,
      "area": areaController.text,
      "propertyType": propertyTypeController.text,

      // "transactionType": selectedTransaction.toList().toString(),
      "sourceType": sourceTypeController.text,
      "remark": remarkController.text,
      "parking": parkingDetailController.text,
      "location": locationController.text,
      "date": dateController.text,
      "createdby": "Admin",
      "rowNo": 0,
      "errorMessage": "",
      "projectIds": "",
      "projectName": ""
    };
  }

  Map<String, dynamic> createCommericalLicensorRequestBody() {
    return {
      "id": "0",
      "srNo": "0",
      "name": nameController.text,
      "personalEmail": personalemailController.text,
      "companyEmail": companyemailController.text,
      "buildingName": buildingNameController.text,
      "contactNo1": mobile1Controller.text,
      "contactNo2": mobile2Controller.text,
      "area": areaController.text,
      "propertyType": propertyTypeController.text,
      "location": locationController.text,
      "sourceType": sourceTypeController.text,
      "parking": parkingDetailController.text,
      "remark": remarkController.text,
      "active": 0,
      "Status": 0,
      "createdby":"Admin",
      "date": dateController.text,
      "rowNo": 0,
      "errorMessage": "",
    };
  }

  Map<String, dynamic> createCommericalSellerRequestBody() {
    return {
      "id": "0",
      "srNo": "0",
      "name": nameController.text,
      "personalEmail": personalemailController.text,
      "companyEmail": companyemailController.text,
      "buildingName": buildingNameController.text,
      "area": areaController.text,
      "contactNo1": mobile1Controller.text,
      "contactNo2": mobile2Controller.text,
      "propertyType": propertyTypeController.text,
      "location": locationController.text,
      "sourceType": sourceTypeController.text,
      "parking": parkingDetailController.text,
      "remark": remarkController.text,
      "unitNo": unitNoController.text,
      "price": priceController.text,
      "active": 0,
      "Status": 0,
      "date": dateController.text,
      "createdby": "Admin",
      "rowNo": 0,
      "errorMessage": "",
    };
  }

  addCommercialAPI(String title) async {
    print("RUCHI ${title}");
    var status1 = await ConnectionDetector.checkInternetConnection();

    if (status1) {
      dynamic jsonbody = (title == UserRole.residentialLicensee.displayName)
          ? createCommericalLicenseeRequestBody()
          : (title == UserRole.residentialLicensor.displayName)
              ? createCommericalBuyerRequestBody()
              : (title == UserRole.residentialBuyer.displayName)
                  ? createCommericalLicensorRequestBody()
                  : (title == UserRole.residentialSeller.displayName)
                      ? createCommericalLicensorRequestBody()
                      : (title == UserRole.commercialBuyer.displayName)
                          ? createCommericalBuyerRequestBody()
                          : (title == UserRole.commercialLicensee.displayName)
                              ? createCommericalLicenseeRequestBody()
                              : (title ==
                                      UserRole.commercialLicensor.displayName)
                                  ? createCommericalLicensorRequestBody()
                                  : (title ==
                                          UserRole.commercialSeller.displayName)
                                      ? createCommericalSellerRequestBody()
                                      : createCommericalLicensorRequestBody();
                                       print("RUCHI ${title}");
      print(jsonbody);
      API api = API.AddCommercialLicensee;
      if (title == UserRole.residentialLicensee.displayName) {
        api = API.AddCommercialLicensee;
      } else if (title == UserRole.residentialLicensor.displayName) {
        api = API.AddCommercialLicensor;
      } else if (title == UserRole.residentialBuyer.displayName) {
        api = API.THCCommercialBuyerAdd;
      } else if (title == UserRole.residentialSeller.displayName) {
        api = API.AddCommercialLicensee;
      } else if (title == UserRole.commercialBuyer.displayName) {
        api = API.THCCommercialBuyerAdd;
      } else if (title == UserRole.commercialLicensee.displayName) {
        api = API.AddCommercialLicensee;
      } else if (title == UserRole.commercialLicensor.displayName) {
        api = API.AddCommercialLicensor;
      } else if (title == UserRole.commercialSeller.displayName) {
        api = API.THCCommercialSellerAdd;
      }
      print("RUCHI API${api}");
      APIManager().apiRequest(routeGlobalKey.currentContext!, api,
          (response) async {
        print("WHICH API $api");
        AddCommercialLicenseeResponse resp = response;
        print('response msg ${title} is $resp');
        if (resp.status == "Success") {
          // print('ADD msg  ${resp.message}');
          // showToast(resp.message!);
          Navigator.pop(routeGlobalKey.currentContext!);
        }
      }, (error) {
        print('ERR msg is $error');

        showToast("Server Not Responding");
      }, jsonval: jsonbody);
    } else {
      /// Navigator.of(_keyLoader.currentContext).pop();
      showToast("Please check internet connection");
    }
  }
  // addCommercialLicenseeAPI() async {
  //   var status1 = await ConnectionDetector.checkInternetConnection();

  //   if (status1) {
  //     dynamic jsonbody = createCommericalLicenseeRequestBody();
  //     print(jsonbody);

  //     APIManager()
  //         .apiRequest(routeGlobalKey.currentContext!, API.AddCommercialLicensee,
  //             (response) async {
  //       AddCommercialLicenseeResponse resp = response;
  //       print('response msg AddCommercialLicensee is $resp');
  //       if (resp!.status == "Success") {
  //         showToast(resp!.message!);
  //         Navigator.pop(routeGlobalKey.currentContext!);
  //       }
  //     }, (error) {
  //       print('ERR msg is $error');

  //       showToast("Server Not Responding");
  //     }, jsonval: jsonbody);
  //   } else {
  //     /// Navigator.of(_keyLoader.currentContext).pop();
  //     showToast("Please check internet connection");
  //   }
  // }

  //Get Commerical Buyer
  bool iscomviewBuyerLoading = false;
  CommercialBuyerData? _comBuyerViewList;

  CommercialBuyerData? get comBuyerViewList => _comBuyerViewList;
  Future<void> getCommBuyerViewData(String id) async {
    // selectedSingleChips="";
    iscomviewBuyerLoading = true;
    notifyListeners();

    var status1 = await ConnectionDetector.checkInternetConnection();

    if (status1) {
      var jsonbody = "/${id}";
      await APIManager().apiRequest(
        routeGlobalKey.currentContext!,
        API.THCCommercialBuyerView,
        (response) {
          THCCommercialBuyerViewResponse resp = response;
          print(resp.message);
          _comBuyerViewList = resp.data;
          print(_comBuyerViewList!.projectName);
          nameController.text = _comBuyerViewList!.name;
          dateController.text = _comBuyerViewList!.date;
          mobile1Controller.text = _comBuyerViewList!.contactNo1;
          mobile2Controller.text = _comBuyerViewList!.contactNo2;
          personalemailController.text = _comBuyerViewList!.personalEmail;
          companyemailController.text = _comBuyerViewList!.companyEmail;
          selectedProjectType = [_comBuyerViewList!.projectName ?? ""];
          selectedPropertyType = [_comBuyerViewList!.propertyType];
          print(_comBuyerViewList!.propertyType);
          print(selectedPropertyType);
          selectedLocation = _comBuyerViewList!.location;
          //  propertyTypeController.text=_comBuyerViewList!.propertyType;
          areaController.text = _comBuyerViewList!.area.toString();
          selectedSource = _comBuyerViewList!.sourceType;
          selectedTransaction = [_comBuyerViewList!.transactionType];
          selectedParkingDetail = _comBuyerViewList!.parking;
          remarkController.text = _comBuyerViewList!.remark;
          //  buildingNameController.text=_comBuyerViewList!.

          iscomviewBuyerLoading = false;
          notifyListeners();
        },
        (error) {
          iscomviewBuyerLoading = false;
          print(error);
          notifyListeners();
          showToast("Server Not Responding");
        },
        path: jsonbody,
      );
    } else {
      iscomviewBuyerLoading = false;

      notifyListeners();
      showToast("Please check internet connection");
    }
  }

  //Get Commerical Buyer
  bool iscomviewLicensorLoading = false;
  ViewCommercialLicensorData? _comLicensorViewList;

  ViewCommercialLicensorData? get comLicensorViewList => _comLicensorViewList;
  Future<void> getCommLicensoreViewData(String id) async {
    // selectedSingleChips="";
    iscomviewLicensorLoading = true;
    notifyListeners();

    var status1 = await ConnectionDetector.checkInternetConnection();

    if (status1) {
      var jsonbody = "/${id}";
      await APIManager().apiRequest(
        routeGlobalKey.currentContext!,
        API.ViewCommercialLicensor,
        (response) {
          ViewCommercialLicensorResponse resp = response;
          print(resp.message);
          _comLicensorViewList = resp.data;

          nameController.text = _comLicensorViewList!.name!;
          dateController.text = _comLicensorViewList!.date!;
          mobile1Controller.text = _comLicensorViewList!.contactNo1!;
          mobile2Controller.text = _comLicensorViewList!.contactNo2!;
          personalemailController.text = _comLicensorViewList!.personalEmail!;
          companyemailController.text = _comLicensorViewList!.companyEmail!;
          selectedPropertyType = [_comLicensorViewList!.propertyType!];
          print(_comLicensorViewList!.propertyType);
          print(selectedPropertyType);
          selectedLocation = _comLicensorViewList!.location;
          buildingNameController.text = _comLicensorViewList!.buildingName!;
          areaController.text = _comLicensorViewList!.area.toString();
          selectedSource = _comLicensorViewList!.sourceType;

          selectedParkingDetail = _comLicensorViewList!.parking;
          remarkController.text = _comLicensorViewList!.remark!;

          iscomviewLicensorLoading = false;
          notifyListeners();
        },
        (error) {
          iscomviewLicensorLoading = false;
          print(error);
          notifyListeners();
          showToast("Server Not Responding");
        },
        path: jsonbody,
      );
    } else {
      iscomviewLicensorLoading = false;

      notifyListeners();
      showToast("Please check internet connection");
    }
  }

  //Get Commerical Licensee
  bool iscomviewLicenseeLoading = false;
  ViewCommercialLicenseeData? _comLicenseeViewList;

  ViewCommercialLicenseeData? get comLicenseeViewList => _comLicenseeViewList;
  Future<void> getCommLicenseeViewData(String id) async {
    // selectedSingleChips="";
    iscomviewLicenseeLoading = true;
    notifyListeners();

    var status1 = await ConnectionDetector.checkInternetConnection();

    if (status1) {
      var jsonbody = "/${id}";
      await APIManager().apiRequest(
        routeGlobalKey.currentContext!,
        API.ViewCommercialLicensee,
        (response) {
          ViewCommercialLicenseeResponse resp = response;
          print(resp.message);
          _comLicenseeViewList = resp.data;

          nameController.text = _comLicenseeViewList!.name!;
          dateController.text = _comLicenseeViewList!.date!;
          mobile1Controller.text = _comLicenseeViewList!.contactNo1!;
          mobile2Controller.text = _comLicenseeViewList!.contactNo2!;
          personalemailController.text = _comLicenseeViewList!.personalEmail!;
          companyemailController.text = _comLicenseeViewList!.companyEmail!;
          selectedPropertyType = [_comLicenseeViewList!.propertyType!];
          print(_comLicenseeViewList!.propertyType);
          print(selectedPropertyType);
          selectedLocation = _comLicenseeViewList!.location;
          selectedProjectType = [_comLicenseeViewList!.projectName ?? ""];
          // buildingNameController.text = _comLicenseeViewList!.buildingName!;
          areaController.text = _comLicenseeViewList!.area.toString();
          selectedSource = _comLicenseeViewList!.sourceType;

          selectedParkingDetail = _comLicenseeViewList!.parking;
          remarkController.text = _comLicenseeViewList!.remark!;

          iscomviewLicenseeLoading = false;
          notifyListeners();
        },
        (error) {
          iscomviewLicenseeLoading = false;
          print(error);
          notifyListeners();
          showToast("Server Not Responding");
        },
        path: jsonbody,
      );
    } else {
      iscomviewLicenseeLoading = false;

      notifyListeners();
      showToast("Please check internet connection");
    }
  }

  //Get Commerical Seller
  bool iscomviewSellerLoading = false;
  CommercialSellerData? _comSellerViewList;

  CommercialSellerData? get comSellerViewList => _comSellerViewList;
  Future<void> getCommsSellerViewData(String id) async {
    // selectedSingleChips="";
    iscomviewSellerLoading = true;
    notifyListeners();

    var status1 = await ConnectionDetector.checkInternetConnection();

    if (status1) {
      var jsonbody = "/${id}";
      await APIManager().apiRequest(
        routeGlobalKey.currentContext!,
        API.THCCommercialSellerView,
        (response) {
          THCCommercialSellerViewResponse resp = response;
          print(resp.message);
          _comSellerViewList = resp.data;

          nameController.text = _comSellerViewList!.name ?? "";
          dateController.text = _comSellerViewList!.date ?? "";
          mobile1Controller.text = _comSellerViewList!.contactNo1 ?? "";
          mobile2Controller.text = _comSellerViewList!.contactNo2 ?? "";
          personalemailController.text =
              _comSellerViewList!.personalEmail ?? "";
          companyemailController.text = _comSellerViewList!.companyEmail ?? "";
          selectedPropertyType = [_comSellerViewList!.propertyType ?? ""];

          selectedLocation = _comSellerViewList!.location ?? "";

          buildingNameController.text = _comSellerViewList!.buildingName ?? "";
          areaController.text = _comSellerViewList!.area.toString() ?? "";
          selectedSource = _comSellerViewList!.sourceType ?? "";
          priceController.text = _comSellerViewList!.price ?? "";
          unitNoController.text = _comSellerViewList!.unitNo.toString() ?? "";

          selectedParkingDetail = _comSellerViewList!.parking ?? "";
          remarkController.text = _comSellerViewList!.remark ?? "";

          iscomviewSellerLoading = false;
          notifyListeners();
        },
        (error) {
          iscomviewSellerLoading = false;
          print(error);
          notifyListeners();
          showToast("Server Not Responding");
        },
        path: jsonbody,
      );
    } else {
      iscomviewSellerLoading = false;

      notifyListeners();
      showToast("Please check internet connection");
    }
  }

  //Get Residential Licensor
  bool isresLicensorLoading = false;
  ResidentialLicensorData? _resLicensorViewList;

  ResidentialLicensorData? get resLicensorViewList => _resLicensorViewList;
  Future<void> getResLicensorViewData(String id) async {
    // selectedSingleChips="";
    iscomviewSellerLoading = true;
    notifyListeners();

    var status1 = await ConnectionDetector.checkInternetConnection();

    if (status1) {
      var jsonbody = "/${id}";
      await APIManager().apiRequest(
        routeGlobalKey.currentContext!,
        API.ResidentialLicensorViewUser,
        (response) {
          ResidentialLicensorViewUserResponse resp = response;
          print(resp.message);
          _resLicensorViewList = resp.data;

          nameController.text = _resLicensorViewList!.name ?? "";
          dateController.text = _resLicensorViewList!.date ?? "";
          mobile1Controller.text = _resLicensorViewList!.mobileNo1 ?? "";
          mobile2Controller.text = _resLicensorViewList!.mobileNo2 ?? "";
          personalemailController.text =
              _resLicensorViewList!.personalEmail ?? "";
          companyemailController.text =
              _resLicensorViewList!.companyEmail ?? "";
          selectedPropertyType = [_resLicensorViewList!.type ?? ""];

          selectedLocation = _resLicensorViewList!.location ?? "";

          buildingNameController.text =
              _resLicensorViewList!.buildingName ?? "";
          areaController.text = _resLicensorViewList!.area.toString() ?? "";
          selectedSource = _resLicensorViewList!.sourceType ?? "";
          flatNoController.text = _resLicensorViewList!.flatNo ?? "";
          selectedParkingDetail = _resLicensorViewList!.parking ?? "";
          remarkController.text = _resLicensorViewList!.remarks ?? "";
          selectedFurnishType = [_resLicensorViewList!.furnishType ?? ""];
          isresLicensorLoading = false;
          notifyListeners();
        },
        (error) {
          isresLicensorLoading = false;
          print(error);
          notifyListeners();
          showToast("Server Not Responding");
        },
        path: jsonbody,
      );
    } else {
      isresLicensorLoading = false;

      notifyListeners();
      showToast("Please check internet connection");
    }
  }

  //Get Residential Licensee
  bool isresLicenseeLoading = false;
  THCResidentialLicenseeData? _resLicenseeViewList;

  THCResidentialLicenseeData? get resLicenseeViewList => _resLicenseeViewList;
  Future<void> getResLicenseeViewData(String id) async {
    // selectedSingleChips="";
    isresLicenseeLoading = true;
    notifyListeners();

    var status1 = await ConnectionDetector.checkInternetConnection();

    if (status1) {
      var jsonbody = "/${id}";
      await APIManager().apiRequest(
        routeGlobalKey.currentContext!,
        API.THCResidentialLicenseeGetById,
        (response) {
          THCResidentialLicenseeGetByIdResponse resp = response;
          print(resp.message);
          _resLicenseeViewList = resp.data;

          nameController.text = _resLicenseeViewList!.name ?? "";
          dateController.text = _resLicenseeViewList!.date ?? "";
          mobile1Controller.text = _resLicenseeViewList!.mobileNo1 ?? "";
          mobile2Controller.text = _resLicenseeViewList!.mobileNo2 ?? "";
          personalemailController.text =
              _resLicenseeViewList!.personalEmail ?? "";
          companyemailController.text =
              _resLicenseeViewList!.companyEmail ?? "";
          selectedPropertyType = [_resLicenseeViewList!.type ?? ""];

          selectedProjectType = [_resLicenseeViewList!.projectName ?? ""];
          selectedLocation = _resLicenseeViewList!.location ?? "";

          areaController.text = _resLicenseeViewList!.area.toString() ?? "";
          selectedSource = _resLicenseeViewList!.sourceType ?? "";

          selectedParkingDetail = _resLicenseeViewList!.parking ?? "";
          remarkController.text = _resLicenseeViewList!.remarks ?? "";

          isresLicenseeLoading = false;
          notifyListeners();
        },
        (error) {
          isresLicenseeLoading = false;
          print(error);
          notifyListeners();
          showToast("Server Not Responding");
        },
        path: jsonbody,
      );
    } else {
      isresLicenseeLoading = false;

      notifyListeners();
      showToast("Please check internet connection");
    }
  }

  //Get Residential Seller
  bool isresSellerLoading = false;
  ResidentialSellerData? _resSellerViewList;

  ResidentialSellerData? get resSellerViewList => _resSellerViewList;
  Future<void> getResSellerViewData(String id) async {
    // selectedSingleChips="";
    isresSellerLoading = true;
    notifyListeners();

    var status1 = await ConnectionDetector.checkInternetConnection();

    if (status1) {
      var jsonbody = "/${id}";
      await APIManager().apiRequest(
        routeGlobalKey.currentContext!,
        API.ResidentialSellerViewUser,
        (response) {
          ResidentialSellerViewUserResponse resp = response;
          print(resp.message);
          _resSellerViewList = resp.data;

          nameController.text = _resSellerViewList!.name ?? "";
          dateController.text = _resSellerViewList!.date ?? "";
          mobile1Controller.text = _resSellerViewList!.mobileNo1 ?? "";
          mobile2Controller.text = _resSellerViewList!.mobileNo2 ?? "";
          personalemailController.text =
              _resSellerViewList!.personalEmail ?? "";
          companyemailController.text = _resSellerViewList!.companyEmail ?? "";
          buildingNameController.text = _resSellerViewList!.buildingName ?? "";
          selectedPropertyType = [_resSellerViewList!.type ?? ""];

          selectedLocation = _resSellerViewList!.location ?? "";
          aptNoController.text = _resSellerViewList!.aptNo ?? "";

          areaController.text = _resSellerViewList!.area.toString() ?? "";
          selectedSource = _resSellerViewList!.sourceType ?? "";

          selectedParkingDetail = _resSellerViewList!.parking ?? "";
          remarkController.text = _resSellerViewList!.remarks ?? "";

          isresSellerLoading = false;
          notifyListeners();
        },
        (error) {
          isresSellerLoading = false;
          print(error);
          notifyListeners();
          showToast("Server Not Responding");
        },
        path: jsonbody,
      );
    } else {
      isresSellerLoading = false;

      notifyListeners();
      showToast("Please check internet connection");
    }
  }

  //Get Residential Buyer
  bool isresBuyerLoading = false;
  ResidentialBuyerData? _resBuyerViewList;

  ResidentialBuyerData? get resBuyerViewList => _resBuyerViewList;
  Future<void> getResBuyerViewData(String id) async {
    // selectedSingleChips="";
    isresBuyerLoading = true;
    notifyListeners();

    var status1 = await ConnectionDetector.checkInternetConnection();

    if (status1) {
      var jsonbody = "/${id}";
      await APIManager().apiRequest(
        routeGlobalKey.currentContext!,
        API.ResidentialBuyerViewUser,
        (response) {
          ResidentialBuyerViewUserResponse resp = response;
          print(resp.message);
          _resBuyerViewList = resp.data;

          nameController.text = _resBuyerViewList!.name ?? "";
          dateController.text = _resBuyerViewList!.date ?? "";
          mobile1Controller.text = _resBuyerViewList!.mobileNo1 ?? "";
          mobile2Controller.text = _resBuyerViewList!.mobileNo2 ?? "";
          personalemailController.text = _resBuyerViewList!.personalEmail ?? "";
          companyemailController.text = _resBuyerViewList!.companyEmail ?? "";
          selectedPropertyType = [_resBuyerViewList!.type ?? ""];

          selectedLocation = _resBuyerViewList!.location ?? "";
          selectedProjectType = [_resBuyerViewList!.projectName ?? ""];

          areaController.text = _resBuyerViewList!.area.toString() ?? "";
          selectedSource = _resBuyerViewList!.sourceType ?? "";
          selectedTransaction = [_resBuyerViewList!.transactionType ?? ""];
          selectedParkingDetail = _resBuyerViewList!.parking ?? "";
          remarkController.text = _resBuyerViewList!.remarks ?? "";

          isresBuyerLoading = false;
          notifyListeners();
        },
        (error) {
          isresBuyerLoading = false;
          print(error);
          notifyListeners();
          showToast("Server Not Responding");
        },
        path: jsonbody,
      );
    } else {
      isresBuyerLoading = false;

      notifyListeners();
      showToast("Please check internet connection");
    }
  }

  bool isLocationDropListLoading = false;

  List<LocationData>? _locationDropList;
  List<LocationData>? get locationDropList => _locationDropList;

  Future<void> getLocationDropDownListAPI() async {
    isLocationDropListLoading = true;
    notifyListeners();

    bool status = await ConnectionDetector.checkInternetConnection();
    if (!status) {
      showToast("Please check internet connection");
      isLocationDropListLoading = false;
      notifyListeners();
      return;
    }

    await APIManager().apiRequest(
      routeGlobalKey.currentContext!,
      API.GetLocationNameDropdownList,
      (response) {
        GetLocationNameDropdownListResponse resp = response;
        print("GetLocationNameDropdownListResponse: ${resp.data?.length ?? 0}");

        _locationDropList = resp.data ?? [];
        isLocationDropListLoading = false;
        notifyListeners();
      },
      (error) {
        isLocationDropListLoading = false;
        showToast("Server Not Responding");
        notifyListeners();
      },
      path: "",
    );
  }

  bool isProjectLoading = false;

  List<ProjectData>? _projectDropList;
  List<ProjectData>? get projectDropList => _projectDropList;

  Future<void> getResProjectDropDownListAPI() async {
    isProjectLoading = true;
    notifyListeners();

    bool status = await ConnectionDetector.checkInternetConnection();
    if (!status) {
      showToast("Please check internet connection");
      isProjectLoading = false;
      notifyListeners();
      return;
    }

    await APIManager().apiRequest(
      routeGlobalKey.currentContext!,
      API.GetProjectResidentialNameDropdownList,
      (response) {
        _projectDropList = [];
        ProjectNameResponse resp = response;
        print("GetLocationNameDropdownListResponse: ${resp.data?.length ?? 0}");

        _projectDropList = resp.data ?? [];
        isProjectLoading = false;
        notifyListeners();
      },
      (error) {
        isProjectLoading = false;
        showToast("Server Not Responding");
        notifyListeners();
      },
      path: "",
    );
  }

  Future<void> getComProjectDropDownListAPI() async {
    isProjectLoading = true;
    notifyListeners();

    bool status = await ConnectionDetector.checkInternetConnection();
    if (!status) {
      showToast("Please check internet connection");
      isProjectLoading = false;
      notifyListeners();
      return;
    }

    await APIManager().apiRequest(
      routeGlobalKey.currentContext!,
      API.GetProjectCommercialNameDropdownList,
      (response) {
        _projectDropList = [];
        ProjectNameResponse resp = response;
        print("GetLocationNameDropdownListResponse: ${resp.data?.length ?? 0}");

        _projectDropList = resp.data ?? [];
        isProjectLoading = false;
        notifyListeners();
      },
      (error) {
        isProjectLoading = false;
        showToast("Server Not Responding");
        notifyListeners();
      },
      path: "",
    );
  }
}
