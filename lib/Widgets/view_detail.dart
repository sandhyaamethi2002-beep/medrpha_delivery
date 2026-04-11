import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import '../AppManager/Model/OrderM/GetOrderDetails_model.dart';
import '../AppManager/ViewModel/OrderVM/GetOrderDetails_vm.dart';
import 'mini_card.dart';

class ViewDetailPage extends StatefulWidget {
  final int orderId;
  final bool isFromPending;

  const ViewDetailPage({
    super.key,
    required this.orderId,
    this.isFromPending = false
  });

  @override
  State<ViewDetailPage> createState() => _ViewDetailPageState();
}

class _ViewDetailPageState extends State<ViewDetailPage> {
  final GetOrderDetailsVM vm = GetOrderDetailsVM();
  final Color bgColor = const Color(0xFFF5F7FA);
  final Color primaryBlue = const Color(0xFF1A5ED3);

  @override
  void initState() {
    super.initState();
    vm.fetchOrderDetails(widget.orderId).then((value) {
      if (mounted) setState(() {});
    });
  }

  @override
  Widget build(BuildContext context) {
    Header? header = vm.orderDetails?.header;
    List<Items> items = vm.orderDetails?.items ?? [];

    return Scaffold(
      backgroundColor: bgColor,
      appBar: AppBar(
        backgroundColor: primaryBlue,
        elevation: 0,
        foregroundColor: Colors.white,
        title: const Text("Order Details", style: TextStyle(fontWeight: FontWeight.bold)),
        centerTitle: true,
      ),
      body: vm.isLoading
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildFullWidthCard(
              "To: ${header?.firmName ?? "N/A"}",
              "GSTIN: ${header?.gstin ?? "N/A"}",
              "${header?.address ?? ""}, ${header?.city ?? ""}, ${header?.state ?? ""}",
            ),
            const SizedBox(height: 20),
            GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: 2,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 2.1,
              children: [
                MiniCard(label: "Order Status", value: header?.orderStatusText ?? "N/A", valueColor: Colors.blue),
                MiniCard(label: "Transaction ID", value: header?.transactionId ?? "N/A", valueColor: Colors.orange),
                MiniCard(label: "Date", value: header?.orderDatetime?.split('T')[0] ?? "N/A"),
                MiniCard(label: "Payment Mode", value: header?.paymentStatusMode ?? "N/A"),
                MiniCard(label: "Order Id:", value: "${header?.orderId ?? ""}"),
                MiniCard(label: "Total Amount:", value: "₹${header?.orderAmount?.toStringAsFixed(2) ?? "0.00"}"),
              ],
            ),
            const SizedBox(height: 25),
            const Text("Product Details", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: items.length,
              itemBuilder: (context, index) {
                final item = items[index];
                return _buildTransactionCard(
                  productName: item.productName ?? "N/A",
                  qty: "${item.updateqty ?? 0}",
                  expiry: item.dtExpiryDate ?? "N/A",
                  batch: item.batchNumber ?? "N/A",
                  amount: "${item.liverate?.toStringAsFixed(2) ?? "0.00"}",
                  mrp: "${item.mrp?.toStringAsFixed(2) ?? "0.00"}",
                  hsn: item.hsnCode ?? "N/A",
                  rate: "${item.rate?.toStringAsFixed(2) ?? "0.00"}",
                  gst: "${item.gstPer?.toStringAsFixed(1) ?? "0"}%",
                  statusText: "Pending",
                );
              },
            )
          ],
        ),
      ),
    );
  }

  Widget _buildFullWidthCard(String title, String subTitle, String address) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10)],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 4),
          Text(address, style: const TextStyle(color: Colors.grey, fontSize: 13)),
          const SizedBox(height: 8),
          Text(subTitle, style: const TextStyle(color: Colors.blue, fontSize: 13, fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }

  Widget _buildTransactionCard({
    required String productName, required String qty, required String expiry,
    required String batch, required String amount, required String mrp,
    required String hsn, required String rate, required String gst,
    required String statusText,
  }) {
    Color statusColor = statusText.toLowerCase() == "pending" ? Colors.orange : Colors.green;

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10)],
      ),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(productName, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
                    const SizedBox(height: 4),
                    Text("Qty: $qty | MRP: ₹$mrp | Batch: $batch", style: const TextStyle(color: Colors.grey, fontSize: 12)),
                    Text("HSN: $hsn | Rate: ₹$rate | GST: $gst", style: const TextStyle(color: Colors.blueGrey, fontSize: 11, fontWeight: FontWeight.w500)),
                  ],
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  const Text("Net Amt", style: TextStyle(fontSize: 10, color: Colors.grey)),
                  Text("₹$amount", style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Colors.blue)),
                ],
              ),
            ],
          ),
          const Divider(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text("Expiry: $expiry", style: const TextStyle(color: Colors.grey, fontSize: 12)),
              Text(
                  statusText,
                  style: TextStyle(color: statusColor, fontWeight: FontWeight.bold, fontSize: 12)
              ),
            ],
          )
        ],
      ),
    );
  }
}