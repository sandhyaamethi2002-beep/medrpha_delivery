import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';

import '../Widgets/card.dart';
import '../Widgets/view_detail.dart';


class OrderReturns extends StatefulWidget {
  const OrderReturns ({super.key});

  @override
  State<OrderReturns> createState() => _OrderReturnsState();
}

class _OrderReturnsState extends State<OrderReturns> {
  final TextEditingController _searchController = TextEditingController();


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('Order Return List',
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

            const SizedBox(height: 15),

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