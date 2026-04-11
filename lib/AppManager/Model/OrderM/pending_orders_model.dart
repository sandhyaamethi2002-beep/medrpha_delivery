class PendingOrdersModel {
  final int orderId;
  final String orderNo;
  final String orderDatetime;
  final double orderAmount;
  final int orderStatusId;
  final String orderStatusText;
  final int paymentStatus;
  final String paymentStatusText;
  final int returnQtyStatusYesNo;
  final int receivedStatus;
  final String firmName;
  final String address;
  final String phoneno;
  final String areaName;
  final String cityName;

  final double returnAmount;
  final double netAmount;

  PendingOrdersModel({
    required this.orderId,
    required this.orderNo,
    required this.orderDatetime,
    required this.orderAmount,
    required this.orderStatusId,
    required this.orderStatusText,
    required this.paymentStatus,
    required this.paymentStatusText,
    required this.returnQtyStatusYesNo,
    required this.receivedStatus,
    required this.firmName,
    required this.address,
    required this.phoneno,
    required this.areaName,
    required this.cityName,

    required this.returnAmount,
    required this.netAmount,
  });

  factory PendingOrdersModel.fromJson(Map<String, dynamic> json) {
    double amt = (json["order_amount"] ?? 0).toDouble();
    double retAmt = (json["return_amount"] ?? 0).toDouble();

    return PendingOrdersModel(
      orderId: json["order_id"] ?? 0,
      orderNo: json["order_no"] ?? "",
      orderDatetime: json["order_datetime"] ?? "",
      orderAmount: (json["order_amount"] ?? 0).toDouble(),
      orderStatusId: json["order_status_id"] ?? 0,
      orderStatusText: json["order_status_text"] ?? "",
      paymentStatus: json["payment_status"] ?? 0,
      paymentStatusText: json["payment_status_text"] ?? "",
      returnQtyStatusYesNo: json["return_qty_status_yes_no"] ?? 0,
      receivedStatus: json["received_status"] ?? 0,
      firmName: json["firm_name"] ?? "",
      address: json["address"] ?? "",
      phoneno: json["phoneno"] ?? "",
      areaName: json["area_name"] ?? "",
      cityName: json["city_name"] ?? "",

      returnAmount: retAmt,
      netAmount: json["net_amount"]?.toDouble() ?? (amt - retAmt),
    );
  }
}