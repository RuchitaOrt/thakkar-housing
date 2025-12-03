import 'package:flutter/material.dart';
import 'package:thakker_housing/Utils/commoncolors.dart';
import 'package:thakker_housing/screens/Commerical/CommercialBuyerScreen.dart';
import 'package:thakker_housing/screens/Commerical/CommercialLicenseeScreen.dart';
import 'package:thakker_housing/screens/Commerical/CommercialLicensorScreen.dart';
import 'package:thakker_housing/screens/Commerical/CommercialSellerScreen.dart';

import 'package:thakker_housing/widgets/CommonAppBar.dart';

class CommercialMasterTabScreen extends StatelessWidget {
  static const String route = "/commercialMasterTabs";
  final int initialIndex;

   CommercialMasterTabScreen({
    super.key,
    this.initialIndex = 0, // Default to first tab (Seller)
  });
  
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 4, // Number of tabs
      initialIndex: initialIndex,
      child: Scaffold(
        backgroundColor: CommonColors.white,
        appBar: CommonAppBar(
          title: "Commercial Master",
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
            CommercialLicensorScreen(),
            CommercialLicenseeScreen(),
            CommercialSellerScreen(),
            CommercialBuyerScreen()
          ],
        ),
      ),
    );
  }
}
