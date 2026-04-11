class LoginModel {
  final bool success;
  final LoginData? data;

  LoginModel({
    required this.success,
    this.data,
  });

  factory LoginModel.fromJson(Map<String, dynamic> json) {
    return LoginModel(
      success: json["success"] ?? false,
      data: json["data"] != null ? LoginData.fromJson(json["data"]) : null,
    );
  }
}

class LoginData {
  final int id;
  final int adminId;
  final String dpUserId;

  LoginData({
    required this.id,
    required this.adminId,
    required this.dpUserId,
  });

  factory LoginData.fromJson(Map<String, dynamic> json) {
    return LoginData(
      id: json["id"] ?? 0,
      adminId: json["adminId"] ?? 0,
      dpUserId: json["dpUserId"] ?? "",
    );
  }
}