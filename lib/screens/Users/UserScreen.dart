import 'package:flutter/material.dart';
import 'package:flutter_speed_dial/flutter_speed_dial.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'package:thakker_housing/Utils/commoncolors.dart';
import 'package:thakker_housing/Utils/commonimages.dart';
import 'package:thakker_housing/enum/UserRole.dart';
import 'package:thakker_housing/main.dart';

import 'package:thakker_housing/screens/FilterScreen.dart';
import 'package:thakker_housing/screens/Users/AddUserScreen.dart';
import 'package:thakker_housing/widgets/createSlideFromLeftRoute.dart';

class UserScreen extends StatefulWidget {
  static const String route = "/userScreen";
  @override
  _UserScreenState createState() => _UserScreenState();
}

class _UserScreenState extends State<UserScreen> {
  TextEditingController _searchController = TextEditingController();

  final List<Map<String, dynamic>> _sellers = [
    {
      "id": 1,
      "name": "Alice Johnson",
      "mobile1": "9876543210",
      "mobile2": "9988776655",
      "date": "2025-09-01",
      "propertyType": "2BHK",
      "area": 210,
      "building": "Sunrise Apartments",
      "location": "Sector 21",
      "addedBy": "Admin",
      "active": true,
      "reason": "343434",
    },
    {
      "id": 2,
      "name": "Bob Smith",
      "mobile1": "9876543211",
      "mobile2": "--",
      "date": "2025-09-02",
      "propertyType": "3BHK",
      "area": 250,
      "building": "Green Heights",
      "location": "Sector 15",
      "addedBy": "Admin",
      "active": false,
      "reason": "",
    },
    {
      "id": 3,
      "name": "Charlie Davis",
      "mobile1": "9876543212",
      "mobile2": "9988123456",
      "date": "2025-09-03",
      "propertyType": "2BHK",
      "area": 200,
      "building": "Maple Residency",
      "location": "Sector 10",
      "addedBy": "Admin",
      "active": true,
      "reason": "",
    },
    {
      "id": 4,
      "name": "Diana Prince",
      "mobile1": "9876543213",
      "mobile2": "--",
      "date": "2025-09-04",
      "propertyType": "3BHK",
      "area": 270,
      "building": "Oakwood Towers",
      "location": "Sector 22",
      "addedBy": "Admin",
      "active": true,
      "reason": "",
    },
    {
      "id": 5,
      "name": "Edward King",
      "mobile1": "9876543214",
      "mobile2": "9988001122",
      "date": "2025-09-05",
      "propertyType": "2BHK",
      "area": 220,
      "building": "Riverfront Villas",
      "location": "Sector 18",
      "addedBy": "Admin",
      "active": false,
      "reason": "",
    },
    {
      "id": 6,
      "name": "Fiona Clark",
      "mobile1": "9876543215",
      "mobile2": "--",
      "date": "2025-09-06",
      "propertyType": "3BHK",
      "area": 260,
      "building": "Skyline Apartments",
      "location": "Sector 20",
      "addedBy": "Admin",
      "active": true,
      "reason": "",
    },
    {
      "id": 7,
      "name": "George Miller",
      "mobile1": "9876543216",
      "mobile2": "9988771234",
      "date": "2025-09-07",
      "propertyType": "2BHK",
      "area": 230,
      "building": "Cedar Heights",
      "location": "Sector 25",
      "addedBy": "Admin",
      "active": false,
      "reason": "",
    },
    {
      "id": 8,
      "name": "Hannah Scott",
      "mobile1": "9876543217",
      "mobile2": "--",
      "date": "2025-09-08",
      "propertyType": "3BHK",
      "area": 280,
      "building": "Lakeside Towers",
      "location": "Sector 19",
      "addedBy": "Admin",
      "active": true,
      "reason": "",
    },
    {
      "id": 9,
      "name": "Ian Thomas",
      "mobile1": "9876543218",
      "mobile2": "9988112233",
      "date": "2025-09-09",
      "propertyType": "2BHK",
      "area": 240,
      "building": "Palm Residency",
      "location": "Sector 23",
      "addedBy": "test",
      "active": true,
      "reason": "",
    },
    {
      "id": 10,
      "name": "Julia Roberts",
      "mobile1": "9876543219",
      "mobile2": "--",
      "date": "2025-09-10",
      "propertyType": "3BHK",
      "area": 290,
      "building": "Hilltop Villas",
      "location": "Sector 12",
      "addedBy": "test",
      "active": false,
      "reason": "",
    },
    {
      "id": 11,
      "name": "Julia Roberts",
      "mobile1": "9876543219",
      "mobile2": "--",
      "date": "2025-09-10",
      "propertyType": "3BHK",
      "area": 290,
      "building": "Hilltop Villas",
      "location": "Sector 12",
      "addedBy": "test",
      "active": false,
      "reason": "",
    },
    {
      "id": 12,
      "name": "Julia Roberts",
      "mobile1": "9876543219",
      "mobile2": "--",
      "date": "2025-09-10",
      "propertyType": "3BHK",
      "area": 290,
      "building": "Hilltop Villas",
      "location": "Sector 12",
      "addedBy": "test",
      "active": false,
      "reason": "",
    },
  ];

  int _rowsPerPage = 5;
  int _currentPage = 0;
  String _sortField = "id";
  bool _sortAsc = true;
  @override
  Widget build(BuildContext context) {
    // Filter by search
    List<Map<String, dynamic>> filtered = _sellers
        .where((loc) => loc["name"]
            .toLowerCase()
            .contains(_searchController.text.toLowerCase()))
        .toList();

    // Sort
    // Sort
    filtered.sort((a, b) {
      int cmp;
      if (_sortField == "id") {
        cmp = a["id"].compareTo(b["id"]);
      } else if (_sortField == "name") {
        cmp = a["name"].toString().compareTo(b["name"].toString());
      } else if (_sortField == "property") {
        cmp = a["building"].toString().compareTo(b["building"].toString());
      } else if (_sortField == "addedby") {
        cmp = a["addedBy"].toString().compareTo(b["addedBy"].toString());
      } else if (_sortField == "active") {
        cmp = a["active"].toString().compareTo(b["active"].toString());
      } else {
        cmp = 0;
      }
      return _sortAsc ? cmp : -cmp;
    });

    int startIndex = _currentPage * _rowsPerPage;
    int endIndex = (startIndex + _rowsPerPage > filtered.length)
        ? filtered.length
        : startIndex + _rowsPerPage;
    List<Map<String, dynamic>> paginated =
        filtered.sublist(startIndex, endIndex);

    return Scaffold(
      backgroundColor: CommonColors.white,
      // appBar: CommonAppBar(
      //   title: 'Residential Master',
      //   isbackVisible: false,
      // ),
      body: Column(
        children: [
          // 🔍 Search + Rows per page
          SizedBox(
            height: 10,
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              children: [
                const SizedBox(width: 8),
                // Search field
                Expanded(
                  child: TextField(
                    controller: _searchController,
                    onChanged: (_) => setState(() {}),
                    decoration: InputDecoration(
                      hintText: "Search",
                      labelStyle: TextStyle(
                        color: CommonColors.hintGrey,
                      ),
                      hintStyle: TextStyle(
                        color: CommonColors.hintGrey,
                      ),
                      prefixIcon:
                          Icon(Icons.search, color: CommonColors.hintGrey),
                      contentPadding: const EdgeInsets.symmetric(
                          vertical: 8, horizontal: 12),
                      filled: true,
                      fillColor: CommonColors.white,
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: BorderSide(
                            color: CommonColors.hintGrey,
                            width: 0.4), // 👈 default border
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: BorderSide(
                            color: CommonColors.blue,
                            width: 0.4), // 👈 on focus
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                GestureDetector(
                    onTap: () {
                      Navigator.of(routeGlobalKey.currentContext!).push(
                        createSlideFrom70BottomRoute(FilterScreen(), 0.2),
                      );
                    },
                    child: SvgPicture.asset(
                      CommonImagePath.filter,
                      width: 30,
                      height: 30,
                      color: CommonColors.blue,
                    )),
              ],
            ),
          ),
          SizedBox(
            height: 20,
          ),
          // Wrap the whole table in horizontal scroll
          Expanded(
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: SizedBox(
                width: 900, // set min width for your table (adjust as needed)
                child: Column(
                  children: [
                    // Header
                    Container(
                      color: Colors.grey.shade200,
                      padding: const EdgeInsets.symmetric(
                          vertical: 8, horizontal: 12),
                      child: Row(
                        children: [
                          _buildSortableHeader("Sr No", "id", width: 60),
                          _buildSortableHeader("Name", "name", width: 200),
                          _buildSortableHeader("Email Id", "email", width: 200),
                          _buildSortableHeader("Mobile No", "mboile",
                              width: 120),
                          _buildSortableHeader("Roles", "roles", width: 120),
                          _buildSortableHeader("Actions", "actions", width: 80),
                        ],
                      ),
                    ),

                    // List entries
                    Expanded(
                      child: ListView.builder(
                        itemCount: paginated.length,
                        shrinkWrap: true,
                        physics: const ScrollPhysics(),
                        itemBuilder: (context, index) {
                          final item = paginated[index];
                          return Container(
                            padding: const EdgeInsets.symmetric(
                                vertical: 8, horizontal: 12),
                            decoration: BoxDecoration(
                              border: Border(
                                bottom: BorderSide(color: Colors.grey.shade300),
                              ),
                            ),
                            child: Row(
                              children: [
                                SizedBox(
                                    width: 60, child: Text("${item['id']}")),
                                SizedBox(
                                  width: 200,
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                          "${item['name']} (ID: ${item['id']})",
                                          style: const TextStyle(
                                              fontWeight: FontWeight.bold)),
                                      Text("Mobile1: ${item['mobile1']}"),
                                      if (item['mobile2'] != "--")
                                        Text("Mobile2: ${item['mobile2']}"),
                                      Text("Date: ${item['date']}"),
                                    ],
                                  ),
                                ),
                                SizedBox(
                                  width: 200,
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                          "${item['propertyType']} - ${item['area']} sqft"),
                                      Text(
                                          "${item['building']}, ${item['location']}"),
                                    ],
                                  ),
                                ),
                                SizedBox(
                                  width: 120,
                                  child: Text("${item['addedBy']}"),
                                ),
                                SizedBox(
                                  width: 150,
                                  child: Row(
                                    children: [
                                      Expanded(
                                        child: TextField(
                                          controller: TextEditingController(
                                              text: item['reason'])
                                            ..selection =
                                                TextSelection.fromPosition(
                                              TextPosition(
                                                  offset:
                                                      item['reason']?.length ??
                                                          0),
                                            ),
                                          onChanged: (val) {
                                            setState(() {
                                              item['reason'] =
                                                  val; // save reason in list
                                            });
                                          },
                                          decoration: InputDecoration(
                                            hintText: "Reason",
                                            labelStyle: TextStyle(
                                                color: CommonColors.hintGrey),
                                            hintStyle: TextStyle(
                                                color: CommonColors.hintGrey),
                                            contentPadding:
                                                const EdgeInsets.symmetric(
                                                    vertical: 4,
                                                    horizontal: 12),
                                            filled: true,
                                            fillColor: CommonColors.white,
                                            enabledBorder: OutlineInputBorder(
                                              borderRadius:
                                                  BorderRadius.circular(8),
                                              borderSide: BorderSide(
                                                  color: CommonColors.hintGrey,
                                                  width: 0.4),
                                            ),
                                            focusedBorder: OutlineInputBorder(
                                              borderRadius:
                                                  BorderRadius.circular(8),
                                              borderSide: BorderSide(
                                                  color: CommonColors.blue,
                                                  width: 0.4),
                                            ),
                                          ),
                                        ),
                                      ),
                                      const SizedBox(width: 8),
                                      GestureDetector(
                                        onTapDown: (details) {
                                          _showCustomMenu(
                                              details.globalPosition, item);
                                        },
                                        child: Icon(Icons.more_vert,
                                            color: CommonColors.blue),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          Padding(
            padding: const EdgeInsets.only(left: 10, right: 10, bottom: 10),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                DropdownButton<int>(
                  value: _rowsPerPage,
                  items: [5, 10, 20]
                      .map((e) => DropdownMenuItem<int>(
                          value: e, child: Text("show $e")))
                      .toList(),
                  onChanged: (val) {
                    if (val != null) {
                      setState(() {
                        _rowsPerPage = val;
                        _currentPage = 0;
                      });
                    }
                  },
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    IconButton(
                      icon: const Icon(Icons.chevron_left),
                      onPressed: _currentPage > 0
                          ? () => setState(() => _currentPage--)
                          : null,
                    ),
                    Text(
                        "${_currentPage + 1} / ${(filtered.length / _rowsPerPage).ceil()}"),
                    IconButton(
                      icon: const Icon(Icons.chevron_right),
                      onPressed: endIndex < filtered.length
                          ? () => setState(() => _currentPage++)
                          : null,
                    ),
                  ],
                ),
              ],
            ),
          ),
          // ⏩ Pagination Controls
        ],
      ),

      // ➕ Add button

      floatingActionButton: Padding(
        padding: const EdgeInsets.only(bottom: 40),
        child: SpeedDial(
          foregroundColor: CommonColors.white,
          icon: Icons.add,
          activeIcon: Icons.close,
          backgroundColor: CommonColors.blue,
          children: [
            SpeedDialChild(
              child: const Icon(Icons.person_add, color: CommonColors.white),
              backgroundColor: CommonColors.blue,
              label: 'Add User',
              onTap: () {
                Navigator.push(
                    routeGlobalKey.currentContext!,
                    MaterialPageRoute(
                        builder: (context) => AddUserScreen(
                              title: UserRole.user.displayName,
                              LabelTitle: "Add User",
                            )));
              },
            ),
          ],
        ),
      ),
    );
  }

  void _showCustomMenu(Offset tapPosition, Map<String, dynamic> item) {
    showMenu(
      context: context,
      position: RelativeRect.fromLTRB(
        tapPosition.dx,
        tapPosition.dy,
        0,
        0,
      ),
      elevation: 8,
      color: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      items: [
        PopupMenuItem(
          value: "edit",
          child: Text("Edit", style: TextStyle(fontWeight: FontWeight.w500)),
        ),
        PopupMenuItem(
          value: "delete",
          child: Text("Delete", style: TextStyle(fontWeight: FontWeight.w500)),
        ),
      ],
    ).then((value) {
      if (value == "edit") {
        _showSnack("Edit ${item['name']}");
      } else if (value == "delete") {
        setState(() {
          _sellers.removeWhere((loc) => loc["id"] == item["id"]);
        });
        _showSnack("Deleted ${item['name']}");
      }
    });
  }

  void _showSnack(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
  }

  Widget _buildSortableHeader(String title, String field, {double? width}) {
    Widget child = InkWell(
      onTap: () {
        setState(() {
          if (_sortField == field) {
            _sortAsc = !_sortAsc;
          } else {
            _sortField = field;
            _sortAsc = true;
          }
        });
      },
      child: Row(
        children: [
          Flexible(
            child: Text(
              title,
              style: const TextStyle(fontWeight: FontWeight.bold),
              overflow: TextOverflow.ellipsis,
            ),
          ),
          Icon(
            _sortAsc ? Icons.arrow_drop_up : Icons.arrow_drop_down,
          ),
        ],
      ),
    );

    // Apply width if provided
    if (width != null) {
      return SizedBox(width: width, child: child);
    } else {
      return Flexible(child: child);
    }
  }
}
