import 'package:delivery/Screen/order%20return/order_return_screen.dart';
import 'package:delivery/Widgets/view_detail.dart';
import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:provider/provider.dart';
import '../AppManager/Model/OrderM/getdeliveredorders_model.dart';
import '../AppManager/ViewModel/OrderVM/getdeliveredorders_vm.dart';
import '../Widgets/card.dart';
import '../Widgets/date_filter_widget.dart';
import '../Widgets/dispatched_update_dialog.dart';

class ReceivedOrders extends StatefulWidget {
  const ReceivedOrders({super.key});

  @override
  State<ReceivedOrders> createState() => _ReceivedOrdersState();
}

class _ReceivedOrdersState extends State<ReceivedOrders> {
  DateTime? startDate;
  DateTime? endDate;
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      Provider.of<GetDeliveredOrdersVM>(context, listen: false).fetchOrders(1);
    });
  }

  Future<void> _selectDate(bool isStartDate) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime(2101),
      builder: (context, child) => Theme(
        data: Theme.of(context).copyWith(colorScheme: const ColorScheme.light(primary: Color(0xFF1A5ED3))),
        child: child!,
      ),
    );
    if (picked != null) {
      setState(() {
        if (isStartDate) startDate = picked;
        else endDate = picked;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('Received Orders', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
        centerTitle: true,
        backgroundColor: const Color(0xFF1A5ED3),
        foregroundColor: Colors.white,
        leading: IconButton(
          icon: const Icon(CupertinoIcons.arrow_left),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(15.0),
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, 5))],
              ),
              child: TextField(
                controller: _searchController,
                onChanged: (v) => setState(() {}),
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
            onSelectDate: (isStart) => _selectDate(isStart),
          ),
          const SizedBox(height: 10),
          Expanded(
            child: Consumer<GetDeliveredOrdersVM>(
              builder: (context, vm, child) {
                if (vm.isLoading) return const Center(child: CircularProgressIndicator());
                if (vm.orders.isEmpty) return const Center(child: Text("No received orders found", style: TextStyle(color: Colors.grey)));

                final filteredList = vm.orders.where((order) {
                  final query = _searchController.text.toLowerCase();
                  return (order.firmName ?? "").toLowerCase().contains(query) || (order.orderNo ?? "").toString().contains(query);
                }).toList();

                return ListView.builder(
                  itemCount: filteredList.length,
                  itemBuilder: (context, index) {
                    final order = filteredList[index];
                    String formattedDate = "N/A";
                    if (order.orderDatetime != null) {
                      DateTime dt = DateTime.parse(order.orderDatetime!);
                      formattedDate = "${dt.day.toString().padLeft(2, '0')}-${dt.month.toString().padLeft(2, '0')}-${dt.year}";
                    }

                    return OrderCard(
                      date: formattedDate,
                      time: "",
                      name: order.firmName ?? "",
                      mobile: order.phoneno ?? "",
                      orderId: order.orderNo ?? "",
                      amount: order.orderAmount.toString(),

                      returnAmount: order.returnAmount?.toString() ?? "0.00",
                      netAmount: order.netAmount?.toString() ?? order.orderAmount.toString(),
                      // ------------------------------

                      status: order.orderStatusText ?? "",
                      isReceivedScreen: true,
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => ViewDetailPage(orderId: order.orderId!),
                          ),
                        );
                      },
                      onReturnTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => OrderReturnScreen(orderId: order.orderId!),
                          ),
                        );
                      },
                      onStatusTap: () {
                        showDialog(
                          context: context,
                          builder: (context) => DispatchUpdateDialog(
                            userName: order.firmName ?? "N/A",
                            orderId: order.orderNo?.toString() ?? "N/A",
                            amount: order.orderAmount?.toString() ?? "0.00",
                          ),
                        );
                      },
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}