class THCCommercialBuyerViewResponse {
  final String message;
  final String errorCode;
  final String status;
  final CommercialBuyerData data;
  final String token;

  THCCommercialBuyerViewResponse({
    required this.message,
    required this.errorCode,
    required this.status,
    required this.data,
    required this.token,
  });

  factory THCCommercialBuyerViewResponse.fromJson(Map<String, dynamic> json) {
    return THCCommercialBuyerViewResponse(
      message: json['message']?.toString() ?? '',
      errorCode: json['errorCode']?.toString() ?? '',
      status: json['status']?.toString() ?? '',
      data: json['data'] != null
          ? CommercialBuyerData.fromJson(json['data'] as Map<String, dynamic>)
          : CommercialBuyerData.empty(),
      token: json['token']?.toString() ?? '',
    );
  }

  Map<String, dynamic> toJson() => {
        'message': message,
        'errorCode': errorCode,
        'status': status,
        'data': data.toJson(),
        'token': token,
      };
}

class CommercialBuyerData {
  final int id;
  final int srNo;
  final String name;
  final String personalEmail;
  final String companyEmail;
  final String contactNo1;
  final String contactNo2;
  final double area;
  final String propertyType;
  final String transactionType;
  final String sourceType;
  final String remark;
  final String parking;
  final String location;
  final String date;
  final String createdby;
  final int rowNo;
  final String errorMessage;
  final String projectIds;
  final String projectName;

  CommercialBuyerData({
    required this.id,
    required this.srNo,
    required this.name,
    required this.personalEmail,
    required this.companyEmail,
    required this.contactNo1,
    required this.contactNo2,
    required this.area,
    required this.propertyType,
    required this.transactionType,
    required this.sourceType,
    required this.remark,
    required this.parking,
    required this.location,
    required this.date,
    required this.createdby,
    required this.rowNo,
    required this.errorMessage,
    required this.projectIds,
    required this.projectName,
  });

  /// Factory method to parse JSON safely and handle nulls
  factory CommercialBuyerData.fromJson(Map<String, dynamic> json) {
    return CommercialBuyerData(
      id: (json['id'] != null) ? int.tryParse(json['id'].toString()) ?? 0 : 0,
      srNo: (json['srNo'] != null) ? int.tryParse(json['srNo'].toString()) ?? 0 : 0,
      name: json['name']?.toString() ?? '',
      personalEmail: json['personalEmail']?.toString() ?? '',
      companyEmail: json['companyEmail']?.toString() ?? '',
      contactNo1: json['contactNo1']?.toString() ?? '',
      contactNo2: json['contactNo2']?.toString() ?? '',
      area: (json['area'] != null) ? double.tryParse(json['area'].toString()) ?? 0.0 : 0.0,
      propertyType: json['propertyType']?.toString() ?? '',
      transactionType: json['transactionType']?.toString() ?? '',
      sourceType: json['sourceType']?.toString() ?? '',
      remark: json['remark']?.toString() ?? '',
      parking: json['parking']?.toString() ?? '',
      location: json['location']?.toString() ?? '',
      date: json['date']?.toString() ?? '',
      createdby: json['createdby']?.toString() ?? '',
      rowNo: (json['rowNo'] != null) ? int.tryParse(json['rowNo'].toString()) ?? 0 : 0,
      errorMessage: json['errorMessage']?.toString() ?? '',
      projectIds: json['projectIds']?.toString() ?? '',
      projectName: json['projectName']?.toString() ?? '',
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'srNo': srNo,
        'name': name,
        'personalEmail': personalEmail,
        'companyEmail': companyEmail,
        'contactNo1': contactNo1,
        'contactNo2': contactNo2,
        'area': area,
        'propertyType': propertyType,
        'transactionType': transactionType,
        'sourceType': sourceType,
        'remark': remark,
        'parking': parking,
        'location': location,
        'date': date,
        'createdby': createdby,
        'rowNo': rowNo,
        'errorMessage': errorMessage,
        'projectIds': projectIds,
        'projectName': projectName,
      };

  /// Empty default instance to handle nulls
  factory CommercialBuyerData.empty() {
    return CommercialBuyerData(
      id: 0,
      srNo: 0,
      name: '',
      personalEmail: '',
      companyEmail: '',
      contactNo1: '',
      contactNo2: '',
      area: 0.0,
      propertyType: '',
      transactionType: '',
      sourceType: '',
      remark: '',
      parking: '',
      location: '',
      date: '',
      createdby: '',
      rowNo: 0,
      errorMessage: '',
      projectIds: '',
      projectName: '',
    );
  }
}
