class GetLocationNameDropdownListResponse {
  final String? message;
  final String? errorCode;
  final int? n;
  final String? status;
  final List<LocationData>? data;
  final String? token;

  GetLocationNameDropdownListResponse({
    this.message,
    this.errorCode,
    this.n,
    this.status,
    this.data,
    this.token,
  });

  factory GetLocationNameDropdownListResponse.fromJson(Map<String, dynamic> json) {
    return GetLocationNameDropdownListResponse(
      message: json['message'] as String?,
      errorCode: json['errorCode']?.toString(),
      n: json['n'] is int ? json['n'] : int.tryParse(json['n']?.toString() ?? '0'),
      status: json['status'] as String?,
      data: (json['data'] as List?)
          ?.map((e) => LocationData.fromJson(e as Map<String, dynamic>))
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
      locationId: json['locationId'] is int
          ? json['locationId']
          : int.tryParse(json['locationId']?.toString() ?? ''),
      srNo: json['srNo'] is int
          ? json['srNo']
          : int.tryParse(json['srNo']?.toString() ?? ''),
      location: json['location'] as String?,
      status: json['status'] is int
          ? json['status']
          : int.tryParse(json['status']?.toString() ?? ''),
      active: json['active'] is int
          ? json['active']
          : int.tryParse(json['active']?.toString() ?? ''),
      createdby: json['createdby']?.toString(),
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

// class GetLocationNameDropdownListResponse {
//   final String? message;
//   final String? errorCode;
//   final String? status;
//   final List<LocationDropdownData>? data;
//   final String? token;

//   GetLocationNameDropdownListResponse({
//     this.message,
//     this.errorCode,
//     this.status,
//     this.data,
//     this.token,
//   });

//   factory GetLocationNameDropdownListResponse.fromJson(Map<String, dynamic> json) {
//     return GetLocationNameDropdownListResponse(
//       message: json['message'] ?? '',
//       errorCode: json['errorCode'] ?? '',
//       status: json['status'] ?? '',
//       data: (json['data'] as List?)
//               ?.map((e) => LocationDropdownData.fromJson(e))
//               .toList() ??
//           [],
//       token: json['token'] ?? '',
//     );
//   }

//   Map<String, dynamic> toJson() {
//     return {
//       'message': message,
//       'errorCode': errorCode,
//       'status': status,
//       'data': data?.map((e) => e.toJson()).toList(),
//       'token': token,
//     };
//   }
// }

// class LocationDropdownData {
//   final int? locationId;
//   final int? srNo;
//   final String? location;
//   final int? status;
//   final int? active;
//   final String? createdby;

//   LocationDropdownData({
//     this.locationId,
//     this.srNo,
//     this.location,
//     this.status,
//     this.active,
//     this.createdby,
//   });

//   factory LocationDropdownData.fromJson(Map<String, dynamic> json) {
//     return LocationDropdownData(
//       locationId: json['locationId'] ?? 0,
//       srNo: json['srNo'] ?? 0,
//       location: json['location'] ?? '',
//       status: json['status'] ?? 0,
//       active: json['active'] ?? 0,
//       createdby: json['createdby'] ?? '',
//     );
//   }

//   Map<String, dynamic> toJson() {
//     return {
//       'locationId': locationId,
//       'srNo': srNo,
//       'location': location,
//       'status': status,
//       'active': active,
//       'createdby': createdby,
//     };
//   }
// }
