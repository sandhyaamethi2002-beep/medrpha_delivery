class GetDeliveredOrdersModel {
  int? orderId;
  String? orderNo;
  String? orderDatetime;
  double? orderAmount;
  int? orderStatusId;
  String? orderStatusText;
  int? paymentStatus;
  int? returnQtyStatusYesNo;
  String? paymentStatusText;
  String? firmName;
  String? address;
  String? phoneno;
  String? areaName;
  String? cityName;
  double? returnAmount;
  double? netAmount;

  GetDeliveredOrdersModel({
    this.orderId,
    this.orderNo,
    this.orderDatetime,
    this.orderAmount,
    this.orderStatusId,
    this.orderStatusText,
    this.paymentStatus,
    this.returnQtyStatusYesNo,
    this.paymentStatusText,
    this.firmName,
    this.address,
    this.phoneno,
    this.areaName,
    this.cityName,
    this.returnAmount,
    this.netAmount,
  });

  factory GetDeliveredOrdersModel.fromJson(Map<String, dynamic> json) {
    return GetDeliveredOrdersModel(
      orderId: json['order_Id'],
      orderNo: json['order_No'],
      orderDatetime: json['order_Datetime'],
      orderAmount: (json['order_Amount'] ?? 0).toDouble(),
      orderStatusId: json['order_Status_Id'],
      orderStatusText: json['order_Status_Text'],
      paymentStatus: json['payment_Status'],
      returnQtyStatusYesNo: json['return_qty_status_yes_no'],
      paymentStatusText: json['payment_Status_Text'],
      firmName: json['firm_Name'],
      address: json['address'],
      phoneno: json['phoneno'],
      areaName: json['area_Name'],
      cityName: json['city_Name'],
      returnAmount: (json['return_Amount'] ?? 0).toDouble(),
      netAmount: (json['net_Amount'] ?? (json['order_Amount'] ?? 0)).toDouble(),
    );
  }
}