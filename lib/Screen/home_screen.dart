import 'package:delivery/Screen/profile_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import '../Widgets/order_section.dart';
import '../Widgets/payment_section.dart';
import '../Widgets/return_section.dart';
import 'bottom_navbar.dart';
import 'drawer_screen.dart';
import 'home_banner.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    final List<Widget> _screens = [
      const SingleChildScrollView(
        physics: BouncingScrollPhysics(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            HomeBanner(),
            SizedBox(height: 10),
            OrderSection(isFullPage: false),
            PaymentSection(isFullPage: false),
            ReturnSection(isFullPage: false),
            SizedBox(height: 20),
          ],
        ),
      ),

      const OrderSection(isFullPage: true),
      const PaymentSection(isFullPage: true),
      const ReturnSection(isFullPage: true),

      ProfileScreen(
        goToHome: () => setState(() => _selectedIndex = 0),
      ),
    ];

    return PopScope(
      canPop: _selectedIndex == 0,
      onPopInvokedWithResult: (didPop, result) {
        if (didPop) return;
        if (_selectedIndex != 0) {
          setState(() {
            _selectedIndex = 0;
          });
        }
      },
      child: Scaffold(
        drawer: _selectedIndex == 0 ? const DrawerScreen() : null,

        appBar: _selectedIndex <= 3
            ? AppBar(
          title: Text(
            _selectedIndex == 0 ? 'Medrpha' :
            _selectedIndex == 1 ? 'All Orders' :
            _selectedIndex == 2 ? 'All Payments' : 'All Returns',
            style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
          ),
          centerTitle: true,
          backgroundColor: const Color(0xFF1A5ED3),
          foregroundColor: Colors.white,
          elevation: 0,

          leading: _selectedIndex == 0
              ? Builder(
            builder: (context) => IconButton(
              icon: const Icon(CupertinoIcons.bars),
              onPressed: () => Scaffold.of(context).openDrawer(),
            ),
          )
              : IconButton(
            icon: const Icon(CupertinoIcons.arrow_left),
            onPressed: () {
              setState(() {
                _selectedIndex = 0;
              });
            },
          ),

          actions: _selectedIndex == 0
              ? [
            IconButton(
              icon: const Icon(CupertinoIcons.bell),
              onPressed: () {
              },
            ),
          ]
              : null,
        )
            : null,

        body: _screens[_selectedIndex],

        bottomNavigationBar: BottomNavbar(
          currentIndex: _selectedIndex,
          onTap: (index) {
            setState(() {
              _selectedIndex = index;
            });
          },
        ),
      ),
    );
  }
}