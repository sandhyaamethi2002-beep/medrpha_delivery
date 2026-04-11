class UpdateDeliveryStatusModel {
  int? orderId;
  String? message;

  UpdateDeliveryStatusModel({this.orderId, this.message});

  Map<String, dynamic> toJson() {
    return {
      "orderId": orderId
    };
  }

  UpdateDeliveryStatusModel.fromJson(Map<String, dynamic> json) {
    message = json["message"];
  }
}