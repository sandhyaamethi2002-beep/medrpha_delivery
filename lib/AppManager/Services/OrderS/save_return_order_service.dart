import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../Model/OrderM/save_return_order_model.dart';


class SaveReturnOrderService {
  static const String url =
      "https://deliverypersonnew.medrpha.com/api/OrderApi/save-return-order";

  Future<SaveReturnOrderResponse?> saveReturnOrder(
      SaveReturnOrderRequest request) async {
    try {
      final uri = Uri.parse(url);

      print("API URL: $uri");

      print("REQUEST BODY: ${jsonEncode(request.toJson())}");

      final response = await http.post(
        uri,
        headers: {
          "Content-Type": "application/json",
        },
        body: jsonEncode(request.toJson()),
      );

      print("STATUS CODE: ${response.statusCode}");
      print("RESPONSE BODY: ${response.body}");

      if (response.statusCode == 200) {
        final json = jsonDecode(response.body);
        return SaveReturnOrderResponse.fromJson(json);
      } else {
        print("API ERROR");
        return null;
      }
    } catch (e) {
      print("EXCEPTION: $e");
      return null;
    }
  }
}