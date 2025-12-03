class ViewCommercialLicensorResponse {
  final String? message;
  final String? errorCode;
  final String? status;
  final ViewCommercialLicensorData? data;
  final String? token;

  ViewCommercialLicensorResponse({
    this.message,
    this.errorCode,
    this.status,
    this.data,
    this.token,
  });

  factory ViewCommercialLicensorResponse.fromJson(Map<String, dynamic> json) {
    return ViewCommercialLicensorResponse(
      message: json['message'] ?? '',
      errorCode: json['errorCode'] ?? '',
      status: json['status'] ?? '',
      data: json['data'] != null
          ? ViewCommercialLicensorData.fromJson(json['data'])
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

class ViewCommercialLicensorData {
  final int? id;
  final int? srNo;
  final String? name;
  final String? personalEmail;
  final String? companyEmail;
  final String? buildingName;
  final double? area;
  final String? contactNo1;
  final String? contactNo2;
  final String? propertyType;
  final String? location;
  final String? sourceType;
  final String? parking;
  final String? remark;
  final int? active;
  final int? status;
  final String? createdby;
  final String? date;
  final int? rowNo;
  final String? errorMessage;

  ViewCommercialLicensorData({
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
    this.active,
    this.status,
    this.createdby,
    this.date,
    this.rowNo,
    this.errorMessage,
  });

  factory ViewCommercialLicensorData.fromJson(Map<String, dynamic> json) {
    return ViewCommercialLicensorData(
      id: json['id'] ?? 0,
      srNo: json['srNo'] ?? 0,
      name: json['name'] ?? '',
      personalEmail: json['personalEmail'] ?? '',
      companyEmail: json['companyEmail'] ?? '',
      buildingName: json['buildingName'] ?? '',
      area: (json['area'] is int)
          ? (json['area'] as int).toDouble()
          : (json['area'] ?? 0.0),
      contactNo1: json['contactNo1'] ?? '',
      contactNo2: json['contactNo2'] ?? '',
      propertyType: json['propertyType'] ?? '',
      location: json['location'] ?? '',
      sourceType: json['sourceType'] ?? '',
      parking: json['parking'] ?? '',
      remark: json['remark'] ?? '',
      active: json['active'] ?? 0,
      status: json['status'] ?? 0,
      createdby: json['createdby'] ?? '',
      date: json['date'] ?? '',
      rowNo: json['rowNo'] ?? 0,
      errorMessage: json['errorMessage'] ?? '',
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
      'active': active,
      'status': status,
      'createdby': createdby,
      'date': date,
      'rowNo': rowNo,
      'errorMessage': errorMessage,
    };
  }
}
