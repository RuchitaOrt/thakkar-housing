class GetRolesNameDropdownListResponse {
  final String? message;
  final String? errorCode;
  final String? status;
  final List<RoleDropdownData>? data;
  final String? token;

  GetRolesNameDropdownListResponse({
    this.message,
    this.errorCode,
    this.status,
    this.data,
    this.token,
  });

  factory GetRolesNameDropdownListResponse.fromJson(Map<String, dynamic> json) {
    return GetRolesNameDropdownListResponse(
      message: json['message'] ?? '',
      errorCode: json['errorCode'] ?? '',
      status: json['status'] ?? '',
      data: (json['data'] != null && json['data'] is List)
          ? (json['data'] as List)
              .map((e) => RoleDropdownData.fromJson(e))
              .toList()
          : [],
      token: json['token'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'message': message,
      'errorCode': errorCode,
      'status': status,
      'data': data?.map((e) => e.toJson()).toList(),
      'token': token,
    };
  }
}

class RoleDropdownData {
  final int? roleId;
  final int? srNo;
  final String? roleName;
  final int? status;
  final int? active;
  final String? createdby;

  RoleDropdownData({
    this.roleId,
    this.srNo,
    this.roleName,
    this.status,
    this.active,
    this.createdby,
  });

  factory RoleDropdownData.fromJson(Map<String, dynamic> json) {
    return RoleDropdownData(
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
