import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:thakker_housing/Provider/ResidentialProvider.dart';
import 'package:thakker_housing/Provider/role_provider.dart';
import 'package:thakker_housing/Utils/commoncolors.dart';
import 'package:thakker_housing/Utils/commonstrings.dart';
import 'package:thakker_housing/Utils/sizeConfig.dart';
import 'package:thakker_housing/enum/UserRole.dart';

import 'package:thakker_housing/widgets/CommonAppBar.dart';
import 'package:thakker_housing/widgets/CustomDropdownField.dart';
import 'package:thakker_housing/widgets/custom_text_field_widget.dart';

class AddUserScreen extends StatefulWidget {
  final String title;
  final String LabelTitle;
  static const String route = "/addUserScreen";
  const AddUserScreen({super.key, required this.title, required this.LabelTitle});

  @override
  State<AddUserScreen> createState() => _UserScreenState();
}

class _UserScreenState extends State<AddUserScreen> {
  List<String> selectedFruits = [];

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    print("TYPE");
    print(UserRole.residentialSeller.displayName);
     WidgetsBinding.instance.addPostFrameCallback((_) async {
      Provider.of<RoleProvider>(context, listen: false)
          .getRoleDropDownListAPI();
    });
  }
  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<RoleProvider>(context, listen: true);

    return Scaffold(
      backgroundColor: CommonColors.white,
      appBar: CommonAppBar(
        title: widget.title,
        isbackVisible: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.only(left: 20, right: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
               Text(widget.LabelTitle,
                  style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: CommonColors.blackshade)),
              SizedBox(height: SizeConfig.blockSizeVertical * 2),
           
              CustomTextFieldWidget(
                isMandatory: true,
                title: CommonStrings.strName,
                hintText: CommonStrings.strNameHint,
                onChange: (val) {},
                textEditingController: provider.nameController,
                autovalidateMode: AutovalidateMode.disabled,
                validator: provider.validateNameField,
              ),
              CustomTextFieldWidget(
                isMandatory: true,
                title: CommonStrings.strMobile1,
                hintText: CommonStrings.strMobile1Hint,
                onChange: (val) {},
                textEditingController: provider.mobile1Controller,
                autovalidateMode: AutovalidateMode.disabled,
                validator: provider.validateMobileField,
              ),
              CustomTextFieldWidget(
                isMandatory: false,
                title: CommonStrings.strMobile2,
                hintText: CommonStrings.strMobile1Hint,
                onChange: (val) {},
                textEditingController: provider.mobile2Controller,
                autovalidateMode: AutovalidateMode.disabled,
                // validator: provider.validateMobileField,
              ),
              CustomTextFieldWidget(
                isMandatory: false,
                title: CommonStrings.strPersonalEmail,
                hintText: CommonStrings.strPersonalEmailHint,
                onChange: (val) {},
                textEditingController: provider.personalemailController,
                autovalidateMode: AutovalidateMode.disabled,
              ),
             
           
              CustomDropdownField(
                labelText: CommonStrings.strRoles,
                hintText: CommonStrings.strRolesHint,
                value: provider.selectedRole,
                items: provider.roleDropList?.map((e) => e.roleName ?? '').toList() ?? [],
                onChanged: (val) {
                  FocusScope.of(context).unfocus();
                  provider.selectedRole = val;
                },
              ),
          
              SizedBox(height: SizeConfig.blockSizeVertical * 10),
            ],
          ),
        ),
      ),

      // ➕ Add button
      floatingActionButton: Padding(
        padding: const EdgeInsets.only(bottom: 2, left: 40),
        child: SizedBox(
          width: double.infinity,
          child: Row(
            children: [
              Expanded(
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    backgroundColor: CommonColors.lightGreen,
                  ),
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  child: Text("Save",
                      style: TextStyle(
                        color: CommonColors.white,
                        fontWeight: FontWeight.bold,
                      )),
                ),
              ),
              SizedBox(
                width: 20,
              ),
              Expanded(
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    backgroundColor: CommonColors.error600Color,
                  ),
                  onPressed: () {
                   
                  },
                  child: Text("Reset",
                      style: TextStyle(
                        color: CommonColors.white,
                        fontWeight: FontWeight.bold,
                      )),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
