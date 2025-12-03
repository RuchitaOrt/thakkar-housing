class DashboardCountModel {
  final DashboardModel? dashboardModel;
  final Response? response;

  DashboardCountModel({
    this.dashboardModel,
    this.response,
  });

  factory DashboardCountModel.fromJson(Map<String, dynamic> json) {
    return DashboardCountModel(
      dashboardModel: json['dashboardModel'] != null
          ? DashboardModel.fromJson(json['dashboardModel'])
          : null,
      response: json['response'] != null
          ? Response.fromJson(json['response'])
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'dashboardModel': dashboardModel?.toJson(),
      'response': response?.toJson(),
    };
  }
}

class DashboardModel {
  final int? passMonth;
  final int? residentialLicensor;
  final int? residentialLicensee;
  final int? residentialSeller;
  final int? residentialBuyer;
  final int? commercialLicensor;
  final int? commercialLicensee;
  final int? commercialSeller;
  final int? commercialBuyer;

  DashboardModel({
    this.passMonth,
    this.residentialLicensor,
    this.residentialLicensee,
    this.residentialSeller,
    this.residentialBuyer,
    this.commercialLicensor,
    this.commercialLicensee,
    this.commercialSeller,
    this.commercialBuyer,
  });

  factory DashboardModel.fromJson(Map<String, dynamic> json) {
    return DashboardModel(
      passMonth: json['passMonth'] ?? 0,
      residentialLicensor: json['residentialLicensor'] ?? 0,
      residentialLicensee: json['residentialLicensee'] ?? 0,
      residentialSeller: json['residentialSeller'] ?? 0,
      residentialBuyer: json['residentialBuyer'] ?? 0,
      commercialLicensor: json['commercialLicensor'] ?? 0,
      commercialLicensee: json['commercialLicensee'] ?? 0,
      commercialSeller: json['commercialSeller'] ?? 0,
      commercialBuyer: json['commercialBuyer'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'passMonth': passMonth,
      'residentialLicensor': residentialLicensor,
      'residentialLicensee': residentialLicensee,
      'residentialSeller': residentialSeller,
      'residentialBuyer': residentialBuyer,
      'commercialLicensor': commercialLicensor,
      'commercialLicensee': commercialLicensee,
      'commercialSeller': commercialSeller,
      'commercialBuyer': commercialBuyer,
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
