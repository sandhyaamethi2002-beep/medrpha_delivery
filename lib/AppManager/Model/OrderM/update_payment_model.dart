class UpdatePaymentRequest {
  final int dpId;
  final int netAmount;
  final int orderId;

  UpdatePaymentRequest({
    required this.dpId,
    required this.netAmount,
    required this.orderId,
  });

  Map<String, dynamic> toJson() {
    return {
      "dpId": dpId,
      "netAmount": netAmount,
      "orderId": orderId,
    };
  }
}

class UpdatePaymentResponse {
  final String message;

  UpdatePaymentResponse({required this.message});

  factory UpdatePaymentResponse.fromJson(dynamic json) {
    return UpdatePaymentResponse(
      message: json.toString(),
    );
  }
}