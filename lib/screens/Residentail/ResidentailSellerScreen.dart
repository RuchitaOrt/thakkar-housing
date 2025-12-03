import 'package:flutter/material.dart';
import 'package:flutter_speed_dial/flutter_speed_dial.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';
import 'package:thakker_housing/Provider/app_provider.dart';

import 'package:thakker_housing/Utils/commoncolors.dart';
import 'package:thakker_housing/Utils/commonimages.dart';
import 'package:thakker_housing/enum/UserRole.dart';
import 'package:thakker_housing/main.dart';
import 'package:thakker_housing/model/ResidentialSellerGetUserListResponse.dart';

import 'package:thakker_housing/screens/AddSellerScreen.dart';
import 'package:thakker_housing/screens/FilterScreen.dart';
import 'package:thakker_housing/widgets/createSlideFromLeftRoute.dart';

class ResidentailSellerScreen extends StatefulWidget {
  static const String route = "/sellerScreen";
  @override
  _SellerScreenState createState() => _SellerScreenState();
}

class _SellerScreenState extends State<ResidentailSellerScreen> {
  TextEditingController _searchController = TextEditingController();

 
  int _rowsPerPage = 5;
  int _currentPage = 0;
  String _sortField = "id";
  bool _sortAsc = true;

  @override
  void initState() {
    super.initState();
    // Fetch commercial buyers from provider
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      Provider.of<AppProvider>(context, listen: false)
          .getResidentialSellerListAPI();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<AppProvider>(builder: (context, provider, child) {
      // Get API data
      List<ResidentialSellerData> seller = provider.resSellerList ?? [];

      // Filter by search
      // List<ResidentialSellerData> filtered = seller
      //     .where((b) => b.name!
      //         .toLowerCase()
      //         .contains(_searchController.text.toLowerCase()))
      //     .toList();
 String query = _searchController.text.toLowerCase().trim();
List<ResidentialSellerData> filtered = seller.where((b) {
  return (b.name?.toLowerCase().contains(query) ?? false) ||
         (b.type?.toLowerCase().contains(query) ?? false) ||
         (b.buildingName?.toLowerCase().contains(query) ?? false) ||
         (b.location?.toLowerCase().contains(query) ?? false) ||
         (b.mobileNo1?.toLowerCase().contains(query) ?? false) ||
         (b.mobileNo2?.toLowerCase().contains(query) ?? false) ||
         (b.date?.toLowerCase().contains(query) ?? false);
}).toList();
      // Sort
      filtered.sort((a, b) {
        int cmp;
        switch (_sortField) {
          case "srNo":
            cmp = a.srNo!.compareTo(b.srNo!);
            break;
          case "name":
            cmp = a.name!.compareTo(b.name!);
            break;
          case "property":
            cmp = (a.type ?? '').compareTo(b.type ?? '');
            break;
          case "addedby":
            cmp = (a.createdBy ?? '').compareTo(b.createdBy ?? '');
            break;
          default:
            cmp = 0;
        }
        return _sortAsc ? cmp : -cmp;
      });

      int startIndex = _currentPage * _rowsPerPage;
      int endIndex = (startIndex + _rowsPerPage > filtered.length)
          ? filtered.length
          : startIndex + _rowsPerPage;
      List<ResidentialSellerData> paginated =
          filtered.sublist(startIndex, endIndex);

      return Scaffold(
        backgroundColor: CommonColors.white,
        body: Column(
          children: [
            SizedBox(height: 10),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                children: [
                  const SizedBox(width: 8),
                  Expanded(
                    child: TextField(
                      controller: _searchController,
                      onChanged: (_) => setState(() {}),
                      decoration: InputDecoration(
                        hintText: "Search",
                        labelStyle: TextStyle(color: CommonColors.hintGrey),
                        hintStyle: TextStyle(color: CommonColors.hintGrey),
                        prefixIcon:
                            Icon(Icons.search, color: CommonColors.hintGrey),
                        contentPadding: const EdgeInsets.symmetric(
                            vertical: 8, horizontal: 12),
                        filled: true,
                        fillColor: CommonColors.white,
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: BorderSide(
                              color: CommonColors.hintGrey, width: 0.4),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide:
                              BorderSide(color: CommonColors.blue, width: 0.4),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  GestureDetector(
                    onTap: () {
                      Navigator.of(routeGlobalKey.currentContext!).push(
                          createSlideFrom70BottomRoute(FilterScreen(), 0.2));
                    },
                    child: SvgPicture.asset(
                      CommonImagePath.filter,
                      width: 30,
                      height: 30,
                      color: CommonColors.blue,
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 20),
            Expanded(
              child: seller.isEmpty
                  ? provider.isComSellerLoading
                      ? Center(child: CircularProgressIndicator())
                      : Center(child: Text("No Seller found"))
                  : SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: SizedBox(
                        width: 900,
                        child: Column(
                          children: [
                            Container(
                              color: Colors.grey.shade200,
                              padding: const EdgeInsets.symmetric(
                                  vertical: 8, horizontal: 12),
                              child: Row(
                                children: [
                                  _buildSortableHeader("Sr No", "srNo",
                                      width: 60),
                                  _buildSortableHeader("Client Details", "name",
                                      width: 200),
                                  _buildSortableHeader(
                                      "Property Details", "property",
                                      width: 200),
                                  _buildSortableHeader("Added By", "addedby",
                                      width: 120),
                                  _buildSortableHeader("Actions", "actions",
                                      width: 80),
                                ],
                              ),
                            ),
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
                                        bottom: BorderSide(
                                            color: Colors.grey.shade300),
                                      ),
                                    ),
                                    child: Row(
                                      children: [
                                        SizedBox(
                                            width: 60,
                                            child: Text("${item.srNo}")),
                                        SizedBox(
                                          width: 200,
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Text("Name: ${item.name}",
                                                  style: const TextStyle(
                                                      fontWeight:
                                                          FontWeight.bold)),
                                              Text(
                                                  "Mobile1: ${item.mobileNo1 ?? ''}"),
                                              if (item.mobileNo2 != null &&
                                                  item.mobileNo2!.isNotEmpty)
                                                Text(
                                                    "Mobile2: ${item.mobileNo2}"),
                                              Text("Date: ${item.date ?? ''}"),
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
                                                  "Property Type Room: ${item.type ?? ''}"),
                                              Text(
                                                  "Location: ${item.location ?? ''}"),
                                              Text(
                                                  "Type Area (sqft) - ${item.area ?? ''} sqft"),
                                              Text(
                                                  "Building Name - ${item.buildingName ?? ''}"),
                                            ],
                                          ),
                                        ),
                                        SizedBox(
                                          width: 120,
                                          child:
                                              Text("${item.createdBy ?? ''}"),
                                        ),
                                        SizedBox(
                                          width: 150,
                                          child: Row(
                                            children: [
                                              Expanded(
                                                child: TextField(
                                                  controller:
                                                      TextEditingController(
                                                          text: item.remarks ??
                                                              '')
                                                        ..selection =
                                                            TextSelection
                                                                .fromPosition(
                                                          TextPosition(
                                                              offset: item
                                                                      .remarks
                                                                      ?.length ??
                                                                  0),
                                                        ),
                                                  onChanged: (val) {
                                                    setState(() {
                                                      // item.i = val;
                                                    });
                                                  },
                                                  decoration: InputDecoration(
                                                    hintText: "Reason",
                                                    labelStyle: TextStyle(
                                                        color: CommonColors
                                                            .hintGrey),
                                                    hintStyle: TextStyle(
                                                        color: CommonColors
                                                            .hintGrey),
                                                    contentPadding:
                                                        const EdgeInsets
                                                            .symmetric(
                                                            vertical: 4,
                                                            horizontal: 12),
                                                    filled: true,
                                                    fillColor:
                                                        CommonColors.white,
                                                    enabledBorder:
                                                        OutlineInputBorder(
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              8),
                                                      borderSide: BorderSide(
                                                          color: CommonColors
                                                              .hintGrey,
                                                          width: 0.4),
                                                    ),
                                                    focusedBorder:
                                                        OutlineInputBorder(
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              8),
                                                      borderSide: BorderSide(
                                                          color:
                                                              CommonColors.blue,
                                                          width: 0.4),
                                                    ),
                                                  ),
                                                ),
                                              ),
                                              const SizedBox(width: 8),
                                              GestureDetector(
                                                onTapDown: (details) {
                                                  _showCustomMenu(
                                                      details.globalPosition,
                                                      item,item.id.toString());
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
          ],
        ),
        floatingActionButton: Padding(
          padding: const EdgeInsets.only(bottom: 40),
          child: SpeedDial(
            foregroundColor: CommonColors.white,
            icon: Icons.add,
            activeIcon: Icons.close,
            backgroundColor: CommonColors.blue,
            children: [
              SpeedDialChild(
                child:
                    const Icon(Icons.file_download, color: CommonColors.white),
                backgroundColor: Colors.green,
                label: 'Import',
                onTap: () {},
              ),
              SpeedDialChild(
                child: const Icon(Icons.file_upload, color: CommonColors.white),
                backgroundColor: Colors.orange,
                label: 'Export',
                onTap: () {},
              ),
              SpeedDialChild(
                child: const Icon(Icons.person_add, color: CommonColors.white),
                backgroundColor: CommonColors.blue,
                label: 'Add Seller',
                onTap: () {
                  Navigator.push(
                      routeGlobalKey.currentContext!,
                      MaterialPageRoute(
                          builder: (context) => AddsellerScreen(
                              title: UserRole.residentialSeller.displayName,
                              LabelTitle: "Add Seller",isEdit: false,id: "")));
                },
              ),
            ],
          ),
        ),
      );
    });
  }

  void _showCustomMenu(Offset tapPosition, ResidentialSellerData item,String id) {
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
         Navigator.push(
                      routeGlobalKey.currentContext!,
                      MaterialPageRoute(
                          builder: (context) => AddsellerScreen(
                              title: UserRole.residentialSeller.displayName,
                              LabelTitle: "Add Seller",isEdit: true,id:id)));
      } else if (value == "delete") {
        Provider.of<AppProvider>(context, listen: false)
            .comBuyerList!
            .removeWhere((loc) => loc.id == item.id);
        setState(() {});
        _showSnack("Deleted ${item.name}");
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
