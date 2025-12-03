class ResidentialLicensorViewUserResponse {
  final String? message;
  final String? errorCode;
  final String? status;
  final ResidentialLicensorData? data;
  final String? token;

  ResidentialLicensorViewUserResponse({
    this.message,
    this.errorCode,
    this.status,
    this.data,
    this.token,
  });

  factory ResidentialLicensorViewUserResponse.fromJson(
      Map<String, dynamic> json) {
    return ResidentialLicensorViewUserResponse(
      message: json['message'] ?? '',
      errorCode: json['errorCode'] ?? '',
      status: json['status'] ?? '',
      data: json['data'] != null
          ? ResidentialLicensorData.fromJson(json['data'])
          : null,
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

class ResidentialLicensorData {
  final int? srNo;
  final int? id;
  final String? name;
  final String? personalEmail;
  final String? companyEmail;
  final String? buildingName;
  final String? flatNo;
  final double? area;
  final String? mobileNo1;
  final String? mobileNo2;
  final String? furnishType;
  final String? sourceType;
  final String? location;
  final String? type;
  final int? active;
  final int? status;
  final String? parking;
  final String? remarks;
  final String? date;
  final String? createdby;
  final int? rowNo;
  final String? errorMessage;

  ResidentialLicensorData({
    this.srNo,
    this.id,
    this.name,
    this.personalEmail,
    this.companyEmail,
    this.buildingName,
    this.flatNo,
    this.area,
    this.mobileNo1,
    this.mobileNo2,
    this.furnishType,
    this.sourceType,
    this.location,
    this.type,
    this.active,
    this.status,
    this.parking,
    this.remarks,
    this.date,
    this.createdby,
    this.rowNo,
    this.errorMessage,
  });

  factory ResidentialLicensorData.fromJson(Map<String, dynamic> json) {
    return ResidentialLicensorData(
      srNo: json['srNo'] ?? 0,
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
      personalEmail: json['personalEmail'] ?? '',
      companyEmail: json['companyEmail'] ?? '',
      buildingName: json['buildingName'] ?? '',
      flatNo: json['flatNo'] ?? '',
      area: (json['area'] is int)
          ? (json['area'] as int).toDouble()
          : (json['area'] ?? 0.0),
      mobileNo1: json['mobileNo_1'] ?? '',
      mobileNo2: json['mobileNo_2'] ?? '',
      furnishType: json['furnishType'] ?? '',
      sourceType: json['sourceType'] ?? '',
      location: json['location'] ?? '',
      type: json['type'] ?? '',
      active: json['active'] ?? 0,
      status: json['status'] ?? 0,
      parking: json['parking'] ?? '',
      remarks: json['remarks'] ?? '',
      date: json['date'] ?? '',
      createdby: json['createdby'] ?? '',
      rowNo: json['rowNo'] ?? 0,
      errorMessage: json['errorMessage'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'srNo': srNo,
      'id': id,
      'name': name,
      'personalEmail': personalEmail,
      'companyEmail': companyEmail,
      'buildingName': buildingName,
      'flatNo': flatNo,
      'area': area,
      'mobileNo_1': mobileNo1,
      'mobileNo_2': mobileNo2,
      'furnishType': furnishType,
      'sourceType': sourceType,
      'location': location,
      'type': type,
      'active': active,
      'status': status,
      'parking': parking,
      'remarks': remarks,
      'date': date,
      'createdby': createdby,
      'rowNo': rowNo,
      'errorMessage': errorMessage,
    };
  }
}
