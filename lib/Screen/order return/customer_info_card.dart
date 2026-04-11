import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../AppManager/Model/OrderM/get_return_order_model.dart';


class CustomerInfoCard extends StatelessWidget {
  final Color primaryBlue;
  final GetReturnOrderModel order;

  const CustomerInfoCard({
    super.key,
    required this.primaryBlue,
    required this.order,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.shade200, width: 1),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ///  Firm Name
          Text(
            order.firmName,
            style: GoogleFonts.plusJakartaSans(
              fontWeight: FontWeight.w700,
              fontSize: 16,
              color: Colors.black87,
            ),
          ),

          const SizedBox(height: 8),

          ///  Address
          Text(
            "${order.address}, ${order.cityName}, ${order.stateName}, ${order.countryName}, ${order.areaName}",
            style: const TextStyle(
              fontSize: 14,
              color: Colors.blueGrey,
            ),
          ),

          const SizedBox(height: 8),

          ///  Phone
          Row(
            children: [
              Icon(Icons.phone_android_rounded,
                  size: 16, color: primaryBlue),
              const SizedBox(width: 6),
              Text(
                "Phone: ${order.phoneNo}",
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: primaryBlue,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}