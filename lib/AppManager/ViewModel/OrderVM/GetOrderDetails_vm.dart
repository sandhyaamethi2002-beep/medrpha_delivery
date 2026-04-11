import 'package:flutter/material.dart';
import '../../Model/OrderM/GetOrderDetails_model.dart';
import '../../Services/OrderS/GetOrderDetails_service.dart';

class GetOrderDetailsVM extends ChangeNotifier {

  GetOrderDetailsModel? orderDetails;
  bool isLoading = false;

  Future<void> fetchOrderDetails(int orderId) async {

    isLoading = true;
    notifyListeners();

    orderDetails =
    await GetOrderDetailsService().getOrderDetails(orderId);

    isLoading = false;
    notifyListeners();
  }
}