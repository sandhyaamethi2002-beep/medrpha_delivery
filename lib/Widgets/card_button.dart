import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class CardButton extends StatelessWidget {
  final VoidCallback onTap1;
  final String name;
  final Color color;
  const CardButton({super.key, required this.onTap1, required this.name, required this.color,});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onTap1,
      style: ElevatedButton.styleFrom(
        backgroundColor: color,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 0),
        minimumSize: const Size(0, 36),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        elevation: 0,
      ),

      child: Text(
        name,
        style: GoogleFonts.poppins(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w500),
      ),
    );
  }
}
