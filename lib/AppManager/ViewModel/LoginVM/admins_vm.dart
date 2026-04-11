import 'package:flutter/material.dart';
import '../../Model/LoginM/admins_model.dart';
import '../../Services/LoginS/admins_service.dart';

class AdminsViewModel extends ChangeNotifier {

  List<AdminsModel> admins = [];

  bool loading = false;

  Future<void> fetchAdmins() async {

    loading = true;
    notifyListeners();

    try {
      admins = await AdminsService.getAdmins();
    } catch (e) {
      print("ERROR : $e");
    }

    loading = false;
    notifyListeners();
  }
}