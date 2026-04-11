import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../../Core/Constant/api_constant.dart';
import '../../Model/LoginM/login_model.dart';

class LoginService {

  static const String url = ApiConstants.login;

  Future<LoginModel?> login({
    required int adminId,
    required String userId,
    required String password,
  }) async {

    final uri = Uri.parse(url);

    final body = {
      "adminId": adminId.toString(),
      "userid": userId,
      "password": password
    };

    print("LOGIN URI : $uri");

    print("LOGIN REQUEST : $body");

    try {

      final response = await http.post(
        uri,
        body: body,
      );

      print("LOGIN STATUS : ${response.statusCode}");
      print("LOGIN RESPONSE : ${response.body}");

      if (response.statusCode == 200) {
        return LoginModel.fromJson(jsonDecode(response.body));
      }

    } catch (e) {
      print("LOGIN ERROR : $e");
    }

    return null;
  }
}