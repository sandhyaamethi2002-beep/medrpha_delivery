class GetDeliveryPersonByIdModel {
  int? id;
  String? dpName;
  String? dpUserId;
  String? dpPassword;
  String? dpMobile;
  String? dpAddress;
  String? currentDate;
  int? status;
  int? adminId;
  double? totalAmount;
  double? paidAmount;
  double? creditLimit;
  int? creditLimitStatus;
  double? dueAmount;

  GetDeliveryPersonByIdModel({
    this.id,
    this.dpName,
    this.dpUserId,
    this.dpPassword,
    this.dpMobile,
    this.dpAddress,
    this.currentDate,
    this.status,
    this.adminId,
    this.totalAmount,
    this.paidAmount,
    this.creditLimit,
    this.creditLimitStatus,
    this.dueAmount,
  });

  GetDeliveryPersonByIdModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    dpName = json['dpName'];
    dpUserId = json['dpUserId'];
    dpPassword = json['dpPassword'];
    dpMobile = json['dpMobile'];
    dpAddress = json['dpAddress'];
    currentDate = json['currentDate'];
    status = json['status'];
    adminId = json['adminId'];
    totalAmount = (json['totalAmount'] ?? 0).toDouble();
    paidAmount = (json['paidAmount'] ?? 0).toDouble();
    creditLimit = (json['creditLimit'] ?? 0).toDouble();
    creditLimitStatus = json['creditLimitStatus'];
    dueAmount = (json['dueAmount'] ?? 0).toDouble();
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'dpName': dpName,
      'dpUserId': dpUserId,
      'dpPassword': dpPassword,
      'dpMobile': dpMobile,
      'dpAddress': dpAddress,
      'currentDate': currentDate,
      'status': status,
      'adminId': adminId,
      'totalAmount': totalAmount,
      'paidAmount': paidAmount,
      'creditLimit': creditLimit,
      'creditLimitStatus': creditLimitStatus,
      'dueAmount': dueAmount,
    };
  }
}