import 'package:flutter/material.dart';
import 'package:thakker_housing/Utils/commoncolors.dart';
import 'package:thakker_housing/screens/Users/RoleMaster.dart';
import 'package:thakker_housing/screens/Users/UserScreen.dart';

import 'package:thakker_housing/widgets/CommonAppBar.dart';

class UserMasterTabScreen extends StatelessWidget {
  static const String route = "/userMasterTabs";

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2, // Number of tabs
      child: Scaffold(
        backgroundColor: CommonColors.white,
        appBar: CommonAppBar(
          title: "User Master",
          isbackVisible: true,
          bottom: const TabBar(
            labelColor: CommonColors.blue,
            unselectedLabelColor: Colors.grey,
            indicatorColor: CommonColors.blue,
            isScrollable: true,
            tabs: [
              Tab(text: "User Role"),
              Tab(text: "Role Master"),
              // Tab(text: "Permission Master"),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            UserScreen(),
            RoleMaster(),
            // CommercialLicensorScreen(),
          ],
        ),
      ),
    );
  }
}
