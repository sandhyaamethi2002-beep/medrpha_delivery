import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../AppManager/ViewModel/OrderVM/update_payment_vm.dart';

class PayNowDialog extends StatefulWidget {
  final String userName;
  final String orderId;
  final String orderAmount;
  final String returnAmount;
  final String netAmount;

  const PayNowDialog({
    super.key,
    required this.userName,
    required this.orderId,
    required this.orderAmount,
    required this.returnAmount,
    required this.netAmount,
  });

  @override
  State<PayNowDialog> createState() => _PayNowDialogState();
}

class _PayNowDialogState extends State<PayNowDialog> {
  String selectedPaymentMode = "Select";
  final List<String> paymentOptions = ["Select", "Cash"];

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
      backgroundColor: Colors.white,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// HEADER
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Order",
                  style: GoogleFonts.poppins(
                    fontSize: 22,
                    fontWeight: FontWeight.w600,
                    color: Colors.black,
                  ),
                ),
                IconButton(
                  onPressed: () => Navigator.pop(context),
                  icon: const Icon(Icons.close, color: Colors.grey, size: 28),
                ),
              ],
            ),

            const Divider(height: 10, thickness: 1, color: Color(0xFFEEEEEE)),
            const SizedBox(height: 15),

            /// DATA ROWS
            _buildDetailRow("User", widget.userName),
            _buildDetailRow("Order Id", widget.orderId),
            _buildDetailRow("Order Amount", widget.orderAmount),
            _buildDetailRow("Return Amount", widget.returnAmount),
            _buildDetailRow("Net Amount", widget.netAmount),

            const SizedBox(height: 25),

            /// PAYMENT MODE LABEL
            Text(
              "Order Status",
              style: GoogleFonts.poppins(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: Colors.black,
              ),
            ),
            const SizedBox(height: 12),

            /// DROPDOWN (UI as per Image)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
              decoration: BoxDecoration(
                color: const Color(0xFFF5F5F5),
                borderRadius: BorderRadius.circular(15),
                border: Border.all(color: Colors.grey.shade300),
              ),
              child: DropdownButtonHideUnderline(
                child: DropdownButton<String>(
                  isExpanded: true,
                  value: selectedPaymentMode,
                  icon: const Icon(Icons.keyboard_arrow_down_rounded, color: Colors.blue),
                  items: paymentOptions.map((String value) {
                    return DropdownMenuItem<String>(
                      value: value,
                      child: Text(value, style: GoogleFonts.poppins(fontSize: 16, color: Colors.black54)),
                    );
                  }).toList(),
                  onChanged: (newValue) {
                    setState(() {
                      selectedPaymentMode = newValue!;
                    });
                  },
                ),
              ),
            ),

            const SizedBox(height: 35),

            /// BUTTONS
            Row(
              children: [
                // CLOSE BUTTON
                Expanded(
                  child: MaterialButton(
                    onPressed: () => Navigator.pop(context),
                    color: const Color(0xFFEEEEEE),
                    elevation: 0,
                    height: 55,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    child: Text(
                      "Close",
                      style: GoogleFonts.poppins(
                          color: Colors.black,
                          fontWeight: FontWeight.w600,
                          fontSize: 16
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 15),

                // UPDATE BUTTON (Logic: Green if Cash is selected)
                Expanded(
                  child: MaterialButton(
                    onPressed: selectedPaymentMode == "Select"
                        ? null
                        : () async {
                      final vm = UpdatePaymentVM();

                      bool success = await vm.updatePayment(
                        dpId: 1,
                        netAmount: double.parse(widget.netAmount).toInt(),
                        orderId: int.parse(widget.orderId),
                      );

                      if (success) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text(vm.message)),
                        );
                        Navigator.pop(context, selectedPaymentMode);
                      } else {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text("Failed: ${vm.message}")),
                        );
                      }
                    },
                    color: selectedPaymentMode == "Cash"
                        ? const Color(0xFF2ECC71)
                        : const Color(0xFFDDDDDD),
                    disabledColor: const Color(0xFFE0E0E0),
                    elevation: 0,
                    height: 55,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12)),
                    child: Text(
                      "Update",
                      style: GoogleFonts.poppins(
                        color: selectedPaymentMode == "Cash"
                            ? Colors.white
                            : Colors.black26,
                        fontWeight: FontWeight.w600,
                        fontSize: 16,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  /// Custom Detail Row
  Widget _buildDetailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          SizedBox(
            width: 130,
            child: Text(
              label,
              style: GoogleFonts.poppins(
                  color: Colors.black,
                  fontSize: 15,
                  fontWeight: FontWeight.w700),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: GoogleFonts.poppins(
                  color: Colors.black87,
                  fontSize: 15,
                  fontWeight: FontWeight.w500),
            ),
          ),
        ],
      ),
    );
  }
}