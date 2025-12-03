class ResidentialLicensorListResponse {
  final String? message;
  final String? errorCode;
  final int? n;
  final String? status;
  final List<ResidentialLicensorData>? data;
  final String? token;

  ResidentialLicensorListResponse({
    this.message,
    this.errorCode,
    this.n,
    this.status,
    this.data,
    this.token,
  });

  factory ResidentialLicensorListResponse.fromJson(Map<String, dynamic> json) {
    return ResidentialLicensorListResponse(
      message: json['message'] as String?,
      errorCode: json['errorCode'] as String?,
      n: json['n'] as int?,
      status: json['status'] as String?,
      data: (json['data'] as List?)
          ?.map((e) => ResidentialLicensorData.fromJson(e))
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

class ResidentialLicensorData {
  final int? srNo;
  final int? id;
  final String? name;
  final String? personalEmail;
  final String? companyEmail;
  final String? buildingName;
  final String? flatNo;
  final int? area;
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
  final String? createdBy;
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
    this.createdBy,
    this.rowNo,
    this.errorMessage,
  });

  factory ResidentialLicensorData.fromJson(Map<String, dynamic> json) {
    return ResidentialLicensorData(
      srNo: json['srNo'] is int
          ? json['srNo']
          : int.tryParse(json['srNo']?.toString() ?? ''),
      id: json['id'] is int
          ? json['id']
          : int.tryParse(json['id']?.toString() ?? ''),
      name: json['name']?.toString(),
      personalEmail: json['personalEmail']?.toString(),
      companyEmail: json['companyEmail']?.toString(),
      buildingName: json['buildingName']?.toString(),
      flatNo: json['flatNo']?.toString(),
      area: json['area'] is int
          ? json['area']
          : int.tryParse(json['area']?.toString() ?? '0'),
      mobileNo1: json['mobileNo_1']?.toString(),
      mobileNo2: json['mobileNo_2']?.toString(),
      furnishType: json['furnishType']?.toString(),
      sourceType: json['sourceType']?.toString(),
      location: json['location']?.toString(),
      type: json['type']?.toString(),
      active: json['active'] is int
          ? json['active']
          : int.tryParse(json['active']?.toString() ?? ''),
      status: json['status'] is int
          ? json['status']
          : int.tryParse(json['status']?.toString() ?? ''),
      parking: json['parking']?.toString(),
      remarks: json['remarks']?.toString(),
      date: json['date']?.toString(),
      createdBy: json['createdby']?.toString(),
      rowNo: json['rowNo'] is int
          ? json['rowNo']
          : int.tryParse(json['rowNo']?.toString() ?? ''),
      errorMessage: json['errorMessage']?.toString(),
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
      'createdby': createdBy,
      'rowNo': rowNo,
      'errorMessage': errorMessage,
    };
  }
}
