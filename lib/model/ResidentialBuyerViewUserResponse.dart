class ResidentialBuyerViewUserResponse {
  final String? message;
  final String? errorCode;
  final String? status;
  final ResidentialBuyerData? data;
  final String? token;

  ResidentialBuyerViewUserResponse({
    this.message,
    this.errorCode,
    this.status,
    this.data,
    this.token,
  });

  factory ResidentialBuyerViewUserResponse.fromJson(Map<String, dynamic> json) {
    return ResidentialBuyerViewUserResponse(
      message: json['message'] ?? '',
      errorCode: json['errorCode'] ?? '',
      status: json['status'] ?? '',
      data: json['data'] != null
          ? ResidentialBuyerData.fromJson(json['data'])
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

class ResidentialBuyerData {
  final int? srNo;
  final int? id;
  final String? remarks;
  final String? mobileNo1;
  final String? mobileNo2;
  final double? area;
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
      srNo: json['srNo'] ?? 0,
      id: json['id'] ?? 0,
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
      type: json['type'] ?? '',
      location: json['location'] ?? '',
      transactionType: json['transactionType'] ?? '',
      active: json['active'] ?? 0,
      status: json['status'] ?? 0,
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
