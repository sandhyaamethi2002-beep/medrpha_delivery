import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import '../Widgets/add_new_payment.dart';
import '../Widgets/card.dart';
import '../Widgets/date_filter_widget.dart';
import '../Widgets/view_detail.dart';

class OnlinePayment extends StatefulWidget {
  const OnlinePayment({super.key});

  @override
  State<OnlinePayment> createState() => _OnlinePaymentState();
}

class _OnlinePaymentState extends State<OnlinePayment> {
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
            useMaterial3: true,
            colorScheme: const ColorScheme.light(
              primary: Color(0xFF1A5ED3),
              onPrimary: Colors.white,
              surface: Colors.white,
            ),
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
        title: const Text('Online Payment',
            style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
        centerTitle: true,
        backgroundColor: const Color(0xFF1A5ED3),
        foregroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(CupertinoIcons.arrow_left),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(15.0),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      ElevatedButton.icon(
                        onPressed: () {
                          showDialog(
                            context: context,
                            barrierDismissible: false,
                            builder: (BuildContext context) {
                              return const PaymentDialog();
                            },
                          );
                        },
                        label: const Text("Add New Payment",
                            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF1A5ED3),
                          padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                          elevation: 0,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 15),

                  // --- Date Picker Widget ---
                  DateFilterWidget(
                    startDate: startDate,
                    endDate: endDate,
                    onSelectDate: (isStartDate) => _selectDate(isStartDate),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 10),

            OrderCard(
              date: "02-11-2025",
              time: "4:47 PM",
              name: "Demo (1)",
              mobile: "9511415608",
              orderId: "17254",
              amount: "95.00",
              status: "Delivered",
              returnAmount: "0.00",
              netAmount: "95.00",

              onTap: () {
                // Detail page logic
              },
            ),
          ],
        ),
      ),
    );
  }
}