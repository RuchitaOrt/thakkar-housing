class ResidentialSellerViewUserResponse {
  final String? message;
  final String? errorCode;
  final String? status;
  final ResidentialSellerData? data;
  final String? token;

  ResidentialSellerViewUserResponse({
    this.message,
    this.errorCode,
    this.status,
    this.data,
    this.token,
  });

  factory ResidentialSellerViewUserResponse.fromJson(Map<String, dynamic> json) {
    return ResidentialSellerViewUserResponse(
      message: json['message'] ?? '',
      errorCode: json['errorCode'] ?? '',
      status: json['status'] ?? '',
      data: json['data'] != null ? ResidentialSellerData.fromJson(json['data']) : null,
      token: json['token'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'message': message,
      'errorCode': errorCode,
      'status': status,
      'data': data?.toJson(),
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
  final String? aptNo;
  final num? area;
  final String? location;
  final String? price;
  final String? sourceType;
  final String? type;
  final String? remarks;
  final int? active;
  final int? status;
  final String? date;
  final String? createdby;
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
    this.createdby,
    this.rowNo,
    this.errorMessage,
    this.parking,
  });

  factory ResidentialSellerData.fromJson(Map<String, dynamic> json) {
    return ResidentialSellerData(
      srNo: json['srNo'] ?? 0,
      id: json['id'] ?? 0,
      buildingName: json['buildingName'] ?? '',
      mobileNo1: json['mobileNo_1'] ?? '',
      mobileNo2: json['mobileNo_2'] ?? '',
      name: json['name'] ?? '',
      personalEmail: json['personalEmail'] ?? '',
      companyEmail: json['companyEmail'] ?? '',
      aptNo: json['aptNo'] ?? '',
      area: json['area'] ?? 0,
      location: json['location'] ?? '',
      price: json['price'] ?? '',
      sourceType: json['sourceType'] ?? '',
      type: json['type'] ?? '',
      remarks: json['remarks'] ?? '',
      active: json['active'] ?? 0,
      status: json['status'] ?? 0,
      date: json['date'] ?? '',
      createdby: json['createdby'] ?? '',
      rowNo: json['rowNo'] ?? 0,
      errorMessage: json['errorMessage'] ?? '',
      parking: json['parking'] ?? '',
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
      'createdby': createdby,
      'rowNo': rowNo,
      'errorMessage': errorMessage,
      'parking': parking,
    };
  }
}
