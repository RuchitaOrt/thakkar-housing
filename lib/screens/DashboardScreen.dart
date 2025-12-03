import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:thakker_housing/Provider/app_provider.dart';
import 'package:thakker_housing/Utils/commoncolors.dart';
import 'package:thakker_housing/main.dart';
import 'package:thakker_housing/screens/Commerical/CommercialMasterTabScreen.dart';
import 'package:thakker_housing/screens/Residentail/ResidentialMasterTabScreen.dart';
import 'package:thakker_housing/widgets/CommonAppBar.dart';

class DashboardScreen extends StatefulWidget {
  static const String route = "/dashboardScreen";

  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
@override
void initState() {
  super.initState();
  WidgetsBinding.instance.addPostFrameCallback((_) async {
    final provider =
        Provider.of<AppProvider>(routeGlobalKey.currentContext!, listen: false);
    await provider.getDashboardCountAPI();
  });
}


  void onCardTap(String label) {
    switch (label) {
      case "Current Month":
        break;
      case "Residential Licensor":
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => const ResidentialMasterTabScreen(initialIndex: 0),
          ),
        );
        break;
      case "Residential Licensee":
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => const ResidentialMasterTabScreen(initialIndex: 1),
          ),
        );
        break;
      case "Residential Seller":
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => const ResidentialMasterTabScreen(initialIndex: 2),
          ),
        );
        break;
      case "Residential Buyer":
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => const ResidentialMasterTabScreen(initialIndex: 3),
          ),
        );
        break;
      case "Commercial Licensor":
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) =>  CommercialMasterTabScreen(initialIndex: 0),
          ),
        );
        break;
      case "Commercial Licensee":
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) =>  CommercialMasterTabScreen(initialIndex: 1),
          ),
        );
        break;
      case "Commercial Seller":
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) =>  CommercialMasterTabScreen(initialIndex: 2),
          ),
        );
        break;
      case "Commercial Buyer":
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) =>  CommercialMasterTabScreen(initialIndex: 3),
          ),
        );
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: CommonColors.white,
      appBar: CommonAppBar(
        title: 'Dashboard',
        isbackVisible: false,
      ),
      body: Consumer<AppProvider>(
        builder: (context, provider, child) {
          final data = provider.dashboardList;

          // If still loading or null
          if (data == null) {
            return const Center(child: CircularProgressIndicator());
          }

          // Build your dashboard items with static labels + colors, dynamic counts
          final dashboardItems = [
            {"count": data.passMonth ?? 0, "label": "Current Month", "color": Colors.orange},
            {"count": data.residentialLicensor ?? 0, "label": "Residential Licensor", "color": Colors.green},
            {"count": data.residentialLicensee ?? 0, "label": "Residential Licensee", "color": Colors.red},
            {"count": data.residentialSeller ?? 0, "label": "Residential Seller", "color": Colors.purple},
            {"count": data.residentialBuyer ?? 0, "label": "Residential Buyer", "color": Colors.lightGreen},
            {"count": data.commercialLicensor ?? 0, "label": "Commercial Licensor", "color": Colors.teal},
            {"count": data.commercialLicensee ?? 0, "label": "Commercial Licensee", "color": Colors.indigo},
            {"count": data.commercialSeller ?? 0, "label": "Commercial Seller", "color": Colors.pink},
            {"count": data.commercialBuyer ?? 0, "label": "Commercial Buyer", "color": Colors.brown},
          ];

          return Padding(
            padding: const EdgeInsets.all(12.0),
            child: GridView.builder(
              itemCount: dashboardItems.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 1.4,
              ),
              itemBuilder: (context, index) {
               final item = dashboardItems[index];
final Color cardColor = item['color'] as Color;


                return GestureDetector(
                  onTap: () => onCardTap(item['label'].toString()),
                  child: Card(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    color: cardColor,
                    elevation: 4,
                    child: Center(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            "${item['count']}",
                            style: const TextStyle(
                              fontSize: 30,
                              fontWeight: FontWeight.bold,
                              color: CommonColors.white,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            item['label'].toString(),
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              fontSize: 14,
                              color: CommonColors.white,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
