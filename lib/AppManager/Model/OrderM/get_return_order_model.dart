class GetReturnOrderModel {
  final int orderId;
  final DateTime orderDate;
  final String invoiceNo;
  final String transactionId;
  final String orderStatus;
  final double orderAmount;
  final String? paymentMode;
  final String paymentStatus;
  final String firmName;
  final String address;
  final String phoneNo;
  final String productName;
  final String companyName;
  final String categoryName;
  final String batchNumber;
  final int orderDetailsId;
  final DateTime expiryDate;
  final int qty;
  final int extraQty;
  final String quantityType;
  final String cityName;
  final String stateName;
  final String countryName;
  final String areaName;
  final String? remark;

  GetReturnOrderModel({
    required this.orderId,
    required this.orderDate,
    required this.invoiceNo,
    required this.transactionId,
    required this.orderStatus,
    required this.orderAmount,
    this.paymentMode,
    required this.paymentStatus,
    required this.firmName,
    required this.address,
    required this.phoneNo,
    required this.productName,
    required this.companyName,
    required this.categoryName,
    required this.batchNumber,
    required this.orderDetailsId,
    required this.expiryDate,
    required this.qty,
    required this.extraQty,
    required this.quantityType,
    required this.cityName,
    required this.stateName,
    required this.countryName,
    required this.areaName,
    this.remark,
  });

  factory GetReturnOrderModel.fromJson(Map<String, dynamic> json) {
    return GetReturnOrderModel(
      orderId: json['order_id'] ?? 0,
      orderDate: json['orderDate'] != null ? DateTime.parse(json['orderDate']) : DateTime.now(),
      invoiceNo: json['invoiceNo'] ?? "",
      transactionId: json['transactionId'] ?? "",
      orderStatus: json['orderStatus'] ?? "",
      orderAmount: (json['orderAmount'] ?? 0).toDouble(),
      paymentMode: json['paymentMode']?.toString(),
      paymentStatus: json['paymentStatus'] ?? "",
      firmName: json['firm_name'] ?? "",
      address: json['address'] ?? "",
      phoneNo: json['phoneno'] ?? "",
      productName: json['product_name'] ?? "",
      companyName: json['companyName']?.toString() ?? "",
      categoryName: json['categoryName'] ?? "",
      batchNumber: json['batchNumber'] ?? "",
      orderDetailsId: json['order_details_id'] ?? 0,
      expiryDate: json['expiryDate'] != null ? DateTime.parse(json['expiryDate']) : DateTime.now(),
      qty: json['qty'] ?? 0,
      extraQty: json['extraQty'] ?? 0,
      quantityType: json['quantityType'] ?? "",
      cityName: json['city_name'] ?? "",
      stateName: json['state_name'] ?? "",
      countryName: json['country_name'] ?? "",
      areaName: json['area_name'] ?? "",
      remark: json['remark']?.toString(),
    );
  }
}