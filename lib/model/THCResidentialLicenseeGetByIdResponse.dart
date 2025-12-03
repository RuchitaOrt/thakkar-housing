class THCResidentialLicenseeGetByIdResponse {
  final String? message;
  final String? errorCode;
  final String? status;
  final THCResidentialLicenseeData? data;
  final String? token;

  THCResidentialLicenseeGetByIdResponse({
    this.message,
    this.errorCode,
    this.status,
    this.data,
    this.token,
  });

  factory THCResidentialLicenseeGetByIdResponse.fromJson(
      Map<String, dynamic> json) {
    return THCResidentialLicenseeGetByIdResponse(
      message: json['message'] ?? '',
      errorCode: json['errorCode'] ?? '',
      status: json['status'] ?? '',
      data: json['data'] != null
          ? THCResidentialLicenseeData.fromJson(json['data'])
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

class THCResidentialLicenseeData {
  final int? srNo;
  final int? id;
  final int? active;
  final int? status;
  final String? remarks;
  final String? mobileNo1;
  final String? mobileNo2;
  final double? area;
  final String? name;
  final String? personalEmail;
  final String? companyEmail;
  final String? sourceType;
  final String? location;
  final String? type;
  final String? date;
  final String? createdby;
  final int? rowNo;
  final String? errorMessage;
  final String? projectIds;
  final String? projectName;
  final String? parking;

  THCResidentialLicenseeData({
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
    this.createdby,
    this.rowNo,
    this.errorMessage,
    this.projectIds,
    this.projectName,
    this.parking,
  });

  factory THCResidentialLicenseeData.fromJson(Map<String, dynamic> json) {
    return THCResidentialLicenseeData(
      srNo: json['srNo'] ?? 0,
      id: json['id'] ?? 0,
      active: json['active'] ?? 0,
      status: json['status'] ?? 0,
      remarks: json['remarks'] ?? '',
      mobileNo1: json['mobileNo_1'] ?? '',
      mobileNo2: json['mobileNo_2'] ?? '',
      area: (json['area'] is int)
          ? (json['area'] as int).toDouble()
          : (json['area'] ?? 0.0),
      name: json['name'] ?? '',
      personalEmail: json['personalEmail'] ?? '',
      companyEmail: json['companyEmail'] ?? '',
      sourceType: json['sourceType'] ?? '',
      location: json['location'] ?? '',
      type: json['type'] ?? '',
      date: json['date'] ?? '',
      createdby: json['createdby'] ?? '',
      rowNo: json['rowNo'] ?? 0,
      errorMessage: json['errorMessage'] ?? '',
      projectIds: json['projectIds'] ?? '',
      projectName: json['projectName'] ?? '',
      parking: json['parking'] ?? '',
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
      'createdby': createdby,
      'rowNo': rowNo,
      'errorMessage': errorMessage,
      'projectIds': projectIds,
      'projectName': projectName,
      'parking': parking,
    };
  }
}
