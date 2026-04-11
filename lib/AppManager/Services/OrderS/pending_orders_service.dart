import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../Model/OrderM/pending_orders_model.dart';

class PendingOrdersService {

  static const String baseUrl =
      "https://deliverypersonnew.medrpha.com/api/OrderApi/pending-orders";

  Future<List<PendingOrdersModel>> fetchPendingOrders(int dpersonid) async {

    final uri = Uri.parse("$baseUrl/$dpersonid");

    print("========== API CALL ==========");
    print("URI : $uri");
    print("Request Method : GET");
    print("Request Body : { dpersonid : $dpersonid }");

    final response = await http.get(uri);

    print("Status Code : ${response.statusCode}");
    print("Response Body : ${response.body}");
    print("========== END API ==========");

    if (response.statusCode == 200) {

      List data = jsonDecode(response.body);

      return data
          .map((e) => PendingOrdersModel.fromJson(e))
          .toList();
    } else {
      throw Exception("Failed to load pending orders");
    }
  }
}