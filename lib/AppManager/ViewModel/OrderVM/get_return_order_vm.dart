import 'package:flutter/material.dart';
import '../../Model/OrderM/get_return_order_model.dart';
import '../../Services/OrderS/get_return_order_service.dart';

class GetReturnOrderVM extends ChangeNotifier {
  final GetReturnOrderService _service = GetReturnOrderService();

  bool isLoading = false;
  List<GetReturnOrderModel> orders = [];

  Future<void> fetchOrders(int orderId) async {
    try {
      isLoading = true;
      notifyListeners();

      orders = await _service.getReturnOrders(orderId);
    } catch (e) {
      print("ERROR: $e");
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }
}