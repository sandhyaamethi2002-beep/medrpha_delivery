import 'package:flutter/material.dart';
import '../../Model/OrderM/getdeliveredorders_model.dart';
import '../../Services/OrderS/getdeliveredorders_service.dart';

class GetDeliveredOrdersVM extends ChangeNotifier {

  final GetDeliveredOrdersService _service = GetDeliveredOrdersService();

  List<GetDeliveredOrdersModel> orders = [];

  bool isLoading = false;

  Future<void> fetchOrders(int dpersonid) async {

    isLoading = true;
    notifyListeners();

    try {

      print("Fetching Delivered Orders for Delivery Person : $dpersonid");

      orders = await _service.getDeliveredOrders(dpersonid);

      print("Delivered Orders Count : ${orders.length}");

    } catch (e) {

      print("Error Fetching Delivered Orders : $e");

    }

    isLoading = false;
    notifyListeners();
  }

  /// Optional: Clear list before reload
  void clearOrders() {
    orders.clear();
    notifyListeners();
  }
}