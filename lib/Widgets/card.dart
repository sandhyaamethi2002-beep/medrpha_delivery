import 'package:delivery/Widgets/pay_now_dialog.dart';
import 'package:flutter/material.dart';
import 'card_button.dart';

class OrderCard extends StatelessWidget {
  final String date;
  final String time;
  final String name;
  final String mobile;
  final String orderId;
  final String amount;
  final String status;
  final VoidCallback onTap;
  final VoidCallback? onStatusTap;
  final VoidCallback? onReturnTap;
  final bool isReceivedScreen;
  final String returnAmount;
  final String netAmount;

  const OrderCard({
    super.key,
    required this.date,
    required this.time,
    required this.name,
    required this.mobile,
    required this.orderId,
    required this.amount,
    required this.status,
    required this.onTap,
    this.onStatusTap,
    this.onReturnTap, // Constructor me add kiya
    this.isReceivedScreen = false,
    required this.returnAmount,
    required this.netAmount,
  });

  @override
  Widget build(BuildContext context) {
    /// STATUS COLOR LOGIC
    Color statusColor = Colors.orange;
    if (status.toLowerCase() == "delivered") {
      statusColor = Colors.green;
    } else if (status.toLowerCase() == "dispatched") {
      statusColor = Colors.blue;
    }

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 12,
            offset: const Offset(0, 4),
          )
        ],
      ),
      child: Column(
        children: [
          /// HEADER
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: const BoxDecoration(
              color: Color(0xFF1A5ED3),
              borderRadius: BorderRadius.vertical(top: Radius.circular(18)),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    const Icon(Icons.calendar_today, color: Colors.white, size: 18),
                    const SizedBox(width: 6),
                    Text(date, style: const TextStyle(color: Colors.white)),
                  ],
                ),
                if (time.isNotEmpty)
                  Text(time, style: const TextStyle(color: Colors.white70)),
              ],
            ),
          ),

          /// BODY
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Text(
                        name,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),

                    /// RIGHT CORNER STATUS
                    if (!isReceivedScreen)
                      GestureDetector(
                        onTap: onStatusTap,
                        child: _buildStatusBadge(status, statusColor),
                      )
                    else
                      Wrap(
                        spacing: 4,
                        children: [

                          GestureDetector(
                            onTap: onReturnTap,
                            child: _buildStatusBadge("Return>", Colors.orange),
                          ),

                          /// DISPATCHED / DELIVERED
                          GestureDetector(
                            onTap: status.toLowerCase() == "delivered"
                                ? null
                                : onStatusTap,
                            child: _buildStatusBadge(
                              status,
                              statusColor,
                            ),
                          ),

                          _buildStatusBadge("Pending", Colors.amber.shade700),
                        ],
                      ),
                  ],
                ),

                const SizedBox(height: 14),
                infoRow(Icons.phone, mobile),
                const SizedBox(height: 8),
                infoRow(Icons.receipt_long, "Order ID : $orderId"),
                const Divider(height: 22),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text("Order Amount", style: TextStyle(color: Colors.grey)),
                        const SizedBox(height: 4),
                        Text("₹$amount", style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w500)),
                      ],
                    ),

                    Row(
                      children: [

                        CardButton(
                          onTap1: onTap,
                          name: "View Details",
                          color: Color(0xFF1A5ED3)),

                        SizedBox(width: 5),

                        if (status.toLowerCase() == "delivered")
                          CardButton(
                            onTap1: () {

                              showDialog(
                                context: context,
                                builder: (context) => PayNowDialog(
                                  userName: name,
                                  orderId: orderId,
                                  orderAmount: amount,
                                  returnAmount: returnAmount,
                                  netAmount: netAmount,
                                ),
                              );
                            },
                            name: "Pay",
                            color: const Color(0xFF1A5ED3),
                          ),

                      ],
                    )
                  ],
                )
              ],
            ),
          )
        ],
      ),
    );
  }

  Widget _buildStatusBadge(String label, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        label,
        style: TextStyle(color: color, fontWeight: FontWeight.bold, fontSize: 10),
      ),
    );
  }

  Widget infoRow(IconData icon, String text) {
    return Row(
      children: [
        Icon(icon, size: 18, color: Colors.grey),
        const SizedBox(width: 8),
        Text(text),
      ],
    );
  }
}