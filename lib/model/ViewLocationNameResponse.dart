class ViewLocationNameResponse {
  final String? message;
  final String? errorCode;
  final String? status;
  final LocationData? data;
  final String? token;

  ViewLocationNameResponse({
    this.message,
    this.errorCode,
    this.status,
    this.data,
    this.token,
  });

  factory ViewLocationNameResponse.fromJson(Map<String, dynamic> json) {
    return ViewLocationNameResponse(
      message: json['message'] ?? '',
      errorCode: json['errorCode'] ?? '',
      status: json['status'] ?? '',
      data: json['data'] != null ? LocationData.fromJson(json['data']) : null,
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

class LocationData {
  final int? locationId;
  final int? srNo;
  final String? location;
  final int? status;
  final int? active;
  final String? createdby;

  LocationData({
    this.locationId,
    this.srNo,
    this.location,
    this.status,
    this.active,
    this.createdby,
  });

  factory LocationData.fromJson(Map<String, dynamic> json) {
    return LocationData(
      locationId: json['locationId'] ?? 0,
      srNo: json['srNo'] ?? 0,
      location: json['location'] ?? '',
      status: json['status'] ?? 0,
      active: json['active'] ?? 0,
      createdby: json['createdby'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'locationId': locationId,
      'srNo': srNo,
      'location': location,
      'status': status,
      'active': active,
      'createdby': createdby,
    };
  }
}
