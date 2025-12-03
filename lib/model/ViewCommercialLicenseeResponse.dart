class ViewCommercialLicenseeResponse {
  final String? message;
  final String? errorCode;
  final String? status;
  final ViewCommercialLicenseeData? data;
  final String? token;

  ViewCommercialLicenseeResponse({
    this.message,
    this.errorCode,
    this.status,
    this.data,
    this.token,
  });

  factory ViewCommercialLicenseeResponse.fromJson(Map<String, dynamic> json) {
    return ViewCommercialLicenseeResponse(
      message: json['message'] ?? '',
      errorCode: json['errorCode'] ?? '',
      status: json['status'] ?? '',
      data: json['data'] != null
          ? ViewCommercialLicenseeData.fromJson(json['data'])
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

class ViewCommercialLicenseeData {
  final int? id;
  final int? srNo;
  final String? name;
  final String? personalEmail;
  final String? companyEmail;
  final String? contactNo1;
  final String? contactNo2;
  final double? area;
  final String? propertyType;
  final String? sourceType;
  final String? location;
  final String? parking;
  final String? remark;
  final String? date;
  final String? createdby;
  final int? rowNo;
  final String? errorMessage;
  final String? projectIds;
  final String? projectName;

  ViewCommercialLicenseeData({
    this.id,
    this.srNo,
    this.name,
    this.personalEmail,
    this.companyEmail,
    this.contactNo1,
    this.contactNo2,
    this.area,
    this.propertyType,
    this.sourceType,
    this.location,
    this.parking,
    this.remark,
    this.date,
    this.createdby,
    this.rowNo,
    this.errorMessage,
    this.projectIds,
    this.projectName,
  });

  factory ViewCommercialLicenseeData.fromJson(Map<String, dynamic> json) {
    return ViewCommercialLicenseeData(
      id: json['id'] ?? 0,
      srNo: json['srNo'] ?? 0,
      name: json['name'] ?? '',
      personalEmail: json['personalEmail'] ?? '',
      companyEmail: json['companyEmail'] ?? '',
      contactNo1: json['contactNo1'] ?? '',
      contactNo2: json['contactNo2'] ?? '',
      area: (json['area'] is int)
          ? (json['area'] as int).toDouble()
          : (json['area'] ?? 0.0),
      propertyType: json['propertyType'] ?? '',
      sourceType: json['sourceType'] ?? '',
      location: json['location'] ?? '',
      parking: json['parking'] ?? '',
      remark: json['remark'] ?? '',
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
      'sourceType': sourceType,
      'location': location,
      'parking': parking,
      'remark': remark,
      'date': date,
      'createdby': createdby,
      'rowNo': rowNo,
      'errorMessage': errorMessage,
      'projectIds': projectIds,
      'projectName': projectName,
    };
  }
}
