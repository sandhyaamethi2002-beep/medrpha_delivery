import 'package:delivery/Returns/pending_returns.dart';
import 'package:delivery/Returns/return_view_payments.dart';
import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';

import '../Returns/order_returns.dart';

class ReturnSection extends StatelessWidget {
  final bool isFullPage;

  const ReturnSection({super.key, this.isFullPage = false});

  @override
  Widget build(BuildContext context) {
    if (isFullPage) {
      return Scaffold(
        appBar: AppBar(title: const Text("Returns")),
        body: Padding(
          padding: const EdgeInsets.only(top: 20.0),
          child: GridView.count(
            crossAxisCount: 2,
            padding: const EdgeInsets.all(10),
            crossAxisSpacing: 0,
            childAspectRatio: 1.2,
            children: _buildAllItems(context),
          ),
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.0, vertical: 10.0),
          child: Text(
            'Returns',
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
      _buildIconWithLabel(context, "Orders Returns", CupertinoIcons.arrow_counterclockwise, Colors.orange.shade700, const OrderReturns()),
      _buildIconWithLabel(context, "Pending Returns", CupertinoIcons.clock, Colors.blue, const PendingReturns()),
      _buildIconWithLabel(context, "Return View Payments", CupertinoIcons.arrow_uturn_left, Colors.pink.shade700, const ReturnViewPayments()),
    ];
  }

  Widget _buildIconWithLabel(BuildContext context, String title, IconData icon, Color baseColor, Widget? targetPage) {
    return GestureDetector(
      onTap: () {
        if (targetPage != null) {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => targetPage),
          );
        }
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10.0),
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
                softWrap: true,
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