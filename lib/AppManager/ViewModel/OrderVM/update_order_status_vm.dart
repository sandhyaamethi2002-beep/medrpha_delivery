import 'package:flutter/material.dart';
import '../../Model/OrderM/update_order_status_model.dart';
import '../../Services/OrderS/update_order_status_service.dart';

class UpdateOrderStatusVM extends ChangeNotifier {

  bool isLoading = false;

  final UpdateOrderStatusService _service = UpdateOrderStatusService();

  Future<String?> updateOrder(int orderId) async {

    isLoading = true;
    notifyListeners();

    UpdateOrderStatusModel request =
    UpdateOrderStatusModel(orderId: orderId);

    final response = await _service.updateOrderStatus(request);

    isLoading = false;
    notifyListeners();

    return response?.message;
  }
}