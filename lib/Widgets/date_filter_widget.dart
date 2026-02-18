import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:intl/intl.dart';

class DateFilterWidget extends StatelessWidget {
  final DateTime? startDate;
  final DateTime? endDate;
  final Function(bool isStartDate) onSelectDate;

  const DateFilterWidget({
    super.key,
    required this.startDate,
    required this.endDate,
    required this.onSelectDate,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 15.0),
      child: Row(
        children: [
          // Start Date
          Expanded(
            child: InkWell(
              onTap: () => onSelectDate(true),
              child: _buildDateTile(
                "Start Date",
                startDate != null ? DateFormat('dd/MM/yyyy').format(startDate!) : "Select Date",
                CupertinoIcons.calendar,
              ),
            ),
          ),
          const SizedBox(width: 10),
          // End Date
          Expanded(
            child: InkWell(
              onTap: () => onSelectDate(false),
              child: _buildDateTile(
                "End Date",
                endDate != null ? DateFormat('dd/MM/yyyy').format(endDate!) : "Select Date",
                CupertinoIcons.calendar,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDateTile(String label, String value, IconData icon) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: const TextStyle(fontSize: 12, color: Colors.grey)),
          const SizedBox(height: 5),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(value, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13)),
              Icon(icon, size: 18, color: const Color(0xFF1A5ED3)),
            ],
          ),
        ],
      ),
    );
  }
}