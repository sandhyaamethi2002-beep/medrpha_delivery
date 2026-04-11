import 'package:delivery/Widgets/view_detail.dart';
import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:provider/provider.dart';
import '../AppManager/Model/OrderM/pending_orders_model.dart';
import '../AppManager/ViewModel/OrderVM/getdeliveredorders_vm.dart';
import '../AppManager/ViewModel/OrderVM/pending_orders_vm.dart';
import '../Widgets/card.dart';
import '../Widgets/date_filter_widget.dart';
import '../Widgets/status_update_dialog.dart';

class PendingOrders extends StatefulWidget {
  const PendingOrders({super.key});

  @override
  State<PendingOrders> createState() => _PendingOrdersState();
}

class _PendingOrdersState extends State<PendingOrders> {
  DateTime? startDate;
  DateTime? endDate;

  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      Provider.of<PendingOrdersVM>(context, listen: false).loadPendingOrders(2);
    });
  }

  // Dialog open
  void _showStatusDialog(PendingOrdersModel order) async {
    final result = await showDialog(
      context: context,
      builder: (_) => StatusUpdateDialog(order: order),
    );

    if (result == true) {
      Provider.of<PendingOrdersVM>(context, listen: false)
          .loadPendingOrders(1);

      Provider.of<GetDeliveredOrdersVM>(context, listen: false)
          .fetchOrders(1);
    }
  }

  Future<void> _selectDate(bool isStartDate) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime(2101),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(primary: Color(0xFF1A5ED3)),
          ),
          child: child!,
        );
      },
    );

    if (picked != null) {
      setState(() {
        if (isStartDate) {
          startDate = picked;
        } else {
          endDate = picked;
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('Pending Orders', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
        centerTitle: true,
        backgroundColor: const Color(0xFF1A5ED3),
        foregroundColor: Colors.white,
        leading: IconButton(
          icon: const Icon(CupertinoIcons.arrow_left),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Consumer<PendingOrdersVM>(
        builder: (context, vm, child) {
          if (vm.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (vm.orders.isEmpty) {
            return const Center(
              child: Text("No Pending Orders", style: TextStyle(color: Colors.grey)),
            );
          }

          final filteredList = vm.orders.where((order) {
            final query = _searchController.text.toLowerCase();
            final matchesSearch = order.firmName.toLowerCase().contains(query) ||
                order.orderNo.toString().contains(query);

            bool matchesDate = true;
            if (startDate != null && endDate != null) {
              DateTime orderDate = DateTime.parse(order.orderDatetime);
              DateTime pureOrderDate = DateTime(orderDate.year, orderDate.month, orderDate.day);
              matchesDate = (pureOrderDate.isAtSameMomentAs(startDate!) || pureOrderDate.isAfter(startDate!)) &&
                  (pureOrderDate.isAtSameMomentAs(endDate!) || pureOrderDate.isBefore(endDate!));
            }
            return matchesSearch && matchesDate;
          }).toList();

          return Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(15.0),
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [
                      BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, 5))
                    ],
                  ),
                  child: TextField(
                    controller: _searchController,
                    onChanged: (value) => setState(() {}),
                    decoration: const InputDecoration(
                      hintText: 'Search orders...',
                      prefixIcon: Icon(CupertinoIcons.search, color: Colors.grey),
                      border: InputBorder.none,
                      contentPadding: EdgeInsets.symmetric(vertical: 15),
                    ),
                  ),
                ),
              ),
              DateFilterWidget(
                startDate: startDate,
                endDate: endDate,
                onSelectDate: (isStartDate) => _selectDate(isStartDate),
              ),
              const SizedBox(height: 10),
              Expanded(
                child: filteredList.isEmpty
                    ? const Center(child: Text("No matching orders found"))
                    : ListView.builder(
                  itemCount: filteredList.length,
                  itemBuilder: (context, index) {
                    PendingOrdersModel order = filteredList[index];
                    DateTime dateTime = DateTime.parse(order.orderDatetime);

                    // Date format for 00-00-0000 (padding with zeros)
                    String formattedDate = "${dateTime.day.toString().padLeft(2, '0')}-${dateTime.month.toString().padLeft(2, '0')}-${dateTime.year}";

                    return OrderCard(
                      date: formattedDate,
                      time: "",
                      name: order.firmName,
                      mobile: order.phoneno,
                      orderId: order.orderNo.toString(),
                      amount: order.orderAmount.toString(),
                      returnAmount: "0.00",
                      netAmount: order.orderAmount.toString(),
                      // ------------------------------

                      status: "Pending",
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => ViewDetailPage(
                              orderId: order.orderId,
                              isFromPending: true,
                            ),
                          ),
                        );
                      },
                      onStatusTap: () => _showStatusDialog(order),
                    );
                  },
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}