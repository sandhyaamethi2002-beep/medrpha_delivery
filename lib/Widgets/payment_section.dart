import 'package:delivery/Payment/cash_payment.dart';
import 'package:delivery/Payment/return_payment.dart';
import 'package:delivery/Payment/total_payment.dart';
import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import '../Payment/online_payment.dart';
import '../Payment/view_payment.dart';

class PaymentSection extends StatelessWidget {
  final bool isFullPage;

  const PaymentSection({super.key, this.isFullPage = false});

  @override
  Widget build(BuildContext context) {
    if (isFullPage) {
      return Scaffold(
        backgroundColor: Colors.white,
        body: SingleChildScrollView(
          child: Column(
            children: [
              const SizedBox(height: 10),
              GridView.count(
                crossAxisCount: 2,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                padding: const EdgeInsets.all(10),
                mainAxisSpacing: 0,
                crossAxisSpacing: 0,
                childAspectRatio: 1.2,
                children: _buildAllItems(context),
              ),
            ],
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
            'Payments',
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
              // Context pass kiya
              children: _buildAllItems(context),
            ),
          ),
        ),
      ],
    );
  }

  List<Widget> _buildAllItems(BuildContext context) {
    return [
      _buildIconWithLabel(context, "View Payments", CupertinoIcons.creditcard, Colors.indigo, const ViewPayment()),
      _buildIconWithLabel(context, "Online Payments", CupertinoIcons.device_phone_portrait, Colors.pinkAccent, const OnlinePayment()),
      _buildIconWithLabel(context, "Cash Payments", CupertinoIcons.money_dollar, Colors.green.shade600, const CashPayment()),
      _buildIconWithLabel(context, "Total Payments", CupertinoIcons.sum, Colors.purple.shade600, const TotalPayment()),
      _buildIconWithLabel(context, "Return Payments", CupertinoIcons.arrow_2_squarepath, Colors.blueGrey,const ReturnPayment()),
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