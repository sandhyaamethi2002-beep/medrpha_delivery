class GetOrderDetailsModel {
  Header? header;
  List<Items>? items;

  GetOrderDetailsModel({this.header, this.items});

  GetOrderDetailsModel.fromJson(Map<String, dynamic> json) {
    header = json['header'] != null ? Header.fromJson(json['header']) : null;
    if (json['items'] != null) {
      items = <Items>[];
      json['items'].forEach((v) => items!.add(Items.fromJson(v)));
    }
  }
}

class Header {
  int? orderId;
  String? orderDatetime;
  String? transactionId;
  double? orderAmount;
  String? orderStatusText;
  String? paymentStatusMode;
  String? paymentStatusText;
  String? firmName;
  String? address;
  String? city;
  String? state;
  String? gstin;

  Header.fromJson(Map<String, dynamic> json) {
    orderId = json['order_id'];
    orderDatetime = json['order_datetime'];
    transactionId = json['transaction_id']?.toString() ?? "N/A";
    orderAmount = (json['order_amount'] ?? 0).toDouble();
    orderStatusText = json['order_status_text'];
    paymentStatusMode = json['payment_status_mode'];
    paymentStatusText = json['payment_status_text'];
    firmName = json['firm_name'];
    address = json['address'];
    city = json['city'];
    state = json['state'];
    gstin = (json['gstno'] == null || json['gstno'] == "") ? "N/A" : json['gstno'];
  }
}

class Items {
  String? productName;
  String? batchNumber;
  String? dtExpiryDate;
  double? liverate;
  int? updateqty;
  double? mrp;
  String? hsnCode;
  double? rate;
  double? gstPer;

  Items.fromJson(Map<String, dynamic> json) {
    productName = json['product_name'];
    batchNumber = json['batchNumber'] ?? "N/A";
    dtExpiryDate = json['dtExpiryDate'] ?? "N/A";
    updateqty = json['updateqty'] ?? 0;

    // API Mapping based on your JSON:
    hsnCode = json['hsn_value']?.toString() ?? "N/A";
    rate = (json['netrate'] ?? 0).toDouble();
    mrp = (json['liverate'] ?? 0).toDouble();
    liverate = (json['netratewithgst'] ?? 0).toDouble();

    // CGST + SGST Calculation
    double cgst = (json['cgst'] ?? 0).toDouble();
    double sgst = (json['sgst'] ?? 0).toDouble();
    gstPer = cgst + sgst;
  }
}