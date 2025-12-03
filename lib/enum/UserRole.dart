enum UserRole {
  residentialLicensor,
  residentialLicensee,
  residentialSeller,
  residentialBuyer,
  commercialLicensor,
  commercialLicensee,
  commercialSeller,
  commercialBuyer,
  user,
  role
}

extension UserRoleExtension on UserRole {
  String get displayName {
    switch (this) {
      case UserRole.residentialLicensor:
        return "Residential Licensor";
      case UserRole.residentialLicensee:
        return "Residential Licensee";
      case UserRole.residentialSeller:
        return "Residential Seller";
      case UserRole.residentialBuyer:
        return "Residential Buyer";
      case UserRole.commercialLicensor:
        return "Commercial Licensor";
      case UserRole.commercialLicensee:
        return "Commercial Licensee";
      case UserRole.commercialSeller:
        return "Commercial Seller";
      case UserRole.commercialBuyer:
        return "Commercial Buyer";
         case UserRole.user:
        return "User Master";
         case UserRole.role:
        return "Role Master";
    }
  }
}
enum ExcelType { licensor, licensee, seller, buyer }

Map<ExcelType, List<String>> mandatoryColumns = {
  ExcelType.licensor: [
    "Date",
    "Name",
    "Building Name",
    "Flat No",
    "Mobile 1",
    "Area(Sq ft)",
    "Furnish Type",
    "Location",
    "Property Type",
    "Remarks",
  ],
  //  TextCellValue("ID"),
  //      TextCellValue("Name"),
  //      TextCellValue("Mobile 1"),
  //      TextCellValue("Mobile 2"),
  //      TextCellValue("Date"),
  //      TextCellValue("Property Type"),
  //      TextCellValue("Area"),
  //      TextCellValue("Building"),
  //      TextCellValue("Location"),
  //      TextCellValue("Added By"),
  //      TextCellValue("Active"),
  //      TextCellValue("Reason"),
  ExcelType.licensee: [
    "Date",
    "Name",
    "Mobile NO.1",
    "Area(Sq ft)",
    "Property Type",
    "Location",
  ],
  ExcelType.seller: [
    "Date",
    "Name",
    "Building Name",
    "AptNo",
    "Mobile NO.1",
    "Area(Sq ft)",
    "Property Type",
    "Location",
    "Price",
  ],
  ExcelType.buyer: [
    "Date",
    "Name",
    "Mobile NO.1",
    "Area(Sq ft)",
    "Property Type",
    "Location",
  ],
};
