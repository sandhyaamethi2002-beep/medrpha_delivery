import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';

import '../Widgets/mini_card.dart';

class ReturnViewPayments extends StatefulWidget {
  const ReturnViewPayments ({super.key});

  @override
  State<ReturnViewPayments> createState() => _ReturnViewPaymentsState();
}

class _ReturnViewPaymentsState extends State<ReturnViewPayments> {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('Return View Payments',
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
                      MiniCard(label: "Received Amount", value: "₹ 2672.00"),
                      MiniCard(label: "Final Amount", value: "₹ 2672.00", valueColor: Colors.teal),
                      MiniCard(label: "Pending Amount", value: "₹ 0.00", valueColor: Colors.deepOrange),
                    ],
                  ),
                ],
              ),
            ),
                      ],
        ),
      ),
    );
  }
}