class GetCommercialLicenseeListResponse {
  final String? message;
  final String? errorCode;
  final int? n;
  final String? status;
  final List<CommercialLicenseeData>? data;
  final String? token;

  GetCommercialLicenseeListResponse({
    this.message,
    this.errorCode,
    this.n,
    this.status,
    this.data,
    this.token,
  });

  factory GetCommercialLicenseeListResponse.fromJson(Map<String, dynamic> json) {
    return GetCommercialLicenseeListResponse(
      message: json['message'] as String?,
      errorCode: json['errorCode'] as String?,
      n: json['n'] as int?,
      status: json['status'] as String?,
      data: (json['data'] as List?)
          ?.map((e) => CommercialLicenseeData.fromJson(e))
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

class CommercialLicenseeData {
  final int? id;
  final int? srNo;
  final String? name;
  final String? personalEmail;
  final String? companyEmail;
  final String? contactNo1;
  final String? contactNo2;
  final int? area;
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

  CommercialLicenseeData({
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

  factory CommercialLicenseeData.fromJson(Map<String, dynamic> json) {
    return CommercialLicenseeData(
      id: json['id'] as int?,
      srNo: json['srNo'] as int?,
      name: json['name'] as String?,
      personalEmail: json['personalEmail'] as String?,
      companyEmail: json['companyEmail'] as String?,
      contactNo1: json['contactNo1'] as String?,
      contactNo2: json['contactNo2'] as String?,
      area: json['area'] is int
          ? json['area']
          : int.tryParse(json['area']?.toString() ?? '0'),
      propertyType: json['propertyType'] as String?,
      sourceType: json['sourceType'] as String?,
      location: json['location']?.toString(),
      parking: json['parking'] as String?,
      remark: json['remark'] as String?,
      date: json['date'] as String?,
      createdby: json['createdby'] as String?,
      rowNo: json['rowNo'] as int?,
      errorMessage: json['errorMessage'] as String?,
      projectIds: json['projectIds']?.toString(),
      projectName: json['projectName'] as String?,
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
