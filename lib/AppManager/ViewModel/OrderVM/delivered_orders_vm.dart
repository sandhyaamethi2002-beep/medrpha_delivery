import 'package:flutter/material.dart';
import '../../Model/OrderM/delivered_orders_model.dart';
import '../../Services/OrderS/delivered_orders_service.dart';

class DeliveredOrdersVM extends ChangeNotifier {
  final DeliveredOrdersService _service = DeliveredOrdersService();

  List<DeliveredOrdersModel> orders = [];
  bool isLoading = false;

  // --- New Variables for Filtering ---
  String _searchQuery = "";
  DateTime? _startDate;
  DateTime? _endDate;

  // --- Getter: Ye list UI mein display hogi ---
  List<DeliveredOrdersModel> get filteredOrders {
    return orders.where((order) {
      // 1. Search Logic (Firm Name ya Order ID se search)
      final matchesSearch = order.firmName.toLowerCase().contains(_searchQuery.toLowerCase()) ||
          order.orderId.toString().contains(_searchQuery);

      // 2. Date Filter Logic
      bool matchesDate = true;
      if (_startDate != null && _endDate != null) {
        DateTime orderDate = DateTime.parse(order.deliveredDatetime);
        // Sirf Date (Day, Month, Year) compare karne ke liye
        DateTime pureOrderDate = DateTime(orderDate.year, orderDate.month, orderDate.day);
        DateTime start = DateTime(_startDate!.year, _startDate!.month, _startDate!.day);
        DateTime end = DateTime(_endDate!.year, _endDate!.month, _endDate!.day);

        matchesDate = (pureOrderDate.isAtSameMomentAs(start) || pureOrderDate.isAfter(start)) &&
            (pureOrderDate.isAtSameMomentAs(end) || pureOrderDate.isBefore(end));
      }

      return matchesSearch && matchesDate;
    }).toList();
  }

  // --- Methods to update filters from UI ---
  void updateSearch(String query) {
    _searchQuery = query;
    notifyListeners();
  }

  void updateDates(DateTime? start, DateTime? end) {
    _startDate = start;
    _endDate = end;
    notifyListeners();
  }

  Future<void> fetchDeliveredOrders(int dpId) async {
    try {
      isLoading = true;
      notifyListeners();
      orders = await _service.getDeliveredOrders(dpId);
    } catch (e) {
      print("Error fetching delivered orders: $e");
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }
}