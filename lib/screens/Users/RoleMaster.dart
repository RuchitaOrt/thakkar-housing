import 'package:flutter/material.dart';
import 'package:flutter_speed_dial/flutter_speed_dial.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';

import 'package:thakker_housing/Provider/role_provider.dart';

import 'package:thakker_housing/Utils/commoncolors.dart';
import 'package:thakker_housing/Utils/commonimages.dart';

import 'package:thakker_housing/main.dart';
import 'package:thakker_housing/model/GetRoleListResponse.dart';
import 'package:thakker_housing/screens/AddRolesheet.dart';

import 'package:thakker_housing/screens/FilterScreen.dart';

import 'package:thakker_housing/widgets/createSlideFromLeftRoute.dart';

class RoleMaster extends StatefulWidget {
  static const String route = "/roleScreen";
  @override
  _roleMastercreenState createState() => _roleMastercreenState();
}

class _roleMastercreenState extends State<RoleMaster> {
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
      Provider.of<RoleProvider>(context, listen: false)
          .getRoleListAPI();
    });
  }
  @override
  Widget build(BuildContext context) {
    return Consumer<RoleProvider>(builder: (context, provider, child) {
      // Get API data
      List<RoleData> roleList = provider.roleList ?? [];

      // Filter by search
      // List<RoleData> filtered = roleList
      //     .where((b) => b.roleName!
      //         .toLowerCase()
      //         .contains(_searchController.text.toLowerCase()))
      //     .toList();
 String query = _searchController.text.toLowerCase().trim();
List<RoleData> filtered = roleList.where((b) {
  return (b.roleName?.toLowerCase().contains(query) ?? false) 
        ;
}).toList();
      // Sort
      filtered.sort((a, b) {
        int cmp;
        switch (_sortField) {
          case "srNo":
            cmp = a.srNo!.compareTo(b.srNo!);
            break;
          case "name":
            cmp = a.roleName!.compareTo(b.roleName!);
            break;
          case "status":
            cmp = (a.status.toString() ?? '').compareTo(b.status.toString() ?? '');
            break;
          case "addedby":
            cmp = (a.createdby ?? '').compareTo(b.createdby ?? '');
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
      List<RoleData> paginated =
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
                        contentPadding:
                            const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
                        filled: true,
                        fillColor: CommonColors.white,
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide:
                              BorderSide(color: CommonColors.hintGrey, width: 0.4),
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
              child: roleList.isEmpty
                  ? provider.isRoleListLoading
                      ? Center(child: CircularProgressIndicator())
                      : Center(child: Text("No Roles found"))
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
                                  _buildSortableHeader("Sr No", "srNo", width: 60),
                                  _buildSortableHeader("Role Name", "name",
                                      width: 200),
                                  
                                  _buildSortableHeader("Status", "status",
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
                                        SizedBox(width: 60, child: Text("${item.srNo}")),
                                        SizedBox(
                                          width: 200,
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Text("${item.roleName}",
                                                  style: const TextStyle(
                                                      fontWeight: FontWeight.bold)),
                                              
                                            ],
                                          ),
                                        ),
                                       SizedBox(
                                        width: 120,
                                         child: Transform.scale(
                                           scale: 0.8, // reduce overall size
                                           child: Switch(
                                             activeColor: CommonColors.blue,
                                             value: item.status==0?false:true,
                                             onChanged: (val) {
                                               setState(() {
                                                 item.status = val ? 1 : 0;
                                                  Provider.of<RoleProvider>(context, listen: false)
          .getRoleStatusChangewData(item.roleId.toString());
                                                 
                                               });
                                             },
                                           ),
                                         ),
                                       ),
                                        GestureDetector(
                                                onTapDown: (details) {
                                                  _showCustomMenu(
                                                      details.globalPosition, item,item.roleId.toString());
                                                },
                                                child: Icon(Icons.more_vert,
                                                    color: CommonColors.blue),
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
                        .map((e) =>
                            DropdownMenuItem<int>(value: e, child: Text("show $e")))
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
                child: const Icon(Icons.person_add, color: CommonColors.white),
                backgroundColor: CommonColors.blue,
                label: 'Add Role',
                onTap: () {
                      showModalBottomSheet(
                          
                          backgroundColor: CommonColors.white,
                          context: context,
                          shape: const RoundedRectangleBorder(
                            borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
                          ),
                          isScrollControlled: true,
                          builder: (_) =>   ChangeNotifierProvider(
                                              create: (_) =>
                                                  RoleProvider(),
                                              child: LayoutBuilder(
                                                builder:
                                                    (context, constraints) {
                                                  double maxHeight =
                                                      MediaQuery.of(context)
                                                              .size
                                                              .height *
                                                          0.7;
                                                  return ConstrainedBox(
                                                    constraints: BoxConstraints(
                                                      maxHeight: maxHeight,
                                                    ),
                                                    child:
                                                        SingleChildScrollView(
                                                      child:
                                                          AddRoleSheet(),
                                                    ),
                                                  );
                                                },
                                              )),
                        );
                  // Navigator.push(
                  //     routeGlobalKey.currentContext!,
                  //     MaterialPageRoute(
                  //         builder: (context) => AddRolesheet(
                  //            )));
                },
              ),
            ],
          ),
        ),
      );
    });
  }
 void _showCustomMenu(Offset tapPosition, RoleData item,String id) {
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
    ).then((value) async {
      if (value == "edit") {
      //   Provider.of<RoleProvider>(context, listen: false)
      //     .getRoleViewData(id).then((onValue)
      //     {
      // showModalBottomSheet(
                          
      //                     backgroundColor: CommonColors.white,
      //                     context: context,
      //                     shape: const RoundedRectangleBorder(
      //                       borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      //                     ),
      //                     isScrollControlled: true,
      //                     builder: (_) =>   ChangeNotifierProvider(
      //                                         create: (_) =>
      //                                             RoleProvider(),
      //                                         child: LayoutBuilder(
      //                                           builder:
      //                                               (context, constraints) {
      //                                             double maxHeight =
      //                                                 MediaQuery.of(context)
      //                                                         .size
      //                                                         .height *
      //                                                     0.7;
      //                                             return ConstrainedBox(
      //                                               constraints: BoxConstraints(
      //                                                 maxHeight: maxHeight,
      //                                               ),
      //                                               child:
      //                                                   SingleChildScrollView(
      //                                                 child:
      //                                                     AddRolesheet(),
      //                                               ),
      //                                             );
      //                                           },
      //                                         )),
      //                   );
          // });
            final provider = Provider.of<RoleProvider>(context, listen: false);

await provider.getRoleViewData(id); // Wait until data is loaded

showModalBottomSheet(
  context: context,
  isScrollControlled: true,
  builder: (_) => const AddRoleSheet(),
);

      } else if (value == "delete") {
        Provider.of<RoleProvider>(context, listen: false)
            .roleList!
            .removeWhere((loc) => loc.roleId == item.roleId);
        setState(() {});
        _showSnack("Deleted ${item.roleName}");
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
  