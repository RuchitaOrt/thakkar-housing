class AddCommercialLicenseeResponse {
  final String? message;
  final String? errorCode;
  final int? n;
  final String? status;
  final dynamic data;
  final String? token;

  AddCommercialLicenseeResponse({
    this.message,
    this.errorCode,
    this.n,
    this.status,
    this.data,
    this.token,
  });

  factory AddCommercialLicenseeResponse.fromJson(Map<String, dynamic> json) {
    return AddCommercialLicenseeResponse(
      message: json['message'] as String?,
      errorCode: json['errorCode'] as String?,
      n: json['n'] is int ? json['n'] : int.tryParse(json['n']?.toString() ?? ''),
      status: json['status'] as String?,
      data: json['data'],
      token: json['token'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'message': message,
      'errorCode': errorCode,
      'n': n,
      'status': status,
      'data': data,
      'token': token,
    };
  }
}
