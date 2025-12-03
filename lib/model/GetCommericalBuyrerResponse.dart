class GetCommercialBuyerResponse {
  final String? message;
  final String? errorCode;
  final int? n;
  final String? status;
  final List<CommercialBuyerData>? data;
  final String? token;

  GetCommercialBuyerResponse({
    this.message,
    this.errorCode,
    this.n,
    this.status,
    this.data,
    this.token,
  });

  factory GetCommercialBuyerResponse.fromJson(Map<String, dynamic> json) {
    return GetCommercialBuyerResponse(
      message: json['message'] ?? '',
      errorCode: json['errorCode'] ?? '',
      n: json['n'] ?? 0,
      status: json['status'] ?? '',
      data: (json['data'] as List?)
              ?.map((item) => CommercialBuyerData.fromJson(item))
              .toList() ??
          [],
      token: json['token'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'message': message,
      'errorCode': errorCode,
      'n': n,
      'status': status,
      'data': data?.map((item) => item.toJson()).toList(),
      'token': token,
    };
  }
}

class CommercialBuyerData {
  final int? id;
  final int? srNo;
  final String? name;
  final String? personalEmail;
  final String? companyEmail;
  final String? contactNo1;
  final String? contactNo2;
  final int? area;
  final String? propertyType;
  final String? transactionType;
  final String? sourceType;
  final String? remark;
  final String? parking;
  final String? location;
  final String? date;
  final String? createdby;
  final int? rowNo;
  final String? errorMessage;
  final String? projectIds;
  final String? projectName;

  CommercialBuyerData({
    this.id,
    this.srNo,
    this.name,
    this.personalEmail,
    this.companyEmail,
    this.contactNo1,
    this.contactNo2,
    this.area,
    this.propertyType,
    this.transactionType,
    this.sourceType,
    this.remark,
    this.parking,
    this.location,
    this.date,
    this.createdby,
    this.rowNo,
    this.errorMessage,
    this.projectIds,
    this.projectName,
  });

  factory CommercialBuyerData.fromJson(Map<String, dynamic> json) {
    return CommercialBuyerData(
      id: json['id'] ?? 0,
      srNo: json['srNo'] ?? 0,
      name: json['name'] ?? '',
      personalEmail: json['personalEmail'] ?? '',
      companyEmail: json['companyEmail'] ?? '',
      contactNo1: json['contactNo1'] ?? '',
      contactNo2: json['contactNo2'] ?? '',
      area: json['area'] ?? 0,
      propertyType: json['propertyType'] ?? '',
      transactionType: json['transactionType'] ?? '',
      sourceType: json['sourceType'] ?? '',
      remark: json['remark'] ?? '',
      parking: json['parking'] ?? '',
      location: json['location'] ?? '',
      date: json['date'] ?? '',
      createdby: json['createdby'] ?? '',
      rowNo: json['rowNo'] ?? 0,
      errorMessage: json['errorMessage'] ?? '',
      projectIds: json['projectIds'] ?? '',
      projectName: json['projectName'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'srNo': srNo,
      'name': name,
      'personalEmail': personalEmail,
      'companyEmail': companyEmail,
      'contactNo1': contactNo1,
      'contactNo2': contactNo2,
      'area': area,
      'propertyType': propertyType,
      'transactionType': transactionType,
      'sourceType': sourceType,
      'remark': remark,
      'parking': parking,
      'location': location,
      'date': date,
      'createdby': createdby,
      'rowNo': rowNo,
      'errorMessage': errorMessage,
      'projectIds': projectIds,
      'projectName': projectName,
    };
  }
}

// class GetCommercialBuyerResponse {
//   final String? message;
//   final String? errorCode;
//   final int? n;
//   final String? status;
//   final List<CommercialBuyerData>? data;
//   final String? token;

//   GetCommercialBuyerResponse({
//     this.message,
//     this.errorCode,
//     this.n,
//     this.status,
//     this.data,
//     this.token,
//   });

//   factory GetCommercialBuyerResponse.fromJson(Map<String, dynamic> json) {
//     return GetCommercialBuyerResponse(
//       message: json['message'] as String?,
//       errorCode: json['errorCode']?.toString(),
//       n: json['n'] is int ? json['n'] : int.tryParse(json['n']?.toString() ?? '0'),
//       status: json['status'] as String?,
//       data: (json['data'] as List?)
//           ?.map((e) => CommercialBuyerData.fromJson(e as Map<String, dynamic>))
//           .toList(),
//       token: json['token'] as String?,
//     );
//   }

//   Map<String, dynamic> toJson() {
//     return {
//       'message': message,
//       'errorCode': errorCode,
//       'n': n,
//       'status': status,
//       'data': data?.map((e) => e.toJson()).toList(),
//       'token': token,
//     };
//   }
// }

// class CommercialBuyerData {
//   final int? id;
//   final int? srNo;
//   final String? name;
//   final String? personalEmail;
//   final String? companyEmail;
//   final String? contactNo1;
//   final String? contactNo2;
//   final double? area;
//   final String? propertyType;
//   final String? transactionType;
//   final String? sourceType;
//   final String? remark;
//   final String? parking;
//   final String? location;
//   final String? date;
//   final String? createdby;
//   final int? rowNo;
//   final String? errorMessage;
//   final String? projectIds;
//   final String? projectName;

//   CommercialBuyerData({
//     this.id,
//     this.srNo,
//     this.name,
//     this.personalEmail,
//     this.companyEmail,
//     this.contactNo1,
//     this.contactNo2,
//     this.area,
//     this.propertyType,
//     this.transactionType,
//     this.sourceType,
//     this.remark,
//     this.parking,
//     this.location,
//     this.date,
//     this.createdby,
//     this.rowNo,
//     this.errorMessage,
//     this.projectIds,
//     this.projectName,
//   });

//   factory CommercialBuyerData.fromJson(Map<String, dynamic> json) {
//     return CommercialBuyerData(
//       id: json['id'] is int ? json['id'] : int.tryParse(json['id']?.toString() ?? ''),
//       srNo: json['srNo'] is int ? json['srNo'] : int.tryParse(json['srNo']?.toString() ?? ''),
//       name: json['name']?.toString(),
//       personalEmail: json['personalEmail']?.toString(),
//       companyEmail: json['companyEmail']?.toString(),
//       contactNo1: json['contactNo1']?.toString(),
//       contactNo2: json['contactNo2']?.toString(),
//       area: json['area'] is double
//           ? json['area']
//           : double.tryParse(json['area']?.toString() ?? '0'),
//       propertyType: json['propertyType']?.toString(),
//       transactionType: json['transactionType']?.toString(),
//       sourceType: json['sourceType']?.toString(),
//       remark: json['remark']?.toString(),
//       parking: json['parking']?.toString(),
//       location: json['location']?.toString(),
//       date: json['date']?.toString(),
//       createdby: json['createdby']?.toString(),
//       rowNo: json['rowNo'] is int
//           ? json['rowNo']
//           : int.tryParse(json['rowNo']?.toString() ?? '0'),
//       errorMessage: json['errorMessage']?.toString(),
//       projectIds: json['projectIds']?.toString(),
//       projectName: json['projectName']?.toString(),
//     );
//   }

//   Map<String, dynamic> toJson() {
//     return {
//       'id': id,
//       'srNo': srNo,
//       'name': name,
//       'personalEmail': personalEmail,
//       'companyEmail': companyEmail,
//       'contactNo1': contactNo1,
//       'contactNo2': contactNo2,
//       'area': area,
//       'propertyType': propertyType,
//       'transactionType': transactionType,
//       'sourceType': sourceType,
//       'remark': remark,
//       'parking': parking,
//       'location': location,
//       'date': date,
//       'createdby': createdby,
//       'rowNo': rowNo,
//       'errorMessage': errorMessage,
//       'projectIds': projectIds,
//       'projectName': projectName,
//     };
//   }
// }
