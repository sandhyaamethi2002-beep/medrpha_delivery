import 'package:flutter/material.dart';
import '../../Model/OrderM/update_delivery_status_model.dart';
import '../../Services/OrderS/update_delivery_status_service.dart';

class UpdateDeliveryStatusVM extends ChangeNotifier {

  final UpdateDeliveryStatusService _service = UpdateDeliveryStatusService();

  bool isLoading = false;

  Future<bool> updateStatus(int orderId) async {

    isLoading = true;
    notifyListeners();

    try {

      UpdateDeliveryStatusModel model =
      UpdateDeliveryStatusModel(orderId: orderId);

      String? response = await _service.updateDeliveryStatus(model);

      if (response != null) {
        print("Order updated successfully");
        isLoading = false;
        notifyListeners();
        return true;
      }

    } catch (e) {
      print("ERROR : $e");
    }

    isLoading = false;
    notifyListeners();
    return false;
  }
}