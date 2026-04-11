import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../AppManager/Model/OrderM/save_return_order_model.dart';
import '../../AppManager/ViewModel/OrderVM/get_return_order_vm.dart';
import '../../AppManager/ViewModel/OrderVM/save_return_order_vm.dart';
import 'order_header_widget.dart';
import 'customer_info_card.dart';
import 'product_return_item.dart';
import 'package:google_fonts/google_fonts.dart';

class OrderReturnScreen extends StatefulWidget {
  final int orderId;

  const OrderReturnScreen({super.key, required this.orderId});

  @override
  State<OrderReturnScreen> createState() => _OrderReturnScreenState();
}

class _OrderReturnScreenState extends State<OrderReturnScreen> {
  final Color primaryBlue = const Color(0xFF1A5ED3);
  final Color scaffoldBg = const Color(0xFFF4F7FE);

  List<int> returnQuantities = [];

  final TextEditingController remarkController = TextEditingController();

  @override
  void initState() {
    super.initState();
    final vm = context.read<GetReturnOrderVM>();
    vm.fetchOrders(widget.orderId);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: primaryBlue,
        title: const Text("RETURN ORDER"),
      ),
      body: Consumer<GetReturnOrderVM>(
        builder: (context, vm, _) {
          if (vm.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (vm.orders.isEmpty) {
            return const Center(child: Text("No Data"));
          }

          final order = vm.orders.first;

          // init qty list
          if (returnQuantities.length != vm.orders.length) {
            returnQuantities =
                List.generate(vm.orders.length, (index) => 0);
          }

          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                /// HEADER
                OrderHeaderWidget(
                  primaryBlue: primaryBlue,
                  order: order,
                ),

                const SizedBox(height: 20),

                /// CUSTOMER
                CustomerInfoCard(
                  primaryBlue: primaryBlue,
                  order: order,
                ),

                const SizedBox(height: 20),

                /// LINE ITEMS
                _buildSectionLabel("Line Items"),

                ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: vm.orders.length,
                  itemBuilder: (context, index) {
                    final item = vm.orders[index];

                    return Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: ProductReturnItem(
                        item: item,
                        quantity: returnQuantities[index],
                        primaryBlue: primaryBlue,
                        scaffoldBg: scaffoldBg,
                        onIncrement: () {
                          if (returnQuantities[index] < item.qty) {
                            setState(() => returnQuantities[index]++);
                          } else {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text("Max return qty is ${item.qty}"),
                              ),
                            );
                          }
                        },
                        onDecrement: () {
                          setState(() {
                            if (returnQuantities[index] > 0) {
                              returnQuantities[index]--;
                            }
                          });
                        },
                      ),
                    );
                  },
                ),

                const SizedBox(height: 24),

                /// REMARK FIELD
                _buildSectionLabel("Return Reason / Remarks"),
                _buildRemarkField(),

                const SizedBox(height: 32),

                /// SUBMIT BUTTON
                _buildSubmitButton(vm),
              ],
            ),
          );
        },
      ),
    );
  }

  ///  Section Label
  Widget _buildSectionLabel(String text) {
    return Padding(
      padding: const EdgeInsets.only(left: 4, bottom: 8),
      child: Text(
        text.toUpperCase(),
        style: GoogleFonts.plusJakartaSans(
          fontSize: 12,
          fontWeight: FontWeight.w800,
          color: Colors.blueGrey.shade400,
        ),
      ),
    );
  }

  ///  Remark Field
  Widget _buildRemarkField() {
    return TextField(
      controller: remarkController,
      maxLines: 3,
      decoration: InputDecoration(
        hintText: "Enter reason for return...",
        filled: true,
        fillColor: Colors.white,
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: Colors.grey.shade200),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: primaryBlue),
        ),
      ),
    );
  }

  ///  Submit Button
  Widget _buildSubmitButton(GetReturnOrderVM vm) {
    return Consumer<SaveReturnOrderVM>(
      builder: (context, saveVM, _) {
        return SizedBox(
          width: double.infinity,
          height: 56,
          child: ElevatedButton(
            onPressed: saveVM.isLoading
                ? null
                : () async {
              final items = <ReturnItem>[];

              for (int i = 0; i < vm.orders.length; i++) {
                if (returnQuantities[i] > 0) {
                  items.add(
                    ReturnItem(
                      orderDetailsId: vm.orders[i].orderDetailsId,
                      qty: returnQuantities[i],
                    ),
                  );
                }
              }

              if (items.isEmpty) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Select at least 1 item")),
                );
                return;
              }

              final success =
              await context.read<SaveReturnOrderVM>().submitReturnOrder(
                orderId: widget.orderId,
                remark: remarkController.text,
                items: items,
              );

              if (success) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Return Submitted ")),
                );

                Navigator.pop(context);
              } else {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Failed ")),
                );
              }
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: primaryBlue,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            child: saveVM.isLoading
                ? const CircularProgressIndicator(color: Colors.white)
                : Text(
              "CONFIRM RETURN",
              style: GoogleFonts.roboto(
                color: Colors.white,
                fontWeight: FontWeight.w800,
                fontSize: 16,
              ),
            ),
          ),
        );
      },
    );
  }
}