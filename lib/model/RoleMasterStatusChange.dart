class RoleMasterStatusChangeResponse {
  String? message;
  String? errorCode;
  String? status;
  dynamic data; // data can be null or any type
  String? token;

  RoleMasterStatusChangeResponse({
    this.message,
    this.errorCode,
    this.status,
    this.data,
    this.token,
  });

  factory RoleMasterStatusChangeResponse.fromJson(Map<String, dynamic> json) {
    return RoleMasterStatusChangeResponse(
      message: json['message']?.toString(),
      errorCode: json['errorCode']?.toString(),
      status: json['status']?.toString(),
      data: json['data'], // safely assigns null or any object
      token: json['token']?.toString(),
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
