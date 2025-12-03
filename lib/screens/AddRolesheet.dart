
// import 'package:flutter/material.dart';

// import 'package:provider/provider.dart';

// import 'package:thakker_housing/Provider/ResidentialProvider.dart';
// import 'package:thakker_housing/Provider/role_provider.dart';
// import 'package:thakker_housing/Utils/commoncolors.dart';
// import 'package:thakker_housing/Utils/commonstrings.dart';
// import 'package:thakker_housing/Utils/sizeConfig.dart';

// import 'package:thakker_housing/widgets/custom_text_field_widget.dart';

// class AddRolesheet extends StatelessWidget {
//   AddRolesheet({super.key});

//   final BorderRadius borderRadius = const BorderRadius.all(Radius.circular(8));
//   final BorderSide focusedBorder = const BorderSide(
//     width: 1.0,
//     color: CommonColors.hintGrey,
//   );
//   final BorderSide enableBorder = BorderSide(
//     width: 1.0,
//     color: CommonColors.background,
//   );
//   @override
//   Widget build(BuildContext context) {
//     final provider = Provider.of<RoleProvider>(context, listen: true);

//     return Padding(
//       padding: EdgeInsets.only(
//         left: 16,
//         right: 16,
//         bottom: MediaQuery.of(context).viewInsets.bottom,
//         top: 24,
//       ),
//       child: SingleChildScrollView(
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Align(
//               alignment: Alignment.topRight,
//               child: GestureDetector(
//                 onTap: () => Navigator.of(context).pop(),
//                 child: Icon(Icons.close),
//               ),
//             ),
//             const Text("Add Role",
//                 style: TextStyle(
//                     fontSize: 18,
//                     fontWeight: FontWeight.bold,
//                     color: CommonColors.blackshade)),
//            SizedBox(height: SizeConfig.blockSizeVertical * 2),
//                    Consumer<RoleProvider>(
//   builder: (context, provider, _) {
//     return CustomTextFieldWidget(
//       isMandatory: true,
//       title: CommonStrings.strRole,
//       hintText: CommonStrings.strRoleHint,
//       onChange: (val) {},
//       textEditingController: provider.roleNameController,
//       autovalidateMode: AutovalidateMode.disabled,
//     );
//   },
// ),

//                     SizedBox(height: SizeConfig.blockSizeVertical * 2),
//             SizedBox(
//               width: double.infinity,
//               child: Row(
//                 children: [
//                   Expanded(
//                     child: ElevatedButton(
//                       style: ElevatedButton.styleFrom(
//                         shape: RoundedRectangleBorder(
//                           borderRadius: BorderRadius.circular(8),
//                         ),
//                         backgroundColor:  CommonColors.lightGreen,
//                       ),
                      
//                       onPressed: () {
                       
//                         Navigator.pop(context);
//                       },
//                       child: Text(
//                        CommonStrings.strSave,
//                         style: TextStyle(color: CommonColors.white,fontWeight: FontWeight.bold,)
//                       ),
//                     ),
//                   ),
//                   SizedBox(width: 20,),
//                    Expanded(
//                      child: ElevatedButton(
//                       style: ElevatedButton.styleFrom(
//                         shape: RoundedRectangleBorder(
//                           borderRadius: BorderRadius.circular(8),
//                         ),
//                         backgroundColor:  CommonColors.error600Color,
//                       ),
                      
//                       onPressed: () {
                       
                       
//                       },
//                       child: Text(
//                         CommonStrings.strReset,
//                         style: TextStyle(color: CommonColors.white,fontWeight: FontWeight.bold,)
//                       ),
//                                        ),
//                    ),
//                 ],
//               ),
//             ),
//             SizedBox(height: SizeConfig.blockSizeVertical * 4),
//           ],
//         ),
//       ),
//     );
//   }

// }
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:thakker_housing/Provider/role_provider.dart';
import 'package:thakker_housing/Utils/commoncolors.dart';
import 'package:thakker_housing/Utils/commonstrings.dart';
import 'package:thakker_housing/Utils/sizeConfig.dart';
import 'package:thakker_housing/widgets/custom_text_field_widget.dart';

class AddRoleSheet extends StatelessWidget {
  const AddRoleSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<RoleProvider>(
      builder: (context, provider, _) {
        return Padding(
          padding: EdgeInsets.only(
            left: 16,
            right: 16,
            bottom: MediaQuery.of(context).viewInsets.bottom,
            top: 24,
          ),
          child: provider.isRoleViewLoading
              ? const Center(
                  child: Padding(
                    padding: EdgeInsets.all(24.0),
                    child: CircularProgressIndicator(),
                  ),
                )
              : SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Align(
                        alignment: Alignment.topRight,
                        child: GestureDetector(
                          onTap: () => Navigator.of(context).pop(),
                          child: const Icon(Icons.close),
                        ),
                      ),
                      const Text(
                        "Add Role",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: CommonColors.blackshade,
                        ),
                      ),
                      SizedBox(height: SizeConfig.blockSizeVertical * 2),

                      // ✅ Text Field (auto-updates via Provider)
                      CustomTextFieldWidget(
                        isMandatory: true,
                        title: CommonStrings.strRole,
                        hintText: CommonStrings.strRoleHint,
                        onChange: (val) {},
                        textEditingController: provider.roleNameController,
                        autovalidateMode: AutovalidateMode.disabled,
                      ),

                      SizedBox(height: SizeConfig.blockSizeVertical * 2),

                      // ✅ Buttons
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
                                  backgroundColor: CommonColors.lightGreen,
                                ),
                                onPressed: () {
                                  // TODO: Implement Save API
                                  Navigator.pop(context);
                                },
                                child: const Text(
                                  CommonStrings.strSave,
                                  style: TextStyle(
                                    color: CommonColors.white,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(width: 20),
                            Expanded(
                              child: ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  backgroundColor:
                                      CommonColors.error600Color,
                                ),
                                onPressed: () {
                                  provider.resetRoleForm();
                                },
                                child: const Text(
                                  CommonStrings.strReset,
                                  style: TextStyle(
                                    color: CommonColors.white,
                                    fontWeight: FontWeight.bold,
                                  ),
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
      },
    );
  }
}
