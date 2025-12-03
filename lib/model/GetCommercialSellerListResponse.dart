
class GetCommercialSellerListResponse {
  final String? message;
  final String? errorCode;
  final int? n;
  final String? status;
  final List<CommercialSellorData>? data;
  final String? token;

  GetCommercialSellerListResponse({
    this.message,
    this.errorCode,
    this.n,
    this.status,
    this.data,
    this.token,
  });

  factory GetCommercialSellerListResponse.fromJson(Map<String, dynamic> json) {
    return GetCommercialSellerListResponse(
      message: json['message'] as String?,
      errorCode: json['errorCode'] as String?,
      n: json['n'] as int?,
      status: json['status'] as String?,
      data: (json['data'] as List?)
          ?.map((e) => CommercialSellorData.fromJson(e))
          .toList(),
      token: json['token'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'message': message,
      'errorCode': errorCode,
      'n': n,
      'status': status,
      'data': data?.map((e) => e.toJson()).toList(),
      'token': token,
    };
  }
}

class CommercialSellorData {
  final int? id;
  final int? srNo;
  final String? name;
  final String? personalEmail;
  final String? companyEmail;
  final String? buildingName;
  final int? area;
  final String? contactNo1;
  final String? contactNo2;
  final String? propertyType;
  final String? location;
  final String? sourceType;
  final String? parking;
  final String? remark;
  final int? unitNo;
  final String? price;
  final int? active;
  final int? status;
  final String? date;
  final String? createdby;
  final int? rowNo;
  final String? errorMessage;

  CommercialSellorData({
    this.id,
    this.srNo,
    this.name,
    this.personalEmail,
    this.companyEmail,
    this.buildingName,
    this.area,
    this.contactNo1,
    this.contactNo2,
    this.propertyType,
    this.location,
    this.sourceType,
    this.parking,
    this.remark,
    this.unitNo,
    this.price,
    this.active,
    this.status,
    this.date,
    this.createdby,
    this.rowNo,
    this.errorMessage,
  });

  factory CommercialSellorData.fromJson(Map<String, dynamic> json) {
    return CommercialSellorData(
      id: json['id'] as int?,
      srNo: json['srNo'] as int?,
      name: json['name'] as String?,
      personalEmail: json['personalEmail'] as String?,
      companyEmail: json['companyEmail'] as String?,
      buildingName: json['buildingName'] as String?,
      area: json['area'] is int
          ? json['area']
          : int.tryParse(json['area']?.toString() ?? '0'),
      contactNo1: json['contactNo1'] as String?,
      contactNo2: json['contactNo2'] as String?,
      propertyType: json['propertyType'] as String?,
      location: json['location'] as String?,
      sourceType: json['sourceType'] as String?,
      parking: json['parking'] as String?,
      remark: json['remark'] as String?,
      unitNo: json['unitNo'] is int
          ? json['unitNo']
          : int.tryParse(json['unitNo']?.toString() ?? '0'),
      price: json['price']?.toString(),
      active: json['active'] is int
          ? json['active']
          : int.tryParse(json['active']?.toString() ?? '0'),
      status: json['status'] is int
          ? json['status']
          : int.tryParse(json['status']?.toString() ?? '0'),
      date: json['date'] as String?,
      createdby: json['createdby'] as String?,
      rowNo: json['rowNo'] as int?,
      errorMessage: json['errorMessage'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'srNo': srNo,
      'name': name,
      'personalEmail': personalEmail,
      'companyEmail': companyEmail,
      'buildingName': buildingName,
      'area': area,
      'contactNo1': contactNo1,
      'contactNo2': contactNo2,
      'propertyType': propertyType,
      'location': location,
      'sourceType': sourceType,
      'parking': parking,
      'remark': remark,
      'unitNo': unitNo,
      'price': price,
      'active': active,
      'status': status,
      'date': date,
      'createdby': createdby,
      'rowNo': rowNo,
      'errorMessage': errorMessage,
    };
  }
}

// class GetCommercialSellerListResponse {
//   final String message;
//   final String errorCode;
//   final String status;
//   final List<SellerData> data;
//   final String token;

//   GetCommercialSellerListResponse({
//     this.message = "",
//     this.errorCode = "",
//     this.status = "",
//     this.data = const [],
//     this.token = "",
//   });

//   factory GetCommercialSellerListResponse.fromJson(Map<String, dynamic> json) {
//     return GetCommercialSellerListResponse(
//       message: json['message']?.toString() ?? "",
//       errorCode: json['errorCode']?.toString() ?? "",
//       status: json['status']?.toString() ?? "",
//       token: json['token']?.toString() ?? "",
//       data: (json['data'] as List?)
//               ?.map((e) => SellerData.fromJson(e as Map<String, dynamic>))
//               .toList() ??
//           [],
//     );
//   }

//   Map<String, dynamic> toJson() {
//     return {
//       'message': message,
//       'errorCode': errorCode,
//       'status': status,
//       'token': token,
//       'data': data.map((e) => e.toJson()).toList(),
//     };
//   }
// }

// class SellerData {
//   final int? id;
//   final int? srNo;
//   final String name;
//   final String personalEmail;
//   final String companyEmail;
//   final String buildingName;
//   final double? area;
//   final String contactNo1;
//   final String contactNo2;
//   final String propertyType;
//   final String location;
//   final String sourceType;
//   final String parking;
//   final String remark;
//   final int? unitNo;
//   final String price;
//   final int? active;
//   final int? status;
//   final String date;
//   final String createdBy;
//   final int? rowNo;
//   final String errorMessage;

//   SellerData({
//     this.id,
//     this.srNo,
//     this.area,
//     this.unitNo,
//     this.active,
//     this.status,
//     this.rowNo,
//     this.name = "",
//     this.personalEmail = "",
//     this.companyEmail = "",
//     this.buildingName = "",
//     this.contactNo1 = "",
//     this.contactNo2 = "",
//     this.propertyType = "",
//     this.location = "",
//     this.sourceType = "",
//     this.parking = "",
//     this.remark = "",
//     this.price = "",
//     this.date = "",
//     this.createdBy = "",
//     this.errorMessage = "",
//   });

//   factory SellerData.fromJson(Map<String, dynamic> json) {
//     return SellerData(
//       id: json['id'] != null ? int.tryParse(json['id'].toString()) : null,
//       srNo: json['srNo'] != null ? int.tryParse(json['srNo'].toString()) : null,
//       area: json['area'] != null ? double.tryParse(json['area'].toString()) : null,
//       unitNo: json['unitNo'] != null ? int.tryParse(json['unitNo'].toString()) : null,
//       active: json['active'] != null ? int.tryParse(json['active'].toString()) : null,
//       status: json['status'] != null ? int.tryParse(json['status'].toString()) : null,
//       rowNo: json['rowNo'] != null ? int.tryParse(json['rowNo'].toString()) : null,
//       name: json['name']?.toString() ?? "",
//       personalEmail: json['personalEmail']?.toString() ?? "",
//       companyEmail: json['companyEmail']?.toString() ?? "",
//       buildingName: json['buildingName']?.toString() ?? "",
//       contactNo1: json['contactNo1']?.toString() ?? "",
//       contactNo2: json['contactNo2']?.toString() ?? "",
//       propertyType: json['propertyType']?.toString() ?? "",
//       location: json['location']?.toString() ?? "",
//       sourceType: json['sourceType']?.toString() ?? "",
//       parking: json['parking']?.toString() ?? "",
//       remark: json['remark']?.toString() ?? "",
//       price: json['price']?.toString() ?? "",
//       date: json['date']?.toString() ?? "",
//       createdBy: json['createdby']?.toString() ?? "",
//       errorMessage: json['errorMessage']?.toString() ?? "",
//     );
//   }

//   Map<String, dynamic> toJson() {
//     return {
//       'id': id,
//       'srNo': srNo,
//       'name': name,
//       'personalEmail': personalEmail,
//       'companyEmail': companyEmail,
//       'buildingName': buildingName,
//       'area': area,
//       'contactNo1': contactNo1,
//       'contactNo2': contactNo2,
//       'propertyType': propertyType,
//       'location': location,
//       'sourceType': sourceType,
//       'parking': parking,
//       'remark': remark,
//       'unitNo': unitNo,
//       'price': price,
//       'active': active,
//       'status': status,
//       'date': date,
//       'createdby': createdBy,
//       'rowNo': rowNo,
//       'errorMessage': errorMessage,
//     };
//   }
// }
