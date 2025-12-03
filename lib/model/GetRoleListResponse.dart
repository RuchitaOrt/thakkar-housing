class GetRoleListResponse {
  final String? message;
  final String? errorCode;
  final String? status;
  final List<RoleData>? data;
  final String? token;

  GetRoleListResponse({
    this.message,
    this.errorCode,
    this.status,
    this.data,
    this.token,
  });

  factory GetRoleListResponse.fromJson(Map<String, dynamic> json) {
    return GetRoleListResponse(
      message: json['message'] as String?,
      errorCode: json['errorCode'] as String?,
      status: json['status'] as String?,
      data: (json['data'] as List?)
          ?.map((item) => RoleData.fromJson(item as Map<String, dynamic>))
          .toList(),
      token: json['token'] as String?,
    );
  }

  Map<String, dynamic> toJson() => {
        'message': message,
        'errorCode': errorCode,
        'status': status,
        'data': data?.map((item) => item.toJson()).toList(),
        'token': token,
      };
}

// class RoleData {
//   final int? roleId;
//   final int? srNo;
//   final String? roleName;
//   final int? status;
//   final int? active;
//   final String? createdby;

//   RoleData({
//     this.roleId,
//     this.srNo,
//     this.roleName,
//     this.status,
//     this.active,
//     this.createdby,
//   });

//   factory RoleData.fromJson(Map<String, dynamic> json) {
//     return RoleData(
//       roleId: json['roleId'] is int ? json['roleId'] : int.tryParse(json['roleId']?.toString() ?? ''),
//       srNo: json['srNo'] is int ? json['srNo'] : int.tryParse(json['srNo']?.toString() ?? ''),
//       roleName: json['roleName'] as String?,
//       status: json['status'] is int ? json['status'] : int.tryParse(json['status']?.toString() ?? ''),
//       active: json['active'] is int ? json['active'] : int.tryParse(json['active']?.toString() ?? ''),
//       createdby: json['createdby'] as String?,
//     );
//   }

//   Map<String, dynamic> toJson() => {
//         'roleId': roleId,
//         'srNo': srNo,
//         'roleName': roleName,
//         'status': status,
//         'active': active,
//         'createdby': createdby,
//       };
// }
class RoleData {
  int? roleId;
  int? srNo;
  String? roleName;
  int? status;
  int? active;
  String? createdby;

  RoleData({
    this.roleId,
    this.srNo,
    this.roleName,
    this.status,
    this.active,
    this.createdby,
  });

  factory RoleData.fromJson(Map<String, dynamic> json) {
    return RoleData(
      roleId: json['roleId'] is int ? json['roleId'] : int.tryParse(json['roleId']?.toString() ?? ''),
      srNo: json['srNo'] is int ? json['srNo'] : int.tryParse(json['srNo']?.toString() ?? ''),
      roleName: json['roleName'] as String?,
      status: json['status'] is int ? json['status'] : int.tryParse(json['status']?.toString() ?? ''),
      active: json['active'] is int ? json['active'] : int.tryParse(json['active']?.toString() ?? ''),
      createdby: json['createdby'] as String?,
    );
  }

  Map<String, dynamic> toJson() => {
        'roleId': roleId,
        'srNo': srNo,
        'roleName': roleName,
        'status': status,
        'active': active,
        'createdby': createdby,
      };
}
