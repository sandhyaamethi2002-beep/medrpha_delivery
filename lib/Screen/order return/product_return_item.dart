import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../AppManager/Model/OrderM/get_return_order_model.dart';

class ProductReturnItem extends StatelessWidget {
  final GetReturnOrderModel item;
  final int quantity;
  final VoidCallback onIncrement;
  final VoidCallback onDecrement;
  final Color primaryBlue;
  final Color scaffoldBg;

  const ProductReturnItem({
    super.key,
    required this.item,
    required this.quantity,
    required this.onIncrement,
    required this.onDecrement,
    required this.primaryBlue,
    required this.scaffoldBg,
  });

  @override
  Widget build(BuildContext context) {
    String formattedDate =
        "${item.expiryDate.day} ${_monthName(item.expiryDate.month)} ${item.expiryDate.year}";

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.shade200, width: 1),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "${item.productName} (${item.companyName})",
                          style: GoogleFonts.plusJakartaSans(
                            fontWeight: FontWeight.w700,
                            fontSize: 14,
                            color: Colors.black87,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          "Batch: ${item.batchNumber}  |  Exp: $formattedDate",
                          style: const TextStyle(
                              fontSize: 12, color: Colors.blueGrey),
                        ),
                      ]),
                ),
              ],
            ),
          ),

          const Divider(height: 1, thickness: 1),

          Padding(
            padding:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _buildStatusChip("Qty: ${item.qty}", Colors.blueGrey),
                _buildQtySelector(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  String _monthName(int month) {
    const months = [
      "Jan", "Feb", "Mar", "Apr", "May", "Jun",
      "Jul", "Aug", "Sep", "Oct", "Nov", "Dec"
    ];
    return months[month - 1];
  }

  Widget _buildQtySelector() {
    return Row(
      children: [
        Text(
          "Return Qty",
          style: GoogleFonts.plusJakartaSans(
              fontSize: 12, fontWeight: FontWeight.w600),
        ),
        const SizedBox(width: 10),
        Container(
          decoration: BoxDecoration(
            color: scaffoldBg,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: Colors.grey.shade300),
          ),
          child: Row(
            children: [
              IconButton(
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(),
                onPressed: onDecrement,
                icon: const Icon(
                  Icons.remove_circle_outline,
                  size: 28,
                  color: Colors.redAccent,
                ),
              ),
              Padding(
                padding:
                const EdgeInsets.symmetric(horizontal: 12),
                child: Text(
                  "$quantity",
                  style: const TextStyle(
                      fontWeight: FontWeight.bold, fontSize: 16),
                ),
              ),
              IconButton(
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(),
                onPressed: quantity < item.qty ? onIncrement : null,
                icon: Icon(
                  Icons.add_circle_outline,
                  size: 28,
                  color: quantity < item.qty
                      ? primaryBlue
                      : Colors.grey,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildStatusChip(String text, Color color) {
    return Container(
      padding:
      const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        text,
        style: TextStyle(
          color: color,
          fontSize: 11,
          fontWeight: FontWeight.w800,
        ),
      ),
    );
  }
}