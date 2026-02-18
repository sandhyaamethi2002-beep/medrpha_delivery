import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import '../Widgets/date_filter_widget.dart';
import '../Widgets/mini_card.dart';

class ViewPayment extends StatefulWidget {
  const ViewPayment({super.key});

  @override
  State<ViewPayment> createState() => _ViewPaymentState();
}

class _ViewPaymentState extends State<ViewPayment> {
  DateTime? startDate;
  DateTime? endDate;

  final Color primaryBlue = const Color(0xFF1A5ED3);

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
            colorScheme: ColorScheme.light(
              primary: primaryBlue,
              onPrimary: Colors.white,
              surface: Colors.white,
              onSurface: Colors.black,
              secondary: primaryBlue,
            ),
            datePickerTheme: DatePickerThemeData(
              headerBackgroundColor: Colors.white,
              headerForegroundColor: Colors.black,
              backgroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(28),
              ),
            ),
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
      backgroundColor: const Color(0xFFF8FAFF),
      appBar: AppBar(
        title: const Text(
          'View Payment',
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        centerTitle: true,
        backgroundColor: primaryBlue,
        foregroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(CupertinoIcons.arrow_left),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // --- Stats Grid calling MiniStatCard ---
                  GridView.count(
                    crossAxisCount: 2,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    childAspectRatio: 2.2,
                    mainAxisSpacing: 12,
                    crossAxisSpacing: 12,
                    children: const [
                      MiniCard(label: "Paid Amount", value: "₹ 4000.00"),
                      MiniCard(label: "Total Amount", value: "₹ 6795.00"),
                      MiniCard(label: "Balance Amount", value: "₹ 2795.00"),
                      MiniCard(label: "Due Amount", value: "₹ 123.00", valueColor: Colors.redAccent),
                      MiniCard(label: "Return Amount", value: "₹ 0.00"),
                      MiniCard(label: "Credit Limit", value: "₹ 0.00", valueColor: Colors.teal),
                      MiniCard(label: "Remaining Limit", value: "₹ -123.00", valueColor: Colors.deepOrange),
                    ],
                  ),

                  const SizedBox(height: 25),

                  const Text("Filter by Date",
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.black87)),
                  const SizedBox(height: 12),

                  DateFilterWidget(
                    startDate: startDate,
                    endDate: endDate,
                    onSelectDate: (isStartDate) => _selectDate(isStartDate),
                  ),

                  const SizedBox(height: 30),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text("Recent Transactions",
                          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                      TextButton(
                          onPressed: () {},
                          child: Text("See All", style: TextStyle(color: primaryBlue))
                      )
                    ],
                  ),

                  _buildTransactionCard(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // --- Transaction Card UI ---
  Widget _buildTransactionCard() {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
              color: Colors.black.withOpacity(0.04),
              blurRadius: 15,
              offset: const Offset(0, 8))
        ],
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  CircleAvatar(
                    backgroundColor: Colors.green.withOpacity(0.1),
                    child: const Icon(CupertinoIcons.arrow_down_left,
                        color: Colors.green, size: 20),
                  ),
                  const SizedBox(width: 12),
                  const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("Amount Paid",
                          style: TextStyle(fontSize: 12, color: Colors.grey)),
                      Text("₹ 4000.00",
                          style: TextStyle(
                              fontSize: 18, fontWeight: FontWeight.bold)),
                    ],
                  )
                ],
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                decoration: BoxDecoration(
                  color: Colors.green.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Text("Confirm",
                    style: TextStyle(
                        color: Colors.green,
                        fontSize: 12,
                        fontWeight: FontWeight.bold)),
              )
            ],
          ),
          const Divider(height: 30),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _cardInfoItem("Payment Mode", "UPI", CupertinoIcons.creditcard),
              _cardInfoItem("Date", "01 Nov 2025", CupertinoIcons.calendar_today),
            ],
          )
        ],
      ),
    );
  }

  Widget _cardInfoItem(String label, String value, IconData icon) {
    return Row(
      children: [
        Icon(icon, size: 14, color: Colors.grey),
        const SizedBox(width: 6),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(label, style: const TextStyle(fontSize: 10, color: Colors.grey)),
            Text(value,
                style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600)),
          ],
        )
      ],
    );
  }
}