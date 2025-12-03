import 'package:flutter/material.dart';
import 'package:thakker_housing/Utils/commoncolors.dart';
import 'package:thakker_housing/screens/Residentail/ResidentailBuyerScreen.dart';
import 'package:thakker_housing/screens/Residentail/ResidentailLicenseeScreen.dart';
import 'package:thakker_housing/screens/Residentail/ResidentailLicensorScreen.dart';

import 'package:thakker_housing/widgets/CommonAppBar.dart';

// Import your seller widgets
import 'ResidentailSellerScreen.dart';

class ResidentialMasterTabScreen extends StatelessWidget {
  static const String route = "/residentialMasterTabs";
  final int initialIndex;

  const ResidentialMasterTabScreen({
    super.key,
    this.initialIndex = 0, // Default to first tab (Seller)
  });

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      initialIndex: initialIndex,
      length: 4, // Number of tabs
      child: Scaffold(
        backgroundColor: CommonColors.white,
        appBar: CommonAppBar(
          title: "Residential Master",
          isbackVisible: true,
          bottom: const TabBar(
            labelColor: CommonColors.blue,
            unselectedLabelColor: Colors.grey,
            indicatorColor: CommonColors.blue,
            isScrollable: true,
            tabs: [
              Tab(text: "Licensor"),
              Tab(text: "Licensee"),
              Tab(text: "Seller"),
              Tab(text: "Buyer"),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            ResidentailLicensorScreen(),
            ResidentailLicenseeScreen(),
            ResidentailSellerScreen(),
            ResidentailBuyerScreen()
          ],
        ),
      ),
    );
  }
}
