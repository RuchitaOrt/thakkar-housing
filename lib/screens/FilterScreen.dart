import 'package:flutter/material.dart';

import 'package:provider/provider.dart';
import 'package:thakker_housing/Provider/ResidentialProvider.dart';
import 'package:thakker_housing/Provider/filter_provider.dart';
import 'package:thakker_housing/Utils/CommonStyles.dart';
import 'package:thakker_housing/Utils/commoncolors.dart';
import 'package:thakker_housing/Utils/commonstrings.dart';
import 'package:thakker_housing/widgets/CommonAppBar.dart';
import 'package:thakker_housing/widgets/CustomDropdownField.dart';

class FilterScreen extends StatefulWidget {
  static const String route = '/filter_screen';
  const FilterScreen({super.key});

  @override
  State<FilterScreen> createState() => _FilterScreenState();
}

class _FilterScreenState extends State<FilterScreen> {



   @override
  void initState() {
    // TODO: implement initState
    super.initState();
   
    WidgetsBinding.instance.addPostFrameCallback((_) async {

  Provider.of<ResidentialProvider>(context, listen: false)
            .getLocationDropDownListAPI();


      
    });
  }
  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => FilterProvider(),
      child: _FilterScreenBody(),
    );
  }
}

class _FilterScreenBody extends StatelessWidget {

  final List<String> _options = [
    "1BHK",
    "1.5BHK",
    "2BHK",
    "2.5BHK",
    "3BHK",
    "3.5BHK",
    "4BHK",
    "5BHK",
    "6BHK",
    "Duplex",
    "Penthouse",
  ];


  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ResidentialProvider>();

    return Scaffold(
        backgroundColor: CommonColors.white,
        appBar: CommonAppBar(
          title: "Filter",
        ),
        bottomNavigationBar: Padding(
          padding: const EdgeInsets.only(left: 20, right: 20, bottom: 20),
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: CommonColors.blue,
              disabledBackgroundColor: CommonColors.greyButton,
              padding: const EdgeInsets.symmetric(vertical: 14),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            onPressed: () {},
            child: Text(
              "Done",
              style: TextStyle(
                  fontSize: 16,
                  color: Colors.white,
                  fontWeight: FontWeight.bold),
            ),
          ),
        ),
        body: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomDropdownField(
                labelText: CommonStrings.strLocationName,
                hintText: CommonStrings.strLocationNameHine,
                value: provider.selectedLocation,
                items:  provider.locationDropList?.map((e) => e.location ?? '').toList() ?? [],
                onChanged: (val) {
                  provider.selectedLocation = val;
                },
              ),
              SizedBox(
                height: 20,
              ),
              Text(
                CommonStrings.strType,
                style: CommonStyles.textFieldHeading,
              ),
              Wrap(
                spacing: 10,
                runSpacing: 8,
                children: _options.map((option) {
                  final isSelected = provider.selectedTypes.contains(option);
                  return FilterChip(
                    checkmarkColor: CommonColors.blue,
                    label: Text(option),
                    selected: isSelected,
                    onSelected: (bool value) {
                      provider.toggleType(option, value);
                    },
                  );
                }).toList(),
              ),
              SizedBox(
                height: 20,
              ),
              Text(
                "${CommonStrings.strsqft} ${provider.priceRange}",
                style: CommonStyles.textFieldHeading,
              ),
              RangeSlider(
                activeColor: CommonColors.blue,
                values: provider.priceRange,
                min: 0,
                max: 1000,
                divisions: 1000,
                labels: RangeLabels(
                  provider.priceRange.start.toInt().toString(),
                  provider.priceRange.end.toInt().toString(),
                ),
                onChanged: (RangeValues values) {
                  provider.setSqftRange(values); // update provider
                },
              )
            ],
          ),
        ));
  }
}
