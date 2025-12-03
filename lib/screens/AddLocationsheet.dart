
import 'package:flutter/material.dart';

import 'package:provider/provider.dart';
import 'package:thakker_housing/Provider/LocationProvider.dart';
import 'package:thakker_housing/Utils/commoncolors.dart';
import 'package:thakker_housing/Utils/commonstrings.dart';
import 'package:thakker_housing/Utils/sizeConfig.dart';

import 'package:thakker_housing/widgets/custom_text_field_widget.dart';

class AddLocationsheet extends StatelessWidget {
  AddLocationsheet({super.key});

  final BorderRadius borderRadius = const BorderRadius.all(Radius.circular(8));
  final BorderSide focusedBorder = const BorderSide(
    width: 1.0,
    color: CommonColors.hintGrey,
  );
  final BorderSide enableBorder = BorderSide(
    width: 1.0,
    color: CommonColors.background,
  );
  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<LocationProvider>(context);

    return Padding(
      padding: EdgeInsets.only(
        left: 16,
        right: 16,
        bottom: MediaQuery.of(context).viewInsets.bottom,
        top: 24,
      ),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Align(
              alignment: Alignment.topRight,
              child: GestureDetector(
                onTap: () => Navigator.of(context).pop(),
                child: Icon(Icons.close),
              ),
            ),
            const Text("Add New Location",
                style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: CommonColors.blackshade)),
           SizedBox(height: SizeConfig.blockSizeVertical * 2),
                    CustomTextFieldWidget(
                      isMandatory: true,
                      title: CommonStrings.strLocationName,
                      hintText: CommonStrings.strLocationNameHine,
                      onChange: (val) {},
                      textEditingController: provider.locationController,
                     
                      autovalidateMode: AutovalidateMode.disabled,
                      validator: provider.validateLocationField,
                    ),
                    SizedBox(height: SizeConfig.blockSizeVertical * 2),
            SizedBox(
              width: double.infinity,
              child: Row(
                children: [
                  Expanded(
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                        backgroundColor:  CommonColors.lightGreen,
                      ),
                      
                      onPressed: () {
                       
                        Navigator.pop(context);
                      },
                      child: Text(
                       CommonStrings.strSave,
                        style: TextStyle(color: CommonColors.white,fontWeight: FontWeight.bold,)
                      ),
                    ),
                  ),
                  SizedBox(width: 20,),
                   Expanded(
                     child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                        backgroundColor:  CommonColors.error600Color,
                      ),
                      
                      onPressed: () {
                       
                        provider.locationController.text="";
                      },
                      child: Text(
                        CommonStrings.strReset,
                        style: TextStyle(color: CommonColors.white,fontWeight: FontWeight.bold,)
                      ),
                                       ),
                   ),
                ],
              ),
            ),
            SizedBox(height: SizeConfig.blockSizeVertical * 4),
          ],
        ),
      ),
    );
  }

}
