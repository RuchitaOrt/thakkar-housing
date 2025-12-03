
import 'package:flutter/material.dart';
import 'package:thakker_housing/Utils/APIManager.dart';
import 'package:thakker_housing/Utils/ShowDialog.dart';
import 'package:thakker_housing/Utils/internetConnection.dart';
import 'package:thakker_housing/main.dart';
import 'package:thakker_housing/model/UserResponseModel.dart';
import 'package:thakker_housing/screens/MainTabScreen.dart';



class SignInProvider with ChangeNotifier {
  TextEditingController userIDController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  
  bool _isPasswordObscured = true;
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
 

 bool _rememberMe = false;

  bool get rememberMe => _rememberMe;

  set rememberMe(bool value) {
    _rememberMe = value;
    notifyListeners(); // ✅ triggers UI update
  }
  void toggleRememberMe(bool? value) {
    rememberMe = value ?? false;
    notifyListeners();
  }
 bool get isFormValid {
    return (userIDController.text.trim().isNotEmpty && passwordController.text.trim().isNotEmpty );
  }

    void addListeners() {
    userIDController.addListener(notifyListeners);
    passwordController.addListener(notifyListeners);
    
   
  }

  // Getter for formKey
  GlobalKey<FormState> get formKey => _formKey;
  bool get isPasswordObscured => _isPasswordObscured;
  String? selectedChip;
  // Toggle password visibility
  void togglePasswordVisibility() {
    _isPasswordObscured = !_isPasswordObscured;
    notifyListeners();
  }

  String? validateUserIDField(String? value) {
    if (value == null || value.isEmpty) {
      return 'Email cannot be empty';
    } 
    return null;
  }

  String? validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'Password cannot be empty';
    }
    // if (!RegExp(
    //         r'^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[!@#$%^&*(),.?":{}|<>]).{8,}$')
    //     .hasMatch(value)) {
    //   return 'Password must include At least 8 characters long, uppercase, lowercase, a digit, and a special character';
    // }
    return null;
  }

  String? validateConfirmPassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'Password cannot be empty';
    } else if (value != passwordController.text) {
      return 'Confirm Password should match your new password';
    }
    return null;
  }

  bool _isChecked = false;

  bool get isChecked => _isChecked;

  void toggleCheckbox(bool? value) {
    _isChecked = value ?? false;
    notifyListeners(); // Notify listeners when the state changes
  }

  // Method to validate form
  bool validateForm() {
    return _formKey.currentState?.validate() ?? false;
  }
Map<String, dynamic> createRequestBody() {
    return {
      "mobileNo_1": "9224944922",
  "password": "kalpesh123"
    };
  }

  createSignIn() async {
    var status1 = await ConnectionDetector.checkInternetConnection();

    if (status1) {
      dynamic jsonbody = createRequestBody();
      print(jsonbody);

      APIManager().apiRequest(routeGlobalKey.currentContext!, API.login,
          (response) async {
        UserResponseModel resp = response;
     print('response msg login is $resp');
        if (resp.response!.status == "Success") {
         showToast(resp.response!.message!);
          
          Navigator.push(routeGlobalKey.currentContext!,
                                                 MaterialPageRoute(builder: (context) => MainTabScreen()));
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

}
