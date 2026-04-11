import 'dart:io';
import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../../Core/Constant/api_constant.dart';
import '../../Model/LoginM/admins_model.dart';

class AdminsService {

  static const String url = ApiConstants.admins;

  static Future<List<AdminsModel>> getAdmins() async {

    final uri = Uri.parse(url);

    print("REQUEST URI : $uri");
    print("REQUEST METHOD : GET");

    final response = await http.get(uri);

    print("STATUS CODE : ${response.statusCode}");
    print("RESPONSE BODY : ${response.body}");

    if (response.statusCode == 200) {

      List data = jsonDecode(response.body);

      return data.map((e) => AdminsModel.fromJson(e)).toList();
    } else {
      throw Exception("Failed to load admins");
    }
  }
}