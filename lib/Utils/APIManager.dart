import 'dart:convert';

import 'package:flutter/material.dart';

import 'package:http/http.dart' as http;

import 'package:thakker_housing/Utils/AppEror.dart';
import 'package:thakker_housing/Utils/ShowDialog.dart';

import 'package:thakker_housing/model/AddCommercialBuyerResponse.dart';
import 'package:thakker_housing/model/AddCommercialLicenseeResponse.dart';
import 'package:thakker_housing/model/GetCommercialLicenseeListResponse.dart';
import 'package:thakker_housing/model/GetCommercialLicensorListResponse.dart';
import 'package:thakker_housing/model/GetCommercialSellerListResponse.dart';
import 'package:thakker_housing/model/GetCommericalBuyrerResponse.dart';
import 'package:thakker_housing/model/GetDashboardCount.dart';
import 'package:thakker_housing/model/GetLocationNameDropdownListResponse.dart';
import 'package:thakker_housing/model/GetLocationNameListResponse.dart';
import 'package:thakker_housing/model/GetRoleListResponse.dart';
import 'package:thakker_housing/model/GetRolesNameDropdownListResponse.dart';
import 'package:thakker_housing/model/ResProjectNameResponse.dart';
import 'package:thakker_housing/model/ResidentialBuyerGetUserListResponse.dart';
import 'package:thakker_housing/model/ResidentialBuyerViewUserResponse.dart';
import 'package:thakker_housing/model/ResidentialLicenseeGetUserListResponse.dart';
import 'package:thakker_housing/model/ResidentialLicensorGetUserListResponse.dart';
import 'package:thakker_housing/model/ResidentialLicensorViewUserResponse.dart';
import 'package:thakker_housing/model/ResidentialSellerGetUserListResponse.dart';
import 'package:thakker_housing/model/ResidentialSellerViewUserResponse.dart';
import 'package:thakker_housing/model/RoleMasterStatusChange.dart';
import 'package:thakker_housing/model/THCCommercialBuyerViewResponse.dart';
import 'package:thakker_housing/model/THCCommercialSellerViewResponse.dart';
import 'package:thakker_housing/model/THCResidentialLicenseeGetByIdResponse.dart';
import 'package:thakker_housing/model/UserResponseModel.dart';
import 'package:thakker_housing/model/ViewCommercialLicenseeResponse.dart';
import 'package:thakker_housing/model/ViewCommercialLicensorResponse.dart';
import 'package:thakker_housing/model/ViewLocationNameResponse.dart';
import 'package:thakker_housing/model/ViewRolesNameResponse.dart';

enum API {
  login,
  GetDashboardCount,
  GetRolesList,

//GetList
  THCCommercialBuyerGetAll,
  GetCommercialLicenseeList,
 
  GetCommercialLicensorList,

  THCCommercialBuyerView,
  ViewCommercialLicensee,
  ViewCommercialLicensor,
  THCCommercialSellerView,

//View

  ResidentialBuyerGetUserList,
  ResidentialLicensorGetUserList,
  THCResidentialLicenseeGetAll,
  ResidentialSellerGetUserList,

  ResidentialBuyerViewUser,
  THCResidentialLicenseeGetById,
  ResidentialLicensorViewUser,
  ResidentialSellerViewUser,

  ViewRolesName,
  GetRolesNameDropdownList,

  ViewLocationName,
  GetLocationNameDropdownList,

//Location
  GetLocationNameList,

  GetProjectResidentialNameDropdownList,
  GetProjectCommercialNameDropdownList,
  RoleMasterStatusChange,

//Add
  THCCommercialSellerGetAll,

  AddCommercialLicensee,
  AddCommercialLicensor,
  THCCommercialSellerAdd,
   THCCommercialBuyerAdd,
  
}

enum HTTPMethod { GET, POST, PUT, DELETE }

typedef successCallback = void Function(dynamic response);
typedef progressCallback = void Function(int progress);
typedef failureCallback = void Function(AppError error);

class APIManager {
  static Duration? timeout;
  static String? token;
  static String? baseURL;
  static String? apiVersion;
  var taskId;

  APIManager._privateConstructor();
  static final APIManager _instance = APIManager._privateConstructor();

  factory APIManager() {
    return _instance;
  }

  var url;
  void loadConfiguration(String configString) {
    Map config = jsonDecode(configString);
    var env = config['environment'];
    baseURL = config[env]['hostUrl'];
    apiVersion = config['version'];
    timeout = Duration(seconds: config[env]['timeout']);
    print('load config' + configString);
  }

  void setToken(String value) {
    token = value;
  }

  String apiBaseURL() {
    return baseURL!;
  }

  Future<String> apiEndPoint(API api) async {
    var apiPathString = "";

    switch (api) {
      case API.login:
        apiPathString = "api/THCLogin/login";
        break;
      case API.GetDashboardCount:
        apiPathString = "GetDashboardCount";
        break;
      case API.THCCommercialBuyerGetAll:
        apiPathString = "api/THCCommercialBuyer/THCCommercialBuyerGetAll";
        break;
      case API.THCCommercialBuyerAdd:
        apiPathString = "api/THCCommercialBuyer/THCCommercialBuyerAdd";
        break;
      case API.GetCommercialLicenseeList:
        apiPathString = "api/THCCommercialLicensee/GetCommercialLicenseeList";
        break;
      case API.GetCommercialLicensorList:
        apiPathString = "api/THCCommercialLicensor/GetCommercialLicensorList";
        break;
      case API.THCCommercialSellerGetAll:
        apiPathString = "api/THCCommercialSeller/THCCommercialSellerGetAll";
        break;
      case API.ResidentialBuyerGetUserList:
        apiPathString = "api/THCResidentialBuyer/ResidentialBuyerGetUserList";
        break;
      case API.ResidentialLicensorGetUserList:
        apiPathString =
            "api/THCResidentialLicensor/ResidentialLicensorGetUserList";
        break;
      case API.THCResidentialLicenseeGetAll:
        apiPathString =
            "api/THCResidentialLicensee/THCResidentialLicenseeGetAll";
        break;
      case API.ResidentialSellerGetUserList:
        apiPathString = "api/THCResidentialSeller/ResidentialSellerGetUserList";
        break;
      case API.GetRolesList:
        apiPathString = "api/THCRoleMaster/GetRolesList";
        break;
      case API.THCCommercialBuyerView:
        apiPathString = "THCCommercialBuyerView";
        break;

      case API.ViewCommercialLicensee:
        apiPathString = "api/THCCommercialLicensee/ViewCommercialLicensee";
        break;
      case API.ViewCommercialLicensor:
        apiPathString = "ViewCommercialLicensor";
        break;
      case API.THCCommercialSellerView:
        apiPathString = "api/THCCommercialSeller/THCCommercialSellerView";
        break;
      case API.ResidentialBuyerViewUser:
        apiPathString = "api/THCResidentialBuyer/ResidentialBuyerViewUser";
        break;
      case API.THCResidentialLicenseeGetById:
        apiPathString = "THCResidentialLicenseeGetById";
        break;
      case API.ResidentialLicensorViewUser:
        apiPathString = "ResidentialLicensorViewUser";
        break;
      case API.ResidentialSellerViewUser:
        apiPathString = "ResidentialSellerViewUser";
        break;
      case API.ViewRolesName:
        apiPathString = "api/THCRoleMaster/ViewRolesName";
        break;
      case API.GetRolesNameDropdownList:
        apiPathString = "api/THCRoleMaster/GetRolesNameDropdownList";
        break;
      case API.GetLocationNameList:
        apiPathString = "api/THCLocationMaster/GetLocationNameList";
        break;
      case API.ViewLocationName:
        apiPathString = "ViewLocationName";
        break;
      case API.GetLocationNameDropdownList:
        apiPathString = "api/THCLocationMaster/GetLocationNameDropdownList";
        break;
      // case API.ViewRolesName:
      //   apiPathString = "api/THCRoleMaster/ViewRolesName";
      // break;

      case API.GetProjectCommercialNameDropdownList:
        apiPathString =
            "api/THCProjectMaster/GetProjectCommercialNameDropdownList";
        break;
      case API.GetProjectResidentialNameDropdownList:
        apiPathString =
            "api/THCProjectMaster/GetProjectResidentialNameDropdownList";
        break;

      case API.AddCommercialLicensee:
        apiPathString = "api/THCCommercialLicensee/AddCommercialLicensee";
        break;
      case API.AddCommercialLicensor:
        apiPathString = "api/THCCommercialLicensor/AddCommercialLicensor";
        break;
      case API.THCCommercialSellerAdd:
        apiPathString = "api/THCCommercialSeller/THCCommercialSellerAdd";
        break;

      default:
        apiPathString = "/Login";
    }
    print(apiBaseURL());

    return this.apiBaseURL() + apiPathString;
  }

  HTTPMethod apiHTTPMethod(API api) {
    HTTPMethod method;
    switch (api) {
      case API.THCCommercialBuyerGetAll:
      case API.GetDashboardCount:
      case API.GetCommercialLicenseeList:
      case API.GetCommercialLicensorList:
      case API.THCCommercialSellerGetAll:
      case API.ResidentialBuyerGetUserList:
      case API.ResidentialLicensorGetUserList:
      case API.THCResidentialLicenseeGetAll:
      case API.ResidentialSellerGetUserList:
      case API.GetRolesList:
      case API.THCCommercialBuyerView:
      case API.ViewCommercialLicensee:
      case API.ViewCommercialLicensor:
      case API.THCCommercialSellerView:
      case API.ResidentialBuyerViewUser:
      case API.THCResidentialLicenseeGetById:
      case API.ResidentialLicensorViewUser:
      case API.ResidentialSellerViewUser:
      case API.ViewRolesName:
      case API.GetRolesNameDropdownList:
      case API.GetLocationNameList:
      case API.ViewLocationName:
      case API.GetLocationNameDropdownList:
      case API.GetProjectCommercialNameDropdownList:
      case API.GetProjectResidentialNameDropdownList:
        method = HTTPMethod.GET;
        break;

      default:
        method = HTTPMethod.POST;
    }
    return method;
  }

  String classNameForAPI(API api) {
    String className;
    switch (api) {
      case API.login:
        className = "UserResponseModel";
        break;

      case API.GetDashboardCount:
        className = "GetDashboardCount";
        break;
      case API.THCCommercialBuyerGetAll:
        className = "GetCommericalBuyrerResponse";
        break;
      
        
      case API.GetCommercialLicenseeList:
        className = "GetCommercialLicenseeListResponse";
        break;
      case API.GetCommercialLicensorList:
        className = "GetCommercialLicensorListResponse";
        break;
      case API.THCCommercialSellerGetAll:
        className = "GetCommercialSellorListResponse";
        break;
      case API.ResidentialBuyerGetUserList:
        className = "ResidentialBuyerGetUserListResponse";
        break;

      case API.ResidentialLicensorGetUserList:
        className = "ResidentialLicensorGetUserListResponse";
        break;

      case API.THCResidentialLicenseeGetAll:
        className = "ResidentialLicenseeGetUserListResponse";
        break;
      case API.ResidentialSellerGetUserList:
        className = "ResidentialSellerGetUserListResponse";
        break;

      case API.GetRolesList:
        className = "GetRolesList";
        break;
      case API.THCCommercialBuyerView:
        className = "THCCommercialBuyerViewResponse";
        break;
      case API.ViewCommercialLicensee:
        className = "ViewCommercialLicenseeResponse";
        break;
      case API.ViewCommercialLicensor:
        className = "ViewCommercialLicensorResponse";
        break;
      case API.THCCommercialSellerView:
        className = "THCCommercialSellerViewResponse";
        break;
      case API.ResidentialBuyerViewUser:
        className = "ResidentialBuyerViewUserResponse";
        break;

      case API.THCResidentialLicenseeGetById:
        className = "THCResidentialLicenseeGetByIdResponse";
        break;
      case API.ResidentialLicensorViewUser:
        className = "ResidentialLicensorViewUserResponse";
        break;
      case API.ResidentialSellerViewUser:
        className = "ResidentialSellerViewUserResponse";
        break;
      case API.ViewRolesName:
        className = "ViewRolesNameResponse";
        break;
      case API.GetRolesNameDropdownList:
        className = "GetRolesNameDropdownListResponse";
        break;
      case API.GetLocationNameList:
        className = "GetLocationNameListResponse";
        break;
      case API.ViewLocationName:
        className = "ViewLocationNameResponse";
        break;
      case API.GetLocationNameDropdownList:
        className = "GetLocationNameDropdownListResponse";
        break;

      case API.GetProjectCommercialNameDropdownList:
      case API.GetProjectResidentialNameDropdownList:
        className = "ProjectNameResponse";
        break;
      case API.RoleMasterStatusChange:
        className = "RoleMasterStatusChangeResponse";
        break;

      case API.AddCommercialLicensee:
      case API.AddCommercialLicensor:
      case API.THCCommercialSellerAdd:
      case API.THCCommercialBuyerAdd:
      
        className = "AddCommercialLicenseeResponse";
        break;
        
      default:
        className = 'CommonResponse';
    }
    return className;
  }

  dynamic parseResponse(String className, var json) {
    dynamic responseObj;

    if (className == 'UserResponseModel') {
      responseObj = UserResponseModel.fromJson(json);
    }
    if (className == 'GetDashboardCount') {
      responseObj = DashboardCountModel.fromJson(json);
    }
    if (className == 'GetCommericalBuyrerResponse') {
      responseObj = GetCommercialBuyerResponse.fromJson(json);
    }
    if (className == 'AddCommercialBuyerResponse') {
      responseObj = AddCommercialBuyerResponse.fromJson(json);
    }
    if (className == 'GetCommercialLicenseeListResponse') {
      responseObj = GetCommercialLicenseeListResponse.fromJson(json);
    }
    if (className == 'GetCommercialLicensorListResponse') {
      responseObj = GetCommercialLicensorListResponse.fromJson(json);
    }
    if (className == 'GetCommercialSellorListResponse') {
      responseObj = GetCommercialSellerListResponse.fromJson(json);
    }
    if (className == 'ResidentialBuyerGetUserListResponse') {
      responseObj = ResidentialBuyerGetUserListResponse.fromJson(json);
    }
    if (className == 'ResidentialLicensorGetUserListResponse') {
      responseObj = ResidentialLicensorListResponse.fromJson(json);
    }
    if (className == 'ResidentialLicenseeGetUserListResponse') {
      responseObj = ResidentialLicenseeGetUserListResponse.fromJson(json);
    }
    if (className == 'ResidentialSellerGetUserListResponse') {
      responseObj = ResidentialSellerGetUserListResponse.fromJson(json);
    }
    if (className == 'GetRolesList') {
      responseObj = GetRoleListResponse.fromJson(json);
    }
    if (className == 'THCCommercialBuyerViewResponse') {
      responseObj = THCCommercialBuyerViewResponse.fromJson(json);
    }
    if (className == 'ViewCommercialLicenseeResponse') {
      responseObj = ViewCommercialLicenseeResponse.fromJson(json);
    }
    if (className == 'ViewCommercialLicensorResponse') {
      responseObj = ViewCommercialLicensorResponse.fromJson(json);
    }
    if (className == 'THCCommercialSellerViewResponse') {
      responseObj = THCCommercialSellerViewResponse.fromJson(json);
    }
    if (className == 'ResidentialBuyerViewUserResponse') {
      responseObj = ResidentialBuyerViewUserResponse.fromJson(json);
    }

    if (className == 'THCResidentialLicenseeGetByIdResponse') {
      responseObj = THCResidentialLicenseeGetByIdResponse.fromJson(json);
    }
    if (className == 'ResidentialLicensorViewUserResponse') {
      responseObj = ResidentialLicensorViewUserResponse.fromJson(json);
    }
    if (className == 'ResidentialSellerViewUserResponse') {
      responseObj = ResidentialSellerViewUserResponse.fromJson(json);
    }
    if (className == 'ViewRolesNameResponse') {
      responseObj = ViewRolesNameResponse.fromJson(json);
    }
    if (className == 'GetRolesNameDropdownListResponse') {
      responseObj = GetRolesNameDropdownListResponse.fromJson(json);
    }
    if (className == 'GetLocationNameListResponse') {
      responseObj = GetLocationNameListResponse.fromJson(json);
    }
    if (className == 'ViewLocationNameResponse') {
      responseObj = ViewLocationNameResponse.fromJson(json);
    }
    if (className == 'GetLocationNameDropdownListResponse') {
      responseObj = GetLocationNameDropdownListResponse.fromJson(json);
    }
    if (className == 'ViewRolesNameResponse') {
      responseObj = ViewRolesNameResponse.fromJson(json);
    }
    if (className == 'ProjectNameResponse') {
      responseObj = ProjectNameResponse.fromJson(json);
    }
    if (className == 'RoleMasterStatusChangeResponse') {
      responseObj = RoleMasterStatusChangeResponse.fromJson(json);
    }
    if (className == 'AddCommercialLicenseeResponse') {
      responseObj = AddCommercialLicenseeResponse.fromJson(json);
    }

    return responseObj;
  }

  Future<void> apiRequest(BuildContext context, API api,
      successCallback onSuccess, failureCallback onFailure,
      {dynamic parameter,
      dynamic params,
      dynamic path,
      dynamic jsonval}) async {
    var jsonResponse;
    http.Response? response;
    Map<String, String> headers = {};
    String? token = "";
    print("token: ${token}");
    print("token: coming");
    // var body = (parameter != null ? json.encode(parameter) : jsonval);
    // String body = json.encode(jsonval);
    var body = jsonval is String ? jsonval : json.encode(jsonval);
    print("body");
    print("bodu" + body);
    url = await this.apiEndPoint(api);
    if (path != null) {
      url = url + path;
      print(url);
    }

    if (token != null && token.isNotEmpty) {
      headers = {
        "Accept": 'application/json',
        "Content-Type": "application/json",
        "x-api-key": "IjMgJzUSIikuLi1yYAFiMTMuKyQiNWQfZ2s0MiQzeHl2YGAyN",
        "Authorization": "Bearer ${token}"
      };
      print("header is $headers");
    } else {
      headers = {
        "Accept": 'application/json',
        // "x-api-key": "IjMgJzUSIikuLi1yYAFiMTMuKyQiNWQfZ2s0MiQzeHl2YGAyN",
        "Content-Type": "application/json",
      };
      // }
    }
    print('URL is $url');

    print("body is $body");

    print("header is $headers");

    try {
      if (this.apiHTTPMethod(api) == HTTPMethod.POST) {
        response =
            await http.post(Uri.parse(url), body: body, headers: headers);
        // .timeout(timeout!);
        print(response.body);
      } else if (this.apiHTTPMethod(api) == HTTPMethod.GET) {
        //   print(url);
        response =
            await http.get(Uri.parse(url), headers: headers).timeout(timeout!);
        // log('response of get');
        //print(response.body);
      } else if (this.apiHTTPMethod(api) == HTTPMethod.PUT) {
        print('body is -' + body);
        response = await http
            .put(
              Uri.parse(url),
              body: body,
              headers: headers,
            )
            .timeout(timeout!);
      } else if (this.apiHTTPMethod(api) == HTTPMethod.DELETE) {
        response = await http
            .delete(Uri.parse(url), headers: headers)
            .timeout(timeout!);
      }

      //TODO : Handle 201 status code as well
      print('API is ${api}');
      print('Resp is ${response!.statusCode}');

      if (response.statusCode == 200) {
        //logout appi response is not json

        jsonResponse = json.decode(response.body);

        onSuccess(this.parseResponse(this.classNameForAPI(api), jsonResponse));
      } else if (response.statusCode == 401) {
        unAthorizedTokenErrorDialog(context,
            message: "Session expired. Please login again.");
      } else {
        var appError = this.parseError(response);

        onFailure(appError);
      }
    } catch (error) {
      // executed for errors of all types other than Exception
      var appError = FetchDataError(error.toString());
      // FLog.error(
      //     text:
      //         'Time : ${Utility().calculateTime(startTime)} Caller : ${programInfo.callerFunctionName} Error : ${appError.toString()}');
      onFailure(appError);
    }
  }

  dynamic parseUploadError(String response, int statusCode) {
    var jsonResponse;
    var message;
    if (response != null && response.length > 0) {
      jsonResponse = json.decode(response);
      if (jsonResponse != null && jsonResponse["status_Message"] != null) {
        message = jsonResponse["status_Message"];
      } else {
        message = response;
      }
    }

    switch (statusCode) {
      case 400:
        return BadRequestError(message);
      case 401:
      case 403:
        return UnauthorisedError(message);
      case 500:
        return showToast("server Error");
      default:
        return FetchDataError(
            'Error occured while Communication with Server with StatusCode : ${statusCode}');
    }
  }

  dynamic parseError(http.Response response) {
    var jsonResponse;
    var message;

    if (response.body != null && response.body.toString().length > 0) {
      jsonResponse = json.decode(response.body);
      if (jsonResponse != null && jsonResponse["desc"] != null) {
        message = jsonResponse["desc"];
      } else {
        message = response.body.toString();
      }
    }

    switch (response.statusCode) {
      case 400:
        return BadRequestError(message);
      case 200:
        return MessageError(message);
      case 401:
      case 403:
        return UnauthorisedError(message);
      case 500:
      default:
        return FetchDataError(
            'Error occured while Communication with Server with StatusCode : ${response.statusCode}');
    }
  }
}
