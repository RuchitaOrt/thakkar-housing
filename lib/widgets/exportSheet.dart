import 'package:excel/excel.dart';
import 'package:flutter/material.dart';
import 'package:open_filex/open_filex.dart';
import 'package:thakker_housing/enum/UserRole.dart';
import 'package:thakker_housing/main.dart';

Future<void> exportToExcel(List<Map<String, dynamic>> data, ExcelType type) async {
  try {
    var excel = Excel.createExcel();
    Sheet sheet = excel['Sheet1'];

    // Get columns for this type
    List<String> columns = List.from(mandatoryColumns[type]!);

    // Add optional columns if needed
    data.first.keys.forEach((key) {
      if (!columns.contains(key)) columns.add(key);
    });

    // Header — convert to TextCellValue
    sheet.appendRow(columns.map((col) => TextCellValue(col)).toList());

    // Define which columns should be treated as integers
    List<String> intColumns = ['id', 'area', 'flatNo', 'price']; // add other numeric columns as needed

    // Rows
    for (var row in data) {
      List<CellValue?> rowData = columns.map((col) {
        var val = row[col];

        if (val == null) return TextCellValue("");

        // Handle integer columns
        if (intColumns.contains(col)) {
          int? intVal;
          if (val is int) {
            intVal = val;
          } else {
            intVal = int.tryParse(val.toString());
          }
          return IntCellValue(intVal ?? 0);
        }

        // Handle double values
        if (val is double) return DoubleCellValue(val);

        // Fallback to text
        return TextCellValue(val.toString());
      }).toList();

      sheet.appendRow(rowData);
    }

    // Save file
    final fileBytes = excel.encode();
    if (fileBytes != null) {
      String filePath =
          "/storage/emulated/0/Download/${type.name}_${DateTime.now().millisecondsSinceEpoch}.xlsx";
      // final file = File(filePath)
      //   ..createSync(recursive: true)
      //   ..writeAsBytesSync(fileBytes);

      ScaffoldMessenger.of(routeGlobalKey.currentContext!).showSnackBar(
        SnackBar(content: Text("Excel saved: ${type.name} in Downloads")),
      );

      // Open file
      await OpenFilex.open(filePath);
    }
  } catch (e) {
    ScaffoldMessenger.of(routeGlobalKey.currentContext!).showSnackBar(
      SnackBar(content: Text("Export failed: $e")),
    );
  }
}

// Future<void> exportToExcel(List<Map<String, dynamic>> data, ExcelType type) async {
//   try{
//   var excel = Excel.createExcel();
//   Sheet sheet = excel['Sheet1'];

//   // Get columns for this type
//   List<String> columns = mandatoryColumns[type]!;

//   // Add optional columns if needed
//   data.first.keys.forEach((key) {
//     if (!columns.contains(key)) columns.add(key);
//   });

//   // Header — convert to TextCellValue
//   sheet.appendRow(columns.map((col) => TextCellValue(col)).toList());

//   // Rows
//   for (var row in data) {
//     List<CellValue?> rowData = columns.map((col) {
//       var val = row[col];
//       if (val == null) return TextCellValue("");
//       if (val is int) return IntCellValue(val);
//       if (val is double) return DoubleCellValue(val);
//       return TextCellValue(val.toString());
//     }).toList();

//     sheet.appendRow(rowData);
//   }

//   // Save file
//   final fileBytes = excel.encode();
//   if (fileBytes != null) {
//     String filePath = "/storage/emulated/0/Download/${type.name}_${DateTime.now().millisecondsSinceEpoch}.xlsx";
//     File(filePath)
//       ..createSync(recursive: true)
//       ..writeAsBytesSync(fileBytes);

          
//     if (fileBytes != null) {
//       final file = File(filePath);
//       await file.writeAsBytes(fileBytes);

//       ScaffoldMessenger.of(routeGlobalKey.currentContext!).showSnackBar(
//         SnackBar(content: Text("Excel saved: sellers_export.xlsx in Downloads")),
//       );

//       // 🔹 Open file
//       await OpenFilex.open(filePath);
//     }
//    }} catch (e) {
//     ScaffoldMessenger.of(routeGlobalKey.currentContext!).showSnackBar(
//       SnackBar(content: Text("Export failed: $e")),
//     );
//   }
// }

// Future<void> exportToExcel(List<Map<String, dynamic>> sellers) async {
 
//   try {
//     // 🔹 Request storage permission
//      if (Platform.isAndroid) {
//       if (await Permission.storage.isDenied ||
//           await Permission.videos.isDenied ||
//           await Permission.photos.isDenied) {
//         await [
//           Permission.storage,
//           Permission.photos,
//           Permission.videos,
//         ].request();
//       }
//     }

//     // Check again after request
//     if (await Permission.storage.isGranted ||
//         await Permission.photos.isGranted ||
//         await Permission.videos.isGranted) {
//       // proceed
//     } else {
//       ScaffoldMessenger.of(routeGlobalKey.currentContext!).showSnackBar(
//         const SnackBar(content: Text("Storage permission denied")),
//       );
//       return;
//     }

//     // 🔹 Create Excel file
// var excel = Excel.createExcel();

// // Make sure default Sheet1 is deleted
// Sheet sheetObject = excel['Sheet1']; 
//     // 🔹 Add header row (wrap with TextCellValue)

//     sheetObject.appendRow([
//        TextCellValue("ID"),
//        TextCellValue("Name"),
//        TextCellValue("Mobile 1"),
//        TextCellValue("Mobile 2"),
//        TextCellValue("Date"),
//        TextCellValue("Property Type"),
//        TextCellValue("Area"),
//        TextCellValue("Building"),
//        TextCellValue("Location"),
//        TextCellValue("Added By"),
//        TextCellValue("Active"),
//        TextCellValue("Reason"),
//     ]);

//     // 🔹 Add data rows
//     for (var seller in sellers) {
//       sheetObject.appendRow([
//         TextCellValue(seller['id'].toString()), // numbers as IntCellValue
//         TextCellValue(seller['name'].toString()),
//         TextCellValue(seller['mobile1'].toString()),
//         TextCellValue(seller['mobile2'].toString()),
//         TextCellValue(seller['date'].toString()),
//         TextCellValue(seller['propertyType'].toString()),
//         TextCellValue(seller['area'].toString()),
//         TextCellValue(seller['building'].toString()),
//         TextCellValue(seller['location'].toString()),
//         TextCellValue(seller['addedBy'].toString()),
//         TextCellValue(seller['active'].toString()),
//         TextCellValue(seller['reason'] ?? ""),
//       ]);
//     }

//     // 🔹 Save file in Downloads
//     final directory = Directory("/storage/emulated/0/Download");
//     String filePath = "${directory.path}/sellers_export_9oct2025.xlsx";

//     final fileBytes = excel.encode();
//     if (fileBytes != null) {
//       final file = File(filePath);
//       await file.writeAsBytes(fileBytes);

//       ScaffoldMessenger.of(routeGlobalKey.currentContext!).showSnackBar(
//         SnackBar(content: Text("Excel saved: sellers_export.xlsx in Downloads")),
//       );

//       // 🔹 Open file
//       await OpenFilex.open(filePath);
//     }
//   } catch (e) {
//     ScaffoldMessenger.of(routeGlobalKey.currentContext!).showSnackBar(
//       SnackBar(content: Text("Export failed: $e")),
//     );
//   }
// }
