class GetCommercialLicensorListResponse {
  final String message;
  final String errorCode;
  final String status;
  final List<LicensorData> data;
  final String token;

  GetCommercialLicensorListResponse({
    this.message = "",
    this.errorCode = "",
    this.status = "",
    this.data = const [],
    this.token = "",
  });

  factory GetCommercialLicensorListResponse.fromJson(Map<String, dynamic> json) {
    return GetCommercialLicensorListResponse(
      message: json['message']?.toString() ?? "",
      errorCode: json['errorCode']?.toString() ?? "",
      status: json['status']?.toString() ?? "",
      token: json['token']?.toString() ?? "",
      data: (json['data'] as List?)
              ?.map((e) => LicensorData.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'message': message,
      'errorCode': errorCode,
      'status': status,
      'token': token,
      'data': data.map((e) => e.toJson()).toList(),
    };
  }
}

class LicensorData {
  final int? id;
  final int? srNo;
  final String name;
  final String personalEmail;
  final String companyEmail;
  final String buildingName;
  final double? area;
  final String contactNo1;
  final String contactNo2;
  final String propertyType;
  final String location;
  final String sourceType;
  final String parking;
  final String remark;
  final int? active;
  final int? status;
  final String createdBy;
  final String date;
  final int? rowNo;
  final String errorMessage;

  LicensorData({
    this.id,
    this.srNo,
    this.area,
    this.active,
    this.status,
    this.rowNo,
    this.name = "",
    this.personalEmail = "",
    this.companyEmail = "",
    this.buildingName = "",
    this.contactNo1 = "",
    this.contactNo2 = "",
    this.propertyType = "",
    this.location = "",
    this.sourceType = "",
    this.parking = "",
    this.remark = "",
    this.createdBy = "",
    this.date = "",
    this.errorMessage = "",
  });

  factory LicensorData.fromJson(Map<String, dynamic> json) {
    return LicensorData(
      id: json['id'] != null ? int.tryParse(json['id'].toString()) : null,
      srNo: json['srNo'] != null ? int.tryParse(json['srNo'].toString()) : null,
      area: json['area'] != null ? double.tryParse(json['area'].toString()) : null,
      active: json['active'] != null ? int.tryParse(json['active'].toString()) : null,
      status: json['status'] != null ? int.tryParse(json['status'].toString()) : null,
      rowNo: json['rowNo'] != null ? int.tryParse(json['rowNo'].toString()) : null,
      name: json['name']?.toString() ?? "",
      personalEmail: json['personalEmail']?.toString() ?? "",
      companyEmail: json['companyEmail']?.toString() ?? "",
      buildingName: json['buildingName']?.toString() ?? "",
      contactNo1: json['contactNo1']?.toString() ?? "",
      contactNo2: json['contactNo2']?.toString() ?? "",
      propertyType: json['propertyType']?.toString() ?? "",
      location: json['location']?.toString() ?? "",
      sourceType: json['sourceType']?.toString() ?? "",
      parking: json['parking']?.toString() ?? "",
      remark: json['remark']?.toString() ?? "",
      createdBy: json['createdby']?.toString() ?? "",
      date: json['date']?.toString() ?? "",
      errorMessage: json['errorMessage']?.toString() ?? "",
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
      'createdby': createdBy,
      'date': date,
      'rowNo': rowNo,
      'errorMessage': errorMessage,
    };
  }
}
