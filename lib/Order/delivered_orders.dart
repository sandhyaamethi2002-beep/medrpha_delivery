import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:provider/provider.dart';
import '../AppManager/ViewModel/OrderVM/delivered_orders_vm.dart';
import '../Widgets/card.dart';
import '../Widgets/date_filter_widget.dart';
import '../Widgets/view_detail.dart';

class DeliveredOrders extends StatefulWidget {
  const DeliveredOrders({super.key});

  @override
  State<DeliveredOrders> createState() => _DeliveredOrdersState();
}

class _DeliveredOrdersState extends State<DeliveredOrders> {
  DateTime? startDate;
  DateTime? endDate;

  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();

    Future.microtask(() {
      Provider.of<DeliveredOrdersVM>(context, listen: false)
          .fetchDeliveredOrders(1);
    });
  }

  Future<void> _selectDate(bool isStartDate) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime(2101),
    );

    if (picked != null) {
      setState(() {
        if (isStartDate)
          startDate = picked;
        else
          endDate = picked;
      });

      Provider.of<DeliveredOrdersVM>(context, listen: false)
          .updateDates(startDate, endDate);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('Delivered Orders',
            style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
        centerTitle: true,
        backgroundColor: const Color(0xFF1A5ED3),
      ),
      body: Consumer<DeliveredOrdersVM>(
        builder: (context, vm, child) {
          if (vm.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          final displayList = vm.filteredOrders;

          return Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(15.0),
                child: TextField(
                  controller: _searchController,
                  onChanged: (value) {
                    vm.updateSearch(value);
                  },
                  decoration: const InputDecoration(
                    hintText: 'Search orders...',
                    prefixIcon: Icon(CupertinoIcons.search),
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
                child: displayList.isEmpty
                    ? const Center(child: Text("No orders found"))
                    : ListView.builder(
                  itemCount: displayList.length,
                  itemBuilder: (context, index) {
                    final order = displayList[index];

                    String apiDateString = order.deliveredDatetime ?? "";

                    String formattedDate = "N/A";
                    String formattedTime = "--:--";

                    if (apiDateString.isNotEmpty) {
                      try {
                        DateTime parsedDate = DateTime.parse(apiDateString);

                        formattedDate = "${parsedDate.day.toString().padLeft(2, '0')}-${parsedDate.month.toString().padLeft(2, '0')}-${parsedDate.year}";

                        formattedTime = "${parsedDate.hour.toString().padLeft(2, '0')}:${parsedDate.minute.toString().padLeft(2, '0')}";

                      } catch (e) {

                        debugPrint("Date Parsing Error: $e");
                      }
                    }

                    return OrderCard(
                      date: formattedDate,
                      time: formattedTime,
                      name: order.firmName ?? "No Name",
                      mobile: order.phoneNo ?? "N/A",
                      orderId: order.orderId.toString(),
                      amount: order.orderAmount.toString(),
                      returnAmount: order.returnAmount?.toString() ?? "0.00",
                      netAmount: order.netAmount?.toString() ?? order.orderAmount.toString(),
                      status: order.paymentStatusText ?? "Delivered",
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => ViewDetailPage(orderId: order.orderId),
                          ),
                        );
                      },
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