class ResidentialLicenseeGetUserListResponse {
  final String? message;
  final String? errorCode;
  final int? n;
  final String? status;
  final List<ResidentialLicenseeData>? data;
  final String? token;

  ResidentialLicenseeGetUserListResponse({
    this.message,
    this.errorCode,
    this.n,
    this.status,
    this.data,
    this.token,
  });

  factory ResidentialLicenseeGetUserListResponse.fromJson(Map<String, dynamic> json) {
    return ResidentialLicenseeGetUserListResponse(
      message: json['message'] as String?,
      errorCode: json['errorCode'] as String?,
      n: json['n'] is int ? json['n'] : int.tryParse(json['n']?.toString() ?? '0'),
      status: json['status'] as String?,
      data: (json['data'] as List?)
          ?.map((e) => ResidentialLicenseeData.fromJson(e))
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

class ResidentialLicenseeData {
  final int? srNo;
  final int? id;
  final int? active;
  final int? status;
  final String? remarks;
  final String? mobileNo1;
  final String? mobileNo2;
  final int? area;
  final String? name;
  final String? personalEmail;
  final String? companyEmail;
  final String? sourceType;
  final String? location;
  final String? type;
  final String? date;
  final String? createdBy;
  final String? updatedBy;
  final int? rowNo;
  final String? errorMessage;
  final String? projectIds;
  final String? projectName;
  final String? parking;

  ResidentialLicenseeData({
    this.srNo,
    this.id,
    this.active,
    this.status,
    this.remarks,
    this.mobileNo1,
    this.mobileNo2,
    this.area,
    this.name,
    this.personalEmail,
    this.companyEmail,
    this.sourceType,
    this.location,
    this.type,
    this.date,
    this.createdBy,
    this.updatedBy,
    this.rowNo,
    this.errorMessage,
    this.projectIds,
    this.projectName,
    this.parking,
  });

  factory ResidentialLicenseeData.fromJson(Map<String, dynamic> json) {
    return ResidentialLicenseeData(
      srNo: json['srNo'] is int ? json['srNo'] : int.tryParse(json['srNo']?.toString() ?? ''),
      id: json['id'] is int ? json['id'] : int.tryParse(json['id']?.toString() ?? ''),
      active: json['active'] is int ? json['active'] : int.tryParse(json['active']?.toString() ?? ''),
      status: json['status'] is int ? json['status'] : int.tryParse(json['status']?.toString() ?? ''),
      remarks: json['remarks']?.toString(),
      mobileNo1: json['mobileNo_1']?.toString(),
      mobileNo2: json['mobileNo_2']?.toString(),
      area: json['area'] is int ? json['area'] : int.tryParse(json['area']?.toString() ?? '0'),
      name: json['name']?.toString(),
      personalEmail: json['personalEmail']?.toString(),
      companyEmail: json['companyEmail']?.toString(),
      sourceType: json['sourceType']?.toString(),
      location: json['location']?.toString(),
      type: json['type']?.toString(),
      date: json['date']?.toString(),
      createdBy: json['createdby']?.toString(),
      updatedBy: json['updatedby']?.toString(),
      rowNo: json['rowNo'] is int ? json['rowNo'] : int.tryParse(json['rowNo']?.toString() ?? ''),
      errorMessage: json['errorMessage']?.toString(),
      projectIds: json['projectIds']?.toString(),
      projectName: json['projectName']?.toString(),
      parking: json['parking']?.toString(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'srNo': srNo,
      'id': id,
      'active': active,
      'status': status,
      'remarks': remarks,
      'mobileNo_1': mobileNo1,
      'mobileNo_2': mobileNo2,
      'area': area,
      'name': name,
      'personalEmail': personalEmail,
      'companyEmail': companyEmail,
      'sourceType': sourceType,
      'location': location,
      'type': type,
      'date': date,
      'createdby': createdBy,
      'updatedby': updatedBy,
      'rowNo': rowNo,
      'errorMessage': errorMessage,
      'projectIds': projectIds,
      'projectName': projectName,
      'parking': parking,
    };
  }
}
