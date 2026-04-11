import 'dart:io';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'AppManager/ViewModel/LoginVM/admins_vm.dart';
import 'AppManager/ViewModel/LoginVM/login_vm.dart';
import 'AppManager/ViewModel/OrderVM/delivered_orders_vm.dart';
import 'AppManager/ViewModel/OrderVM/get_return_order_vm.dart';
import 'AppManager/ViewModel/OrderVM/getdeliveredorders_vm.dart';
import 'AppManager/ViewModel/OrderVM/pending_orders_vm.dart';
import 'AppManager/ViewModel/OrderVM/save_return_order_vm.dart';
import 'AppManager/ViewModel/OrderVM/update_delivery_status_vm.dart';
import 'Screen/login_screen.dart';
import 'Screen/home_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  HttpOverrides.global = MyHttpOverrides();

  final SharedPreferences prefs = await SharedPreferences.getInstance();
  final int? savedId = prefs.getInt('id');

  runApp(MyApp(isLoggedIn: savedId != null));
}

class MyHttpOverrides extends HttpOverrides {
  @override
  HttpClient createHttpClient(SecurityContext? context) {
    return super.createHttpClient(context)
      ..badCertificateCallback =
          (X509Certificate cert, String host, int port) => true;
  }
}

class MyApp extends StatelessWidget {
  final bool isLoggedIn;
  const MyApp({super.key, required this.isLoggedIn});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AdminsViewModel()),
        ChangeNotifierProvider(create: (_) => LoginViewModel()),
        ChangeNotifierProvider(create: (_) => DeliveredOrdersVM()),
        ChangeNotifierProvider(create: (_) => GetDeliveredOrdersVM()),
        ChangeNotifierProvider(create: (_) => PendingOrdersVM()),
        ChangeNotifierProvider(create: (_) => UpdateDeliveryStatusVM()),
        ChangeNotifierProvider(create: (_) => GetReturnOrderVM()),
        ChangeNotifierProvider(create: (_) => SaveReturnOrderVM()),
      ],


      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Medrpha Delivery',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.orange),
          useMaterial3: true,
        ),
        home: isLoggedIn ? const HomeScreen() : const LoginScreen(),
      ),
    );
  }
}