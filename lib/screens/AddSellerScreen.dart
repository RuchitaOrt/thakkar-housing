import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:thakker_housing/Provider/LocationProvider.dart';

import 'package:thakker_housing/Provider/ResidentialProvider.dart';
import 'package:thakker_housing/Provider/app_provider.dart';
import 'package:thakker_housing/Utils/commoncolors.dart';
import 'package:thakker_housing/Utils/commonstrings.dart';
import 'package:thakker_housing/Utils/sizeConfig.dart';
import 'package:thakker_housing/enum/UserRole.dart';

import 'package:thakker_housing/widgets/CommonAppBar.dart';
import 'package:thakker_housing/widgets/CustomDropdownField.dart';
import 'package:thakker_housing/widgets/CustomMultiSelectDropdown.dart';
import 'package:thakker_housing/widgets/DatePicker.dart';
import 'package:thakker_housing/widgets/MultiSelectCheckboxList.dart';
import 'package:thakker_housing/widgets/custom_text_field_widget.dart';

class AddsellerScreen extends StatefulWidget {
  final bool isEdit;
  final String title;
  final String LabelTitle;
  final String id;
  static const String route = "/addSellerScreen";
  const AddsellerScreen(
      {super.key,
      required this.title,
      required this.LabelTitle,
      required this.isEdit,
      required this.id});

  @override
  State<AddsellerScreen> createState() => _AddsellerScreenState();
}

class _AddsellerScreenState extends State<AddsellerScreen> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    print("TYPE");
    print(widget.title);
    print(widget.LabelTitle);
    print("TYPE");
    print(UserRole.residentialSeller.displayName);
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      Provider.of<ResidentialProvider>(context, listen: false)
          .getLocationDropDownListAPI();
      if (widget.title == UserRole.residentialBuyer.displayName ||
          widget.title == UserRole.residentialLicensee.displayName ||
          widget.title == UserRole.residentialSeller.displayName ||
          widget.title == UserRole.residentialLicensor.displayName) {
        Provider.of<ResidentialProvider>(context, listen: false)
            .getResProjectDropDownListAPI();
      } else {
        Provider.of<ResidentialProvider>(context, listen: false)
            .getComProjectDropDownListAPI();
      }
      if (widget.isEdit) {
        if (widget.title == UserRole.residentialLicensee.displayName) {
          Provider.of<ResidentialProvider>(context, listen: false)
              .getResLicenseeViewData(widget.id);
        } else if (widget.title == UserRole.residentialLicensor.displayName) {
          Provider.of<ResidentialProvider>(context, listen: false)
              .getResLicensorViewData(widget.id);
        } else if (widget.title == UserRole.residentialBuyer.displayName) {
          Provider.of<ResidentialProvider>(context, listen: false)
              .getResBuyerViewData(widget.id);
        } else if (widget.title == UserRole.residentialSeller.displayName) {
          Provider.of<ResidentialProvider>(context, listen: false)
              .getResSellerViewData(widget.id);
        } else if (widget.title == UserRole.commercialBuyer.displayName) {
          Provider.of<ResidentialProvider>(context, listen: false)
              .getCommBuyerViewData(widget.id);
        } else if (widget.title == UserRole.commercialLicensee.displayName) {
          Provider.of<ResidentialProvider>(context, listen: false)
              .getCommLicenseeViewData(widget.id);
        } else if (widget.title == UserRole.commercialLicensor.displayName) {
          Provider.of<ResidentialProvider>(context, listen: false)
              .getCommLicensoreViewData(widget.id);
        } else if (widget.title == UserRole.commercialSeller.displayName) {
          Provider.of<ResidentialProvider>(context, listen: false)
              .getCommsSellerViewData(widget.id);
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<ResidentialProvider>(context, listen: true);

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
                title: CommonStrings.strDate,
                hintText: CommonStrings.strDateHint,
                onChange: (val) {},
                textEditingController: provider.dateController,
                autovalidateMode: AutovalidateMode.disabled,
                onTapField: () {
                  showCattleDatePicker(
                    context: context,
                    controller: provider.dateController,
                  );
                },
                isFieldReadOnly: true,
                suffixIcon: Icon(Icons.calendar_today,
                    size: 18, color: CommonColors.blue),
              ),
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
              CustomTextFieldWidget(
                isMandatory: false,
                title: CommonStrings.strCompanyEmail,
                hintText: CommonStrings.strCompanyEmailHint,
                onChange: (val) {},
                textEditingController: provider.companyemailController,
                autovalidateMode: AutovalidateMode.disabled,
              ),
              (widget.title == UserRole.residentialLicensee.displayName ||
                      widget.title == UserRole.residentialBuyer.displayName ||
                      widget.title == UserRole.commercialLicensee.displayName ||
                      widget.title == UserRole.commercialBuyer.displayName)
                  ? CustomMultiSelectDropdown(
                      labelText: CommonStrings.strPrjectName,
                      hintText: CommonStrings.strProjectNameHint,
                      items:  provider.projectDropList
                        ?.map((e) => e.projectName ?? '')
                        .toList() ??
                    [],
                      selectedItems: provider.selectedProjectType,
                      onChanged: (values) {
                        setState(() {
                          provider.selectedProjectType = values;
                        });
                      },
                    )
                  : Container(),
              (widget.title == UserRole.residentialLicensor.displayName ||
                      widget.title == UserRole.residentialSeller.displayName ||
                      widget.title == UserRole.commercialLicensor.displayName ||
                      widget.title == UserRole.commercialSeller.displayName)
                  ? CustomTextFieldWidget(
                      isMandatory: true,
                      title: CommonStrings.strBuilding,
                      hintText: CommonStrings.strBuildingHint,
                      onChange: (val) {},
                      textEditingController: provider.buildingNameController,
                      autovalidateMode: AutovalidateMode.disabled,
                    )
                  : Container(),
              CustomDropdownField(
                labelText: CommonStrings.strLocationName,
                hintText: CommonStrings.strLocationNameHine,
                value: provider.selectedLocation,
                items: provider.locationDropList
                        ?.map((e) => e.location ?? '')
                        .toList() ??
                    [],
                onChanged: (val) {
                  FocusScope.of(context).unfocus();
                  provider.selectedLocation = val;
                },
              ),
              (widget.title == UserRole.residentialSeller.displayName)
                  ? CustomTextFieldWidget(
                      isMandatory: true,
                      title: CommonStrings.strAptNo,
                      hintText: CommonStrings.strAptNoHint,
                      onChange: (val) {},
                      textEditingController: provider.aptNoController,
                      autovalidateMode: AutovalidateMode.disabled,
                      validator: provider.validateAptnoField,
                    )
                  : Container(),
              (widget.title == UserRole.residentialLicensor.displayName)
                  ? CustomTextFieldWidget(
                      isMandatory: true,
                      title: CommonStrings.strFlatNo,
                      hintText: CommonStrings.strFlatNoHint,
                      onChange: (val) {},
                      textEditingController: provider.flatNoController,
                      autovalidateMode: AutovalidateMode.disabled,
                      validator: provider.validateAptnoField,
                    )
                  : Container(),
              CustomMultiSelectDropdown(
                labelText: CommonStrings.strPropertyType,
                hintText: CommonStrings.strPropertyTypeHint,
                items: ['1 BHK', '1.5 BHK', '2 BHK'],
                selectedItems: provider.selectedPropertyType,
                onChanged: (values) {
                  setState(() {
                    provider.selectedPropertyType = values;
                  });
                },
              ),
              CustomTextFieldWidget(
                isMandatory: true,
                title: CommonStrings.strArea,
                hintText: CommonStrings.strAreaHint,
                onChange: (val) {},
                textEditingController: provider.areaController,
                autovalidateMode: AutovalidateMode.disabled,
                textInputType: TextInputType.number,
                validator: provider.validateAreaField,
              ),
              CustomDropdownField(
                labelText: CommonStrings.strSourceType,
                hintText: CommonStrings.strSourceTypeHint,
                value: provider.selectedSource,
                items: ['BNI', 'Direct', 'Refrence', 'Internet', 'Others'],
                onChanged: (val) {
                  FocusScope.of(context).unfocus();
                  provider.selectedSource = val;
                },
              ),
              (widget.title == UserRole.residentialSeller.displayName ||
                      widget.title == UserRole.commercialSeller.displayName)
                  ? CustomTextFieldWidget(
                      isMandatory: true,
                      title: CommonStrings.strPrice,
                      hintText: CommonStrings.strPriceHint,
                      onChange: (val) {},
                      textEditingController: provider.priceController,
                      autovalidateMode: AutovalidateMode.disabled,
                      validator: provider.validatePriceField,
                    )
                  : Container(),
              (widget.title == UserRole.commercialSeller.displayName)
                  ? CustomTextFieldWidget(
                      isMandatory: true,
                      title: CommonStrings.strUnitNo,
                      hintText: CommonStrings.strUnitNoHint,
                      onChange: (val) {},
                      textEditingController: provider.unitNoController,
                      autovalidateMode: AutovalidateMode.disabled,
                      validator: provider.validatePriceField,
                    )
                  : Container(),
              (widget.title == UserRole.residentialLicensor.displayName)
                  ? CustomMultiSelectDropdown(
                      labelText: CommonStrings.strFurnishType,
                      hintText: CommonStrings.strFurnishTypeHint,
                      items: ['No Parking', 'Open Parking', 'Covered Parking'],
                      selectedItems: provider.selectedFurnishType,
                      onChanged: (values) {
                        setState(() {
                          provider.selectedFurnishType = values;
                        });
                      },
                    )
                  : Container(),
              (widget.title == UserRole.residentialBuyer.displayName ||
                      widget.title == UserRole.commercialBuyer.displayName)
                  ? MultiSelectCheckboxList(
                      label: CommonStrings.strTransactionType,
                      items: [
                        "New",
                        "Resale",
                      ],
                      selectedItems: provider.selectedTransaction,
                      onChanged: (values) {
                        setState(() {
                          provider.selectedTransaction = values;
                        });
                      },
                    )
                  : Container(),
              CustomDropdownField(
                labelText: CommonStrings.strParkingDetails,
                hintText: CommonStrings.strParkingDetailHint,
                value: provider.selectedParkingDetail,
                items: ['No Parking', 'Open Parking', 'Covered Parking'],
                onChanged: (val) {
                  FocusScope.of(context).unfocus();
                  provider.selectedParkingDetail = val;
                },
              ),
              CustomTextFieldWidget(
                isMandatory: false,
                title: CommonStrings.strRemark,
                hintText: CommonStrings.strRemakHint,
                onChange: (val) {},
                textEditingController: provider.remarkController,
                autovalidateMode: AutovalidateMode.disabled,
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
                    provider.addCommercialAPI(widget.title);
                    // provider.addCommercialLicenseeAPI();
                    // Navigator.pop(context);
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
                    provider.locationController.text = "";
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
