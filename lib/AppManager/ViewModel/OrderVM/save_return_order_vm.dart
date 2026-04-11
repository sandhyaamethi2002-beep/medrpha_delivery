import 'package:flutter/material.dart';

import '../../Model/OrderM/save_return_order_model.dart';
import '../../Services/OrderS/save_return_order_service.dart';


class SaveReturnOrderVM extends ChangeNotifier {
  final SaveReturnOrderService _service = SaveReturnOrderService();

  bool isLoading = false;
  bool isSuccess = false;

  Future<bool> submitReturnOrder({
    required int orderId,
    required String remark,
    required List<ReturnItem> items,
  }) async {
    isLoading = true;
    notifyListeners();

    final request = SaveReturnOrderRequest(
      orderId: orderId,
      remark: remark,
      items: items,
    );

    final response = await _service.saveReturnOrder(request);

    isLoading = false;

    if (response != null && response.success) {
      isSuccess = true;
      notifyListeners();
      return true;
    } else {
      isSuccess = false;
      notifyListeners();
      return false;
    }
  }
}