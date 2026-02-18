import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:medrpha_D/Order/cancelled_orders.dart';
import 'package:medrpha_D/Order/delivered_orders.dart';
import 'package:medrpha_D/Screen/contact_us.dart';
import 'package:medrpha_D/Screen/logout.dart';
import '../Order/pending_orders.dart';
import '../Widgets/terms_condition_page.dart';

class DrawerScreen extends StatelessWidget {
  const DrawerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      width: MediaQuery.of(context).size.width * 0.75,
      backgroundColor: Colors.white,
      child: Column(
        children: [
          // Blue Header Section
          Container(
            height: 220,
            width: double.infinity,
            color: const Color(0xFF1A5ED3),
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const SizedBox(height: 30),
                // Logo Section
                Container(
                  height: 80,
                  width: 80,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(40),
                  ),
                  padding: const EdgeInsets.all(8),
                  child: Image.asset('assets/logo/img.png'),
                ),
                const SizedBox(height: 15),
                const Text(
                  'Medrpha',
                  style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ),

          Expanded(
            child: ListView(
              padding: EdgeInsets.zero,
              children: [
                _buildMenuTile(context, CupertinoIcons.clock, "Pending Orders", targetScreen: const PendingOrders()),
                _buildMenuTile(context, CupertinoIcons.checkmark_square, "Complete Orders", targetScreen: const DeliveredOrders()),
                _buildMenuTile(context, CupertinoIcons.xmark_circle, "Cancelled Orders", targetScreen: const CancelledOrders()),

                _buildMenuTile(context, CupertinoIcons.doc_text, "Terms & Conditions",
                    targetScreen: const TermsConditionPage()),
                _buildMenuTile(context, CupertinoIcons.chat_bubble_2, "Contact Us",
                    targetScreen: const ContactUs()),

                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 15),
                  child: Divider(),
                ),

                _buildMenuTile(
                    context,
                    CupertinoIcons.square_arrow_left,
                    "Logout",
                    isLogout: true),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMenuTile(BuildContext context, IconData icon, String title,
      {bool isLogout = false, Widget? targetScreen}) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 20),
      leading: Icon(
          icon,
          color: isLogout ? Colors.red : const Color(0xFF1A5ED3),
          size: 24),
      title: Text(
          title,
          style: TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w500,
            color: isLogout ? Colors.red : Colors.black87,
          )),


      trailing: isLogout
          ? null
          : const Icon(
          CupertinoIcons.chevron_right,
          size: 16,
          color: Color(0xFF1A5ED3),
      ),

      onTap: () {
        Navigator.pop(context);

        if (isLogout) {
          showDialog(
            context: context,
            barrierDismissible: false,
            builder: (context) => const LogoutDialog(),
          );
        } else if (targetScreen != null) {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => targetScreen),
          );
        }
      },
    );
  }
}