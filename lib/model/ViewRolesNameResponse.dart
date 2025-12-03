class ViewRolesNameResponse {
  final String? message;
  final String? errorCode;
  final String? status;
  final RoleData? data;
  final String? token;

  ViewRolesNameResponse({
    this.message,
    this.errorCode,
    this.status,
    this.data,
    this.token,
  });

  factory ViewRolesNameResponse.fromJson(Map<String, dynamic> json) {
    return ViewRolesNameResponse(
      message: json['message'] ?? '',
      errorCode: json['errorCode'] ?? '',
      status: json['status'] ?? '',
      data: json['data'] != null ? RoleData.fromJson(json['data']) : null,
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

class RoleData {
  final int? roleId;
  final int? srNo;
  final String? roleName;
  final int? status;
  final int? active;
  final String? createdby;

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
      roleId: json['roleId'] ?? 0,
      srNo: json['srNo'] ?? 0,
      roleName: json['roleName'] ?? '',
      status: json['status'] ?? 0,
      active: json['active'] ?? 0,
      createdby: json['createdby'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'roleId': roleId,
      'srNo': srNo,
      'roleName': roleName,
      'status': status,
      'active': active,
      'createdby': createdby,
    };
  }
}
