class AddCommercialBuyerResponse {
  String? message;
  String? errorCode;
  String? status;
  dynamic data;
  String? token;

  AddCommercialBuyerResponse({
    this.message,
    this.errorCode,
    this.status,
    this.data,
    this.token,
  });

  factory AddCommercialBuyerResponse.fromJson(Map<String, dynamic> json) {
    return AddCommercialBuyerResponse(
      message: json['message'] as String?,
      errorCode: json['errorCode'] as String?,
      status: json['status'] as String?,
      data: json['data'], // keep dynamic, can be null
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
