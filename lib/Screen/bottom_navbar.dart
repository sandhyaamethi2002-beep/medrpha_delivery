import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';

class BottomNavbar extends StatelessWidget {
  final int currentIndex;
  final Function(int) onTap;

  const BottomNavbar({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Theme(
      data: Theme.of(context).copyWith(
        splashColor: Colors.transparent,
        highlightColor: Colors.transparent,
        hoverColor: Colors.transparent,
      ),
      child: BottomNavigationBar(
        backgroundColor: const Color(0xFF1A5ED3),
        type: BottomNavigationBarType.fixed,
        currentIndex: currentIndex,
        onTap: onTap,
        selectedItemColor: Colors.white,
        unselectedItemColor: Colors.white70,
        enableFeedback: false,
        selectedFontSize: 14,
        unselectedFontSize: 12,
        showUnselectedLabels: true,
        items: [
          _buildNavItem(CupertinoIcons.house, CupertinoIcons.house_fill, 'Home', 0),
          _buildNavItem(CupertinoIcons.bag, CupertinoIcons.bag_fill, 'Order', 1),
          _buildNavItem(CupertinoIcons.creditcard, CupertinoIcons.creditcard_fill, 'Payment', 2),
          _buildNavItem(CupertinoIcons.arrow_uturn_left, CupertinoIcons.arrow_uturn_left_circle_fill, 'Return', 3),
          _buildNavItem(CupertinoIcons.person, CupertinoIcons.person_fill, 'Profile', 4),
        ],
      ),
    );
  }


  BottomNavigationBarItem _buildNavItem(IconData icon, IconData activeIcon, String label, int index) {
    return BottomNavigationBarItem(
      icon: Icon(
        currentIndex == index ? activeIcon : icon,
        size: currentIndex == index ? 30 : 26,
      ),
      label: label,
    );
  }
}