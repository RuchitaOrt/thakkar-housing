import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:thakker_housing/Provider/sign_In_provider.dart';
import 'package:thakker_housing/Utils/CommonStyles.dart';
import 'package:thakker_housing/Utils/commoncolors.dart';
import 'package:thakker_housing/Utils/commonstrings.dart';
import 'package:thakker_housing/Utils/sizeConfig.dart';

import 'package:thakker_housing/widgets/custom_text_field_widget.dart';

class LoginScreen extends StatelessWidget {
  static const String route = "/login_screen";

  const LoginScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<SignInProvider>(
      // create: (_) => SignInProvider(),
      create: (_) {
        final provider = SignInProvider();
        provider.addListeners(); // ✅ Add this
        return provider;
      },
      child: const _LoginScreenContent(),
    );
  }
}

class _LoginScreenContent extends StatelessWidget {
  const _LoginScreenContent();
  @override
  Widget build(BuildContext context) {
    final signInProvider = Provider.of<SignInProvider>(context);

    final BorderRadius borderRadius =
        const BorderRadius.all(Radius.circular(8));
    final BorderSide focusedBorder = const BorderSide(
      width: 1.0,
      color: CommonColors.blue,
    );
    final BorderSide enableBorder = BorderSide(
      width: 1.0,
      color: CommonColors.background,
    );

    return Scaffold(
      backgroundColor: CommonColors.white,
      resizeToAvoidBottomInset: true,
      body: SafeArea(
        child: Column(
          children: [
            // Scrollable content
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.only(
                  left: 16,
                  right: 16,
                  bottom: 24,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                      SizedBox(height: SizeConfig.blockSizeVertical * 5),
                    Text(
                      CommonStrings.strRealEstate,
                      style: CommonStyles.tsblueHeading,
                     
                    ),
                    SizedBox(height: SizeConfig.blockSizeVertical * 0.5),
                    Text(
                      CommonStrings.strLogin,
                      style: CommonStyles.tsblackHeading,
                    ),
                    SizedBox(height: SizeConfig.blockSizeVertical * 0.5),
                    Text(
                      CommonStrings.strLoginSubHeading,
                      style: CommonStyles.tsGreyHeading,
                    ),
                    SizedBox(height: SizeConfig.blockSizeVertical * 2),
                    CustomTextFieldWidget(
                      isMandatory: false,
                      title: CommonStrings.strUserID,
                      hintText: CommonStrings.strEnterUserID,
                      onChange: (val) {},
                      textEditingController: signInProvider.userIDController,
                      maxCharacterLength: 10,
                      inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                      autovalidateMode: AutovalidateMode.disabled,
                      validator: signInProvider.validateUserIDField,
                    ),
                    // SizedBox(height: SizeConfig.blockSizeVertical * 2),
                    Text(
                      CommonStrings.strPassword,
                      style: CommonStyles.textFieldHeading,
                    ),
                    SizedBox(height: SizeConfig.blockSizeVertical * 1),
                    TextFormField(
                      cursorColor: CommonColors.blue,
                      style: CommonStyles.textFieldHeading,
                      obscureText: signInProvider.isPasswordObscured,
                      controller: signInProvider.passwordController,
                      validator: signInProvider.validatePassword,
                      autovalidateMode: AutovalidateMode.disabled,
                      decoration: InputDecoration(
                        errorMaxLines: 3,
                        suffixIcon: IconButton(
                          onPressed: signInProvider.togglePasswordVisibility,
                          icon: Icon(
                            signInProvider.isPasswordObscured
                                ? Icons.visibility_off
                                : Icons.visibility,
                            color: CommonColors.blue,
                          ),
                        ),
                        hintText: CommonStrings.strEnterPassword,
                        contentPadding: const EdgeInsets.symmetric(
                            vertical: 10.0, horizontal: 16.0),
                        border: OutlineInputBorder(
                            borderRadius: borderRadius,
                            borderSide: enableBorder),
                        focusedBorder: OutlineInputBorder(
                            borderRadius: borderRadius,
                            borderSide: focusedBorder),
                        enabledBorder: OutlineInputBorder(
                            borderRadius: borderRadius,
                            borderSide: enableBorder),
                        filled: true,
                        fillColor: CommonColors.white,
                        hintStyle: CommonStyles.textFieldHint,
                        errorStyle: CommonStyles.textFieldHint,
                        counterText: "",
                      ),
                    ),
                    SizedBox(height: SizeConfig.blockSizeVertical * 1.5),
                  ],
                ),
              ),
            ),

            // Login button pinned at bottom
            Padding(
              padding: const EdgeInsets.only(
                  left: 16, right: 16, bottom: 12), // no insets here
              child: SafeArea(
                child: SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: signInProvider.isFormValid
                          ? CommonColors.blue
                          : CommonColors.greyButton,
                      disabledBackgroundColor: CommonColors.greyButton,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    onPressed: signInProvider.isFormValid
                        ? () {
                            // Login logic
                              signInProvider.createSignIn();
                          }
                        : null,
                    child: Text(
                      "Login",
                      style: TextStyle(
                          fontSize: 16,
                          color: Colors.white,
                          fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
