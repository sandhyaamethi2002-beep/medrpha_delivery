import 'package:flutter/material.dart';
import '../../Model/OrderM/pending_orders_model.dart';
import '../../Services/OrderS/pending_orders_service.dart';

class PendingOrdersVM extends ChangeNotifier {

  final PendingOrdersService _service = PendingOrdersService();

  List<PendingOrdersModel> orders = [];

  bool isLoading = false;

  Future<void> loadPendingOrders(int dpersonid) async {

    isLoading = true;
    notifyListeners();

    try {

      orders = await _service.fetchPendingOrders(dpersonid);

    } catch (e) {
      debugPrint(e.toString());
    }

    isLoading = false;
    notifyListeners();
  }
}