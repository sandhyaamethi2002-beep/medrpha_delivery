import 'package:flutter/material.dart';
import '../../Model/OrderM/update_payment_model.dart';
import '../../Services/OrderS/update_payment_service.dart';

class UpdatePaymentVM extends ChangeNotifier {
  final UpdatePaymentService _service = UpdatePaymentService();

  bool isLoading = false;
  String message = "";

  Future<bool> updatePayment({
    required int dpId,
    required int netAmount,
    required int orderId,
  }) async {
    try {
      isLoading = true;
      notifyListeners();

      final request = UpdatePaymentRequest(
        dpId: dpId,
        netAmount: netAmount,
        orderId: orderId,
      );

      final response = await _service.updatePayment(request);

      message = response.message;

      return true;
    } catch (e) {
      message = e.toString();
      return false;
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }
}