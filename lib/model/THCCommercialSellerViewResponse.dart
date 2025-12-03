class THCCommercialSellerViewResponse {
  final String? message;
  final String? errorCode;
  final String? status;
  final CommercialSellerData? data;
  final String? token;

  THCCommercialSellerViewResponse({
    this.message,
    this.errorCode,
    this.status,
    this.data,
    this.token,
  });

  factory THCCommercialSellerViewResponse.fromJson(Map<String, dynamic>? json) {
    if (json == null) return THCCommercialSellerViewResponse();

    return THCCommercialSellerViewResponse(
      message: json['message']?.toString(),
      errorCode: json['errorCode']?.toString(),
      status: json['status']?.toString(),
      data: (json['data'] != null && json['data'] is Map<String, dynamic>)
          ? CommercialSellerData.fromJson(json['data'])
          : null,
      token: json['token']?.toString(),
    );
  }

  Map<String, dynamic> toJson() => {
        'message': message,
        'errorCode': errorCode,
        'status': status,
        'data': data?.toJson(),
        'token': token,
      };
}

class CommercialSellerData {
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
  final int? unitNo;
  final String? price;
  final int? active;
  final int? status;
  final String? date;
  final String? createdby;
  final int? rowNo;
  final String? errorMessage;

  CommercialSellerData({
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
    this.unitNo,
    this.price,
    this.active,
    this.status,
    this.date,
    this.createdby,
    this.rowNo,
    this.errorMessage,
  });

  factory CommercialSellerData.fromJson(Map<String, dynamic>? json) {
    if (json == null) return CommercialSellerData();

    num? _parseNum(dynamic value) {
      if (value == null) return null;
      if (value is num) return value;
      return num.tryParse(value.toString());
    }

    int? _parseInt(dynamic value) {
      if (value == null) return null;
      if (value is int) return value;
      return int.tryParse(value.toString());
    }

    double? _parseDouble(dynamic value) {
      if (value == null) return null;
      if (value is num) return value.toDouble();
      return double.tryParse(value.toString());
    }

    return CommercialSellerData(
      id: _parseInt(json['id']),
      srNo: _parseInt(json['srNo']),
      name: json['name']?.toString(),
      personalEmail: json['personalEmail']?.toString(),
      companyEmail: json['companyEmail']?.toString(),
      buildingName: json['buildingName']?.toString(),
      area: _parseDouble(json['area']),
      contactNo1: json['contactNo1']?.toString(),
      contactNo2: json['contactNo2']?.toString(),
      propertyType: json['propertyType']?.toString(),
      location: json['location']?.toString(),
      sourceType: json['sourceType']?.toString(),
      parking: json['parking']?.toString(),
      remark: json['remark']?.toString(),
      unitNo: _parseInt(json['unitNo']),
      price: json['price']?.toString(),
      active: _parseInt(json['active']),
      status: _parseInt(json['status']),
      date: json['date']?.toString(),
      createdby: json['createdby']?.toString(),
      rowNo: _parseInt(json['rowNo']),
      errorMessage: json['errorMessage']?.toString(),
    );
  }

  Map<String, dynamic> toJson() => {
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
        'unitNo': unitNo,
        'price': price,
        'active': active,
        'status': status,
        'date': date,
        'createdby': createdby,
        'rowNo': rowNo,
        'errorMessage': errorMessage,
      };
}
