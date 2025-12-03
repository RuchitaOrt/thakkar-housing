class ProjectNameResponse {
  final String? message;
  final String? errorCode;
  final int? n;
  final String? status;
  final List<ProjectData>? data;
  final String? token;

  ProjectNameResponse({
    this.message,
    this.errorCode,
    this.n,
    this.status,
    this.data,
    this.token,
  });

  factory ProjectNameResponse.fromJson(Map<String, dynamic> json) {
    return ProjectNameResponse(
      message: json['message'] ?? '',
      errorCode: json['errorCode'] ?? '',
      n: json['n'] ?? 0,
      status: json['status'] ?? '',
      data: (json['data'] as List?)
              ?.map((item) => ProjectData.fromJson(item))
              .toList() ??
          [],
      token: json['token'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'message': message,
      'errorCode': errorCode,
      'n': n,
      'status': status,
      'data': data?.map((item) => item.toJson()).toList(),
      'token': token,
    };
  }
}

class ProjectData {
  final int? projectId;
  final int? srNo;
  final String? projectType;
  final String? projectName;
  final int? status;
  final int? active;
  final String? createdby;

  ProjectData({
    this.projectId,
    this.srNo,
    this.projectType,
    this.projectName,
    this.status,
    this.active,
    this.createdby,
  });

  factory ProjectData.fromJson(Map<String, dynamic> json) {
    return ProjectData(
      projectId: json['projectId'] ?? 0,
      srNo: json['srNo'] ?? 0,
      projectType: json['projectType'] ?? '',
      projectName: json['projectName'] ?? '',
      status: json['status'] ?? 0,
      active: json['active'] ?? 0,
      createdby: json['createdby'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'projectId': projectId,
      'srNo': srNo,
      'projectType': projectType,
      'projectName': projectName,
      'status': status,
      'active': active,
      'createdby': createdby,
    };
  }
}

// class ProjectNameResponse {
//   String? message;
//   String? errorCode;
//   String? status;
//   List<ProjectData>? data;
//   String? token;

//   ProjectNameResponse({
//     this.message,
//     this.errorCode,
//     this.status,
//     this.data,
//     this.token,
//   });

//   factory ProjectNameResponse.fromJson(Map<String, dynamic> json) {
//     return ProjectNameResponse(
//       message: json['message'] as String?,
//       errorCode: json['errorCode'] as String?,
//       status: json['status'] as String?,
//       data: (json['data'] as List?)
//           ?.map((e) => ProjectData.fromJson(e as Map<String, dynamic>))
//           .toList(),
//       token: json['token'] as String?,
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

// class ProjectData {
//   int? projectId;
//   int? srNo;
//   String? projectType;
//   String? projectName;
//   int? status;
//   int? active;
//   String? createdby;

//   ProjectData({
//     this.projectId,
//     this.srNo,
//     this.projectType,
//     this.projectName,
//     this.status,
//     this.active,
//     this.createdby,
//   });

//   factory ProjectData.fromJson(Map<String, dynamic> json) {
//     return ProjectData(
//       projectId: json['projectId'] is int
//           ? json['projectId']
//           : int.tryParse(json['projectId']?.toString() ?? ''),
//       srNo: json['srNo'] is int
//           ? json['srNo']
//           : int.tryParse(json['srNo']?.toString() ?? ''),
//       projectType: json['projectType']?.toString(),
//       projectName: json['projectName']?.toString(),
//       status: json['status'] is int
//           ? json['status']
//           : int.tryParse(json['status']?.toString() ?? ''),
//       active: json['active'] is int
//           ? json['active']
//           : int.tryParse(json['active']?.toString() ?? ''),
//       createdby: json['createdby']?.toString(),
//     );
//   }

//   Map<String, dynamic> toJson() {
//     return {
//       'projectId': projectId,
//       'srNo': srNo,
//       'projectType': projectType,
//       'projectName': projectName,
//       'status': status,
//       'active': active,
//       'createdby': createdby,
//     };
//   }
// }
