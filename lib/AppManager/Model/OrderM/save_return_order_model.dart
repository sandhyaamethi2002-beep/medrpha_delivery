class SaveReturnOrderRequest {
  final int orderId;
  final String remark;
  final List<ReturnItem> items;

  SaveReturnOrderRequest({
    required this.orderId,
    required this.remark,
    required this.items,
  });

  Map<String, dynamic> toJson() {
    return {
      "orderId": orderId,
      "remark": remark,
      "items": items.map((e) => e.toJson()).toList(),
    };
  }
}

class ReturnItem {
  final int orderDetailsId;
  final int qty;

  ReturnItem({
    required this.orderDetailsId,
    required this.qty,
  });

  Map<String, dynamic> toJson() {
    return {
      "orderDetailsId": orderDetailsId,
      "qty": qty,
    };
  }
}

class SaveReturnOrderResponse {
  final bool success;

  SaveReturnOrderResponse({required this.success});

  factory SaveReturnOrderResponse.fromJson(Map<String, dynamic> json) {
    return SaveReturnOrderResponse(
      success: json['success'] ?? false,
    );
  }
}