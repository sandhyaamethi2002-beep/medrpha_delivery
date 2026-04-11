class DeliveredOrdersModel {
  final String deliveredDatetime;
  final String firmName;
  final String phoneNo;
  final String address;
  final String area;
  final String city;
  final int orderId;
  final double orderAmount;
  final String paymentStatusText;
  final String orderStatusText;

  final double returnAmount;
  final double netAmount;

  DeliveredOrdersModel({
    required this.deliveredDatetime,
    required this.firmName,
    required this.phoneNo,
    required this.address,
    required this.area,
    required this.city,
    required this.orderId,
    required this.orderAmount,
    required this.paymentStatusText,
    required this.orderStatusText,

    required this.returnAmount,
    required this.netAmount,
  });

  factory DeliveredOrdersModel.fromJson(Map<String, dynamic> json) {
    double amt = (json['orderAmount'] ?? 0).toDouble();
    double retAmt = (json['returnAmount'] ?? 0).toDouble();

    return DeliveredOrdersModel(
      deliveredDatetime: json['deliveredDatetime'] ?? '',
      firmName: json['firmName'] ?? '',
      phoneNo: json['phoneNo'] ?? '',
      address: json['address'] ?? '',
      area: json['area'] ?? '',
      city: json['city'] ?? '',
      orderId: json['orderId'] ?? 0,
      orderAmount: (json['orderAmount'] ?? 0).toDouble(),
      paymentStatusText: json['paymentStatusText'] ?? '',
      orderStatusText: json['orderStatusText'] ?? '',

      returnAmount: retAmt,
      netAmount: json['netAmount']?.toDouble() ?? (amt - retAmt),
    );
  }

  static List<DeliveredOrdersModel> listFromJson(List jsonList) {
    return jsonList.map((e) => DeliveredOrdersModel.fromJson(e)).toList();
  }
}