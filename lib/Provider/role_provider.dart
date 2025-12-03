
import 'package:flutter/material.dart';
import 'package:thakker_housing/Utils/APIManager.dart';
import 'package:thakker_housing/Utils/ShowDialog.dart';
import 'package:thakker_housing/Utils/internetConnection.dart';
import 'package:thakker_housing/main.dart';
import 'package:thakker_housing/model/GetRoleListResponse.dart';
import 'package:thakker_housing/model/GetRolesNameDropdownListResponse.dart';
import 'package:thakker_housing/model/RoleMasterStatusChange.dart';
import 'package:thakker_housing/model/ViewRolesNameResponse.dart' as viewRole;

class RoleProvider extends ChangeNotifier {
  TextEditingController roleNameController = TextEditingController();
 TextEditingController nameController = TextEditingController();
  
  TextEditingController mobile1Controller = TextEditingController();
  TextEditingController mobile2Controller = TextEditingController();
  TextEditingController personalemailController = TextEditingController();
   String? _selectedRole;
   String? get selectedRole => _selectedRole;

  set selectedRole(String? val) {
    _selectedRole = val;
    notifyListeners();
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
  
  bool isRoleListLoading = false;
  bool isRoleViewLoading = false;

  List<RoleData>? _roleList;
  List<RoleData>? get roleList => _roleList;

  /// Fetch all roles
  Future<void> getRoleListAPI() async {
    isRoleListLoading = true;
    notifyListeners();

    bool status = await ConnectionDetector.checkInternetConnection();
    if (!status) {
      showToast("Please check internet connection");
      isRoleListLoading = false;
      notifyListeners();
      return;
    }

    await APIManager().apiRequest(
      routeGlobalKey.currentContext!,
      API.GetRolesList,
      (response) {
        GetRoleListResponse resp = response;
        print("GetRoleListResponse: ${resp.data?.length ?? 0}");

        _roleList = resp.data ?? [];
        isRoleListLoading = false;
        notifyListeners();
      },
      (error) {
        isRoleListLoading = false;
        showToast("Server Not Responding");
        notifyListeners();
      },
      path: "",
    );
  }

  /// Fetch specific role details (for editing)
  Future<void> getRoleViewData(String id) async {
    isRoleViewLoading = true;
    notifyListeners();

    bool status = await ConnectionDetector.checkInternetConnection();
    if (!status) {
      showToast("Please check internet connection");
      isRoleViewLoading = false;
      notifyListeners();
      return;
    }

    await APIManager().apiRequest(
      routeGlobalKey.currentContext!,
      API.ViewRolesName,
      (response) {
        viewRole.ViewRolesNameResponse resp = response;

        print("View Role Message: ${resp.message}");
        print("View Role Data: ${resp.data}");

        // ✅ Create new controller instance so UI updates properly
        roleNameController = TextEditingController(
          text: resp.data?.roleName ?? '',
        );

        isRoleViewLoading = false;
        notifyListeners();
      },
      (error) {
        isRoleViewLoading = false;
        showToast("Server Not Responding");
        notifyListeners();
      },
      path: "/$id",
    );
  }

  /// Reset role form fields
  void resetRoleForm() {
    roleNameController.clear();
    notifyListeners();
  }


   bool isRoleDropListLoading = false;
  
  List<RoleDropdownData>? _roleDropList;
  List<RoleDropdownData>? get roleDropList => _roleDropList;

  /// Fetch all roles
  Future<void> getRoleDropDownListAPI() async {
    isRoleDropListLoading = true;
    notifyListeners();

    bool status = await ConnectionDetector.checkInternetConnection();
    if (!status) {
      showToast("Please check internet connection");
      isRoleDropListLoading = false;
      notifyListeners();
      return;
    }

    await APIManager().apiRequest(
      routeGlobalKey.currentContext!,
      API.GetRolesNameDropdownList,
      (response) {
        GetRolesNameDropdownListResponse resp = response;
        print("GetRoleListResponse: ${resp.data?.length ?? 0}");

        _roleDropList = resp.data ?? [];
        isRoleDropListLoading = false;
        notifyListeners();
      },
      (error) {
        isRoleDropListLoading = false;
        showToast("Server Not Responding");
        notifyListeners();
      },
      path: "",
    );
  }



Future<void> getRoleStatusChangewData(String id) async {
    isRoleViewLoading = true;
    notifyListeners();

    bool status = await ConnectionDetector.checkInternetConnection();
    if (!status) {
      showToast("Please check internet connection");
      isRoleViewLoading = false;
      notifyListeners();
      return;
    }

    await APIManager().apiRequest(
      routeGlobalKey.currentContext!,
      API.RoleMasterStatusChange,
      (response) {
        RoleMasterStatusChangeResponse resp = response;

        print("View Role Message: ${resp.message}");
        print("View Role Data: ${resp.data}");

        

        isRoleViewLoading = false;
        notifyListeners();
      },
      (error) {
        isRoleViewLoading = false;
        showToast("Server Not Responding");
        notifyListeners();
      },
      path: "/$id",
    );
  }

}
