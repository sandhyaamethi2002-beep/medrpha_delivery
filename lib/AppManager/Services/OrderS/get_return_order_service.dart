import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../Model/OrderM/get_return_order_model.dart';

class GetReturnOrderService {
  Future<List<GetReturnOrderModel>> getReturnOrders(int orderId) async {
    final uri = Uri.parse(
        "https://deliverypersonnew.medrpha.com/api/OrderApi/get-return-order/$orderId");

    print("API URL: $uri");

    final response = await http.get(uri);

    print("STATUS CODE: ${response.statusCode}");
    print("RESPONSE BODY: ${response.body}");

    if (response.statusCode == 200) {
      List data = jsonDecode(response.body);
      return data.map((e) => GetReturnOrderModel.fromJson(e)).toList();
    } else {
      throw Exception("Failed to load data");
    }
  }
}