import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import '../Widgets/date_filter_widget.dart';

class TotalPayment extends StatefulWidget {
  const TotalPayment ({super.key});

  @override
  State<TotalPayment> createState() => _TotalPaymentState();
}

class _TotalPaymentState extends State<TotalPayment> {
  DateTime? startDate;
  DateTime? endDate;

  Future<void> _selectDate(bool isStartDate) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime(2101),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            useMaterial3: true,
            colorScheme: const ColorScheme.light(
              primary: Color(0xFF1A5ED3),
              onPrimary: Colors.white,
              surface: Colors.white,
            ),
          ),
          child: child!,
        );
      },
    );
    if (picked != null) {
      setState(() {
        if (isStartDate) startDate = picked;
        else endDate = picked;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('Total Payments',
            style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
        centerTitle: true,
        backgroundColor: const Color(0xFF1A5ED3),
        foregroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(CupertinoIcons.arrow_left),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(15.0),
              child: Column(
                children: [

                  // --- Date Picker Widget ---
                  DateFilterWidget(
                    startDate: startDate,
                    endDate: endDate,
                    onSelectDate: (isStartDate) => _selectDate(isStartDate),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 10),

          ],
        ),
      ),
    );
  }
}