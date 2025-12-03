class UserResponseModel {
  final Response? response;
  final ThcUsersModel? thcUsersModel;

  UserResponseModel({
    this.response,
    this.thcUsersModel,
  });

  factory UserResponseModel.fromJson(Map<String, dynamic> json) {
    return UserResponseModel(
      response: json['response'] != null
          ? Response.fromJson(json['response'])
          : null,
      thcUsersModel: json['thcUsersModel'] != null
          ? ThcUsersModel.fromJson(json['thcUsersModel'])
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'response': response?.toJson(),
      'thcUsersModel': thcUsersModel?.toJson(),
    };
  }
}

class Response {
  final String? message;
  final String? errorCode;
  final String? status;
  final dynamic data;
  final String? token;

  Response({
    this.message,
    this.errorCode,
    this.status,
    this.data,
    this.token,
  });

  factory Response.fromJson(Map<String, dynamic> json) {
    return Response(
      message: json['message'] as String?,
      errorCode: json['errorCode'] as String?,
      status: json['status'] as String?,
      data: json['data'],
      token: json['token'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'message': message,
      'errorCode': errorCode,
      'status': status,
      'data': data,
      'token': token,
    };
  }
}

class ThcUsersModel {
  final int? id;
  final String? name;
  final String? mobileNo1;
  final String? mobileNo2;
  final String? emailId;
  final String? password;
  final bool? active;
  final int? status;
  final String? createdon;
  final int? createdby;
  final String? updatedon;
  final int? updatedby;
  final int? roleId;
  final String? roleName;

  ThcUsersModel({
    this.id,
    this.name,
    this.mobileNo1,
    this.mobileNo2,
    this.emailId,
    this.password,
    this.active,
    this.status,
    this.createdon,
    this.createdby,
    this.updatedon,
    this.updatedby,
    this.roleId,
    this.roleName,
  });

  factory ThcUsersModel.fromJson(Map<String, dynamic> json) {
    return ThcUsersModel(
      id: json['id'] as int?,
      name: json['name'] as String?,
      mobileNo1: json['mobileNo_1'] as String?,
      mobileNo2: json['mobileNo_2'] as String?,
      emailId: json['emailId'] as String?,
      password: json['password'] as String?,
      active: json['active'] as bool?,
      status: json['status'] as int?,
      createdon: json['createdon'] as String?,
      createdby: json['createdby'] as int?,
      updatedon: json['updatedon'] as String?,
      updatedby: json['updatedby'] as int?,
      roleId: json['roleId'] as int?,
      roleName: json['roleName'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'mobileNo_1': mobileNo1,
      'mobileNo_2': mobileNo2,
      'emailId': emailId,
      'password': password,
      'active': active,
      'status': status,
      'createdon': createdon,
      'createdby': createdby,
      'updatedon': updatedon,
      'updatedby': updatedby,
      'roleId': roleId,
      'roleName': roleName,
    };
  }
}
