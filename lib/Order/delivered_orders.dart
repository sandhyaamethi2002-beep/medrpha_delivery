import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import '../Widgets/card.dart';
import '../Widgets/date_filter_widget.dart';

class DeliveredOrders extends StatefulWidget {
  const DeliveredOrders({super.key});

  @override
  State<DeliveredOrders> createState() => _DeliveredOrdersState();
}

class _DeliveredOrdersState extends State<DeliveredOrders> {
  DateTime? startDate;
  DateTime? endDate;
  final TextEditingController _searchController = TextEditingController();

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
        title: const Text('Delivered Orders', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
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
          const SizedBox(height: 15,),
          OrderCard(
            date: "02-11-2025",
            time: "4:47 PM",
            name: "Demo (1)",
            mobile: "9511415608",
            orderId: "17254",
            amount: "95.00",
            status: "Confirm",
            onTap: () {},
          ),
          const SizedBox(height: 10,),
          OrderCard(
            date: "02-11-2025",
            time: "4:47 PM",
            name: "Demo (1)",
            mobile: "9511415608",
            orderId: "17254",
            amount: "95.00",
            status: "Confirm",
            onTap: () {},
          ),
        ],
      ),
    );
  }
}