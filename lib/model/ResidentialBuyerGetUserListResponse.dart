class ResidentialBuyerGetUserListResponse {
  final String? message;
  final String? errorCode;
  final int? n;
  final String? status;
  final List<ResidentialBuyerData>? data;
  final String? token;

  ResidentialBuyerGetUserListResponse({
    this.message,
    this.errorCode,
    this.n,
    this.status,
    this.data,
    this.token,
  });

  factory ResidentialBuyerGetUserListResponse.fromJson(Map<String, dynamic> json) {
    return ResidentialBuyerGetUserListResponse(
      message: json['message'] as String?,
      errorCode: json['errorCode'] as String?,
      n: json['n'] is int ? json['n'] : int.tryParse(json['n']?.toString() ?? ''),
      status: json['status'] as String?,
      data: (json['data'] as List?)
          ?.map((e) => ResidentialBuyerData.fromJson(e))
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

class ResidentialBuyerData {
  final int? srNo;
  final int? id;
  final String? remarks;
  final String? mobileNo1;
  final String? mobileNo2;
  final int? area;
  final String? name;
  final String? personalEmail;
  final String? companyEmail;
  final String? sourceType;
  final String? type;
  final String? location;
  final String? transactionType;
  final int? active;
  final int? status;
  final String? date;
  final String? createdby;
  final int? rowNo;
  final String? errorMessage;
  final String? projectIds;
  final String? projectName;
  final String? parking;

  ResidentialBuyerData({
    this.srNo,
    this.id,
    this.remarks,
    this.mobileNo1,
    this.mobileNo2,
    this.area,
    this.name,
    this.personalEmail,
    this.companyEmail,
    this.sourceType,
    this.type,
    this.location,
    this.transactionType,
    this.active,
    this.status,
    this.date,
    this.createdby,
    this.rowNo,
    this.errorMessage,
    this.projectIds,
    this.projectName,
    this.parking,
  });

  factory ResidentialBuyerData.fromJson(Map<String, dynamic> json) {
    return ResidentialBuyerData(
      srNo: json['srNo'] as int?,
      id: json['id'] as int?,
      remarks: json['remarks'] as String?,
      mobileNo1: json['mobileNo_1'] as String?,
      mobileNo2: json['mobileNo_2'] as String?,
      area: json['area'] is int
          ? json['area']
          : int.tryParse(json['area']?.toString() ?? '0'),
      name: json['name'] as String?,
      personalEmail: json['personalEmail'] as String?,
      companyEmail: json['companyEmail'] as String?,
      sourceType: json['sourceType'] as String?,
      type: json['type'] as String?,
      location: json['location'] as String?,
      transactionType: json['transactionType'] as String?,
      active: json['active'] is int
          ? json['active']
          : int.tryParse(json['active']?.toString() ?? '0'),
      status: json['status'] is int
          ? json['status']
          : int.tryParse(json['status']?.toString() ?? '0'),
      date: json['date'] as String?,
      createdby: json['createdby'] as String?,
      rowNo: json['rowNo'] as int?,
      errorMessage: json['errorMessage'] as String?,
      projectIds: json['projectIds']?.toString(),
      projectName: json['projectName']?.toString(),
      parking: json['parking'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'srNo': srNo,
      'id': id,
      'remarks': remarks,
      'mobileNo_1': mobileNo1,
      'mobileNo_2': mobileNo2,
      'area': area,
      'name': name,
      'personalEmail': personalEmail,
      'companyEmail': companyEmail,
      'sourceType': sourceType,
      'type': type,
      'location': location,
      'transactionType': transactionType,
      'active': active,
      'status': status,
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
