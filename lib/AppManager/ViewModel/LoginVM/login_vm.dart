import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../Model/LoginM/login_model.dart';
import '../../Services/LoginS/login_service.dart';

class LoginViewModel extends ChangeNotifier {
  final LoginService _service = LoginService();
  bool loading = false;
  LoginModel? loginModel;

  Future<void> savedDataInLocal(LoginData loginData) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setInt("id", loginData.id);
    debugPrint("User ID saved locally: ${loginData.id}");
  }

  Future<bool> login({
    required int adminId,
    required String userId,
    required String password,
  }) async {
    loading = true;
    notifyListeners();

    try {
      loginModel = await _service.login(
        adminId: adminId,
        userId: userId,
        password: password,
      );

      if (loginModel != null && loginModel!.success && loginModel!.data != null) {
        await savedDataInLocal(loginModel!.data!);

        loading = false;
        notifyListeners();
        return true;
      }
    } catch (e) {
      debugPrint("Login Error: $e");
    }

    loading = false;
    notifyListeners();
    return false;
  }

  Future<int?> getSavedId() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.getInt("id");
  }
}