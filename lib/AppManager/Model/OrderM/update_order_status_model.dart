class UpdateOrderStatusModel {
  final int orderId;

  UpdateOrderStatusModel({required this.orderId});

  Map<String, dynamic> toJson() {
    return {
      "orderId": orderId,
    };
  }
}

class UpdateOrderStatusResponseModel {
  final String message;

  UpdateOrderStatusResponseModel({required this.message});

  factory UpdateOrderStatusResponseModel.fromJson(dynamic json) {
    return UpdateOrderStatusResponseModel(
      message: json.toString(),
    );
  }
}