import 'package:flutter/material.dart';
import 'package:thakker_housing/Utils/commoncolors.dart';
import 'package:thakker_housing/screens/Commerical/CommercialMasterTabScreen.dart';
import 'package:thakker_housing/screens/DashboardScreen.dart';
import 'package:thakker_housing/screens/LocationScreen.dart';

import 'package:thakker_housing/screens/Residentail/ResidentialMasterTabScreen.dart';
import 'package:thakker_housing/screens/Users/UserMasterTabScreen.dart';

class MainTabScreen extends StatefulWidget {
  static const String route = "/mainTabs";

  const MainTabScreen({super.key});

  @override
  State<MainTabScreen> createState() => _MainTabScreenState();
}

class _MainTabScreenState extends State<MainTabScreen> {
  int _currentIndex = 0;

  final List<Widget> _screens = [
    DashboardScreen(),
    ResidentialMasterTabScreen(
      initialIndex: 0,
    ),
    CommercialMasterTabScreen(
      initialIndex: 0,
    ),
    UserMasterTabScreen(),
    LocationScreen()
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        // keeps state of each screen
        index: _currentIndex,
        children: _screens,
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: CommonColors.blue,
        unselectedItemColor: Colors.grey,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.dashboard),
            label: "Dashboard",
          ),
          BottomNavigationBarItem(
              icon: Icon(Icons.home_work), label: "Residential"),
          BottomNavigationBarItem(
              icon: Icon(Icons.business), label: "Commercial"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "User"),
          BottomNavigationBarItem(
              icon: Icon(Icons.location_on), label: "Location"),
        ],
      ),
    );
  }
}
