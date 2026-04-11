import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../AppManager/Model/OrderM/get_return_order_model.dart';

class OrderHeaderWidget extends StatelessWidget {
  final Color primaryBlue;
  final GetReturnOrderModel order;

  const OrderHeaderWidget({
    super.key,
    required this.primaryBlue,
    required this.order,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.grey.shade200, width: 1),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 15,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        children: [
          ///  TOP COMPANY INFO
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "ARMC PHARMA PRIVATE LIMITED",
                  style: GoogleFonts.poppins(
                    fontWeight: FontWeight.w800,
                    fontSize: 18,
                    color: primaryBlue,
                  ),
                ),
                const SizedBox(height: 12),
                _iconDetail(Icons.location_on_outlined,
                    "Ghaziabad, Uttar Pradesh - 201014"),
                _iconDetail(Icons.fingerprint_rounded,
                    "GST: 09AAWCA3074B1ZK"),
                _iconDetail(Icons.description_outlined,
                    "DLN: WLF20B2025UP006678, WLF21B2025UP006647"),
                _iconDetail(Icons.phone_android_rounded,
                    "Tel: (+91) 9511415608"),
              ],
            ),
          ),

          /// ORDER DETAILS (DYNAMIC)
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: primaryBlue.withOpacity(0.05),
              borderRadius:
              const BorderRadius.vertical(bottom: Radius.circular(20)),
              border: Border(
                top: BorderSide(color: Colors.grey.shade100),
              ),
            ),
            child: Column(
              children: [
                Row(
                  children: [
                    Expanded(
                      child: _gridInfo(
                        "Date",
                        _formatDate(order.orderDate),
                      ),
                    ),
                    Expanded(
                      child: _gridInfo(
                        "Invoice No.",
                        order.invoiceNo,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),

                Row(
                  children: [
                    Expanded(
                      child: _gridInfo(
                        "Order Id",
                        order.orderId.toString(),
                      ),
                    ),
                    Expanded(
                      child: _gridInfo(
                        "Transaction Id",
                        order.transactionId,
                      ),
                    ),
                  ],
                ),

                const Divider(height: 24),

                _summaryRow(
                  "Order Status",
                  order.orderStatus,
                  isStatus: true,
                ),

                const SizedBox(height: 4),

                _summaryRow(
                  "Total Amount",
                  "₹ ${order.orderAmount}",
                  isAmount: true,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  ///  ICON ROW
  Widget _iconDetail(IconData icon, String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 16, color: Colors.grey.shade600),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(fontSize: 14, color: Colors.black87),
            ),
          ),
        ],
      ),
    );
  }

  ///  GRID INFO
  Widget _gridInfo(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label,
            style: const TextStyle(fontSize: 12, color: Colors.blueGrey)),
        Text(
          value,
          style: GoogleFonts.plusJakartaSans(
            fontSize: 13,
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    );
  }

  ///  SUMMARY ROW
  Widget _summaryRow(String label, String value,
      {bool isStatus = false, bool isAmount = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label,
            style: const TextStyle(fontSize: 14, color: Colors.blueGrey)),
        Text(
          value,
          style: GoogleFonts.plusJakartaSans(
            fontSize: isAmount ? 16 : 13,
            fontWeight: FontWeight.bold,
            color: isStatus
                ? Colors.green
                : (isAmount ? primaryBlue : Colors.black),
          ),
        ),
      ],
    );
  }

  ///  DATE FORMAT FUNCTION
  String _formatDate(DateTime date) {
    return "${date.day} ${_monthName(date.month)} ${date.year}";
  }

  String _monthName(int month) {
    const months = [
      "Jan", "Feb", "Mar", "Apr", "May", "Jun",
      "Jul", "Aug", "Sep", "Oct", "Nov", "Dec"
    ];
    return months[month - 1];
  }
}