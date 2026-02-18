import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:medrpha_D/Order/cancelled_orders.dart';
import '../Order/delivered_orders.dart';
import '../Order/pending_orders.dart';
import '../Order/received_orders.dart';

class OrderSection extends StatelessWidget {
  final bool isFullPage;

  const OrderSection({super.key, this.isFullPage = false});

  @override
  Widget build(BuildContext context) {
    if (isFullPage) {
      return Scaffold(
        body: Padding(
          padding: const EdgeInsets.only(top: 20.0),
          child: GridView.count(
            crossAxisCount: 2,
            padding: const EdgeInsets.all(10),
            mainAxisSpacing: 0,
            crossAxisSpacing: 0,
            childAspectRatio: 1.2,
            shrinkWrap: true,
            // Context pass kiya taaki navigation ho sake
            children: _buildAllItems(context),
          ),
        ),
      );
    }

    // --- Home Screen (Horizontal Scroll) ---
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.0, vertical: 10.0),
          child: Text(
            'Orders',
            style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.black87),
          ),
        ),
        SizedBox(
          height: 160,
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            physics: const BouncingScrollPhysics(),
            padding: const EdgeInsets.symmetric(horizontal: 14.0),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: _buildAllItems(context),
            ),
          ),
        ),
      ],
    );
  }

  List<Widget> _buildAllItems(BuildContext context) {
    return [
      _buildIconWithLabel(context, "Pending Orders", CupertinoIcons.clock, Colors.blue, const PendingOrders()),
      _buildIconWithLabel(context, "Received Orders", CupertinoIcons.square_arrow_down, Colors.teal, const ReceivedOrders()),
      _buildIconWithLabel(context, "Delivered Orders", CupertinoIcons.checkmark_square, Colors.orange, const DeliveredOrders()),
      _buildIconWithLabel(context, "Cancelled Orders", CupertinoIcons.xmark_circle, Colors.red, const CancelledOrders()),
    ];
  }

  Widget _buildIconWithLabel(BuildContext context, String title, IconData icon, Color baseColor, Widget? targetScreen) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10.0),
      child: InkWell(
        onTap: () {
          if (targetScreen != null) {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => targetScreen),
            );
          } else {
            // ScaffoldMessenger.of(context).showSnackBar(
            //   SnackBar(content: Text("$title screen coming soon!")),
            // );
          }
        },
        borderRadius: BorderRadius.circular(15),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 90,
              height: 90,
              decoration: BoxDecoration(
                color: baseColor.withOpacity(0.15),
                borderRadius: BorderRadius.circular(15),
                border: Border.all(
                  color: baseColor.withOpacity(0.2),
                  width: 1.5,
                ),
              ),
              child: Icon(icon, size: 32, color: baseColor),
            ),
            const SizedBox(height: 10),
            SizedBox(
              width: 95,
              child: Text(
                title,
                textAlign: TextAlign.center,
                maxLines: 2,
                style: const TextStyle(
                  color: Colors.black87,
                  fontWeight: FontWeight.w600,
                  fontSize: 12,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}