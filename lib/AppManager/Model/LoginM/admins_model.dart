class AdminsModel {
  final int adminId;
  final String name;

  AdminsModel({
    required this.adminId,
    required this.name,
  });

  factory AdminsModel.fromJson(Map<String, dynamic> json) {
    return AdminsModel(
      adminId: json['adminId'],
      name: json['name'],
    );
  }
}