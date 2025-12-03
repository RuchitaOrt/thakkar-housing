import 'dart:io';
import 'package:excel/excel.dart';
import 'package:file_picker/file_picker.dart';
import 'package:thakker_housing/enum/UserRole.dart';

Future<List<Map<String, dynamic>>> importFromExcel(
    ExcelType type) async {
  List<Map<String, dynamic>> newRows = [];

  FilePickerResult? result = await FilePicker.platform.pickFiles(
    type: FileType.custom,
    allowedExtensions: ['xlsx', 'xls'],
  );

  if (result == null) return newRows; // user canceled
  File file = File(result.files.single.path!);
  var bytes = await file.readAsBytes();
  var excel = Excel.decodeBytes(bytes);

  String sheetName = excel.sheets.keys.first;
  Sheet sheet = excel[sheetName];

  if (sheet.maxRows == 0) return newRows;

  // Read headers
  List<String> headers = sheet.row(0).map((cell) {
    return cell?.value?.toString().trim() ?? '';
  }).toList();

  // Check mandatory columns
  List<String> requiredCols = mandatoryColumns[type] ?? [];
  for (String col in requiredCols) {
    if (!headers.contains(col)) {
      throw Exception("Missing mandatory column: $col");
    }
  }

  // Read data rows
  for (int rowIndex = 1; rowIndex < sheet.maxRows; rowIndex++) {
    List<Data?> row = sheet.row(rowIndex);
    Map<String, dynamic> rowMap = {};

    for (int colIndex = 0; colIndex < headers.length; colIndex++) {
      String key = headers[colIndex];
      var cell = colIndex < row.length ? row[colIndex] : null;
      rowMap[key] = cell?.value;
    }

    // Skip row if mandatory fields are empty
    bool valid = requiredCols.every((col) =>
        rowMap[col] != null && rowMap[col].toString().trim().isNotEmpty);

    if (valid) newRows.add(rowMap);
  }

  return newRows;
}

// import 'dart:io';
// import 'package:excel/excel.dart';
// import 'package:file_picker/file_picker.dart';
// Future<List<Map<String, dynamic>>> importFromExcel() async {
//   List<Map<String, dynamic>> newRows = [];

//   try {
//     FilePickerResult? result = await FilePicker.platform.pickFiles(
//       type: FileType.custom,
//       allowedExtensions: ['xlsx', 'xls'],
//     );

//     if (result == null) return newRows;

//     File file = File(result.files.single.path!);
//     var bytes = await file.readAsBytes();
//     var excel = Excel.decodeBytes(bytes);

//     String sheetName = excel.sheets.keys.first;
//     Sheet sheet = excel[sheetName]!;

//     Map<String, String> headerMapping = {
//       "ID": "id",
//       "Name": "name",
//       "Mobile 1": "mobile1",
//       "Mobile 2": "mobile2",
//       "Date": "date",
//       "Property Type": "propertyType",
//       "Area": "area",
//       "Building": "building",
//       "Location": "location",
//       "Added By": "addedBy",
//       "Active": "active",
//       "Reason": "reason",
//     };

//     List<String> headers = [];
//     if (sheet.maxRows > 0) {
//       for (var cell in sheet.row(0)) {
//         headers.add(cell?.value?.toString().trim() ?? "");
//       }
//     }

//     for (int rowIndex = 1; rowIndex < sheet.maxRows; rowIndex++) {
//       Map<String, dynamic> rowMap = {};
//       List<Data?> row = sheet.row(rowIndex);

// for (int colIndex = 0; colIndex < headers.length; colIndex++) {
//   String excelHeader = headers[colIndex];
//   String key = headerMapping[excelHeader] ?? excelHeader;

//   var cell = colIndex < row.length ? row[colIndex] : null;
//   dynamic value = cell?.value; // value is already int, double, String, bool or null

//   // Ensure all values are proper Dart types
//   if (value != null) {
//     if (value is! String && value is! int && value is! double && value is! bool) {
//       value = value.toString();
//     }
//   }

//   rowMap[key] = value;
// }

//       if (rowMap.values.any((v) => v != null && v.toString().trim().isNotEmpty)) {
//         newRows.add(rowMap);
//       }
//     }
//   } catch (e) {
//     print("Import failed: $e");
//   }

//   return newRows;
// }
