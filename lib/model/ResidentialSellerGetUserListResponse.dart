class ResidentialSellerGetUserListResponse {
  final String? message;
  final String? errorCode;
  final int? n;
  final String? status;
  final List<ResidentialSellerData>? data;
  final String? token;

  ResidentialSellerGetUserListResponse({
    this.message,
    this.errorCode,
    this.n,
    this.status,
    this.data,
    this.token,
  });

  factory ResidentialSellerGetUserListResponse.fromJson(Map<String, dynamic> json) {
    return ResidentialSellerGetUserListResponse(
      message: json['message'] as String?,
      errorCode: json['errorCode']?.toString(),
      n: json['n'] is int ? json['n'] : int.tryParse(json['n']?.toString() ?? '0'),
      status: json['status']?.toString(),
      data: (json['data'] as List?)
          ?.map((e) => ResidentialSellerData.fromJson(e))
          .toList(),
      token: json['token']?.toString(),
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

class ResidentialSellerData {
  final int? srNo;
  final int? id;
  final String? buildingName;
  final String? mobileNo1;
  final String? mobileNo2;
  final String? name;
  final String? personalEmail;
  final String? companyEmail;
  final int? aptNo;
  final int? area;
  final String? location;
  final String? price;
  final String? sourceType;
  final String? type;
  final String? remarks;
  final int? active;
  final int? status;
  final String? date;
  final String? createdBy;
  final int? rowNo;
  final String? errorMessage;
  final String? parking;

  ResidentialSellerData({
    this.srNo,
    this.id,
    this.buildingName,
    this.mobileNo1,
    this.mobileNo2,
    this.name,
    this.personalEmail,
    this.companyEmail,
    this.aptNo,
    this.area,
    this.location,
    this.price,
    this.sourceType,
    this.type,
    this.remarks,
    this.active,
    this.status,
    this.date,
    this.createdBy,
    this.rowNo,
    this.errorMessage,
    this.parking,
  });

  factory ResidentialSellerData.fromJson(Map<String, dynamic> json) {
    return ResidentialSellerData(
      srNo: json['srNo'] is int ? json['srNo'] : int.tryParse(json['srNo']?.toString() ?? ''),
      id: json['id'] is int ? json['id'] : int.tryParse(json['id']?.toString() ?? ''),
      buildingName: json['buildingName']?.toString(),
      mobileNo1: json['mobileNo_1']?.toString(),
      mobileNo2: json['mobileNo_2']?.toString(),
      name: json['name']?.toString(),
      personalEmail: json['personalEmail']?.toString(),
      companyEmail: json['companyEmail']?.toString(),
      aptNo: json['aptNo'] is int ? json['aptNo'] : int.tryParse(json['aptNo']?.toString() ?? '0'),
      area: json['area'] is int ? json['area'] : int.tryParse(json['area']?.toString() ?? '0'),
      location: json['location']?.toString(),
      price: json['price']?.toString(),
      sourceType: json['sourceType']?.toString(),
      type: json['type']?.toString(),
      remarks: json['remarks']?.toString(),
      active: json['active'] is int ? json['active'] : int.tryParse(json['active']?.toString() ?? ''),
      status: json['status'] is int ? json['status'] : int.tryParse(json['status']?.toString() ?? ''),
      date: json['date']?.toString(),
      createdBy: json['createdby']?.toString(),
      rowNo: json['rowNo'] is int ? json['rowNo'] : int.tryParse(json['rowNo']?.toString() ?? ''),
      errorMessage: json['errorMessage']?.toString(),
      parking: json['parking']?.toString(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'srNo': srNo,
      'id': id,
      'buildingName': buildingName,
      'mobileNo_1': mobileNo1,
      'mobileNo_2': mobileNo2,
      'name': name,
      'personalEmail': personalEmail,
      'companyEmail': companyEmail,
      'aptNo': aptNo,
      'area': area,
      'location': location,
      'price': price,
      'sourceType': sourceType,
      'type': type,
      'remarks': remarks,
      'active': active,
      'status': status,
      'date': date,
      'createdby': createdBy,
      'rowNo': rowNo,
      'errorMessage': errorMessage,
      'parking': parking,
    };
  }
}
