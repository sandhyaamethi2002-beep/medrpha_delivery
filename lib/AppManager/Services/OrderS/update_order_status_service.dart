import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../Model/OrderM/update_order_status_model.dart';

class UpdateOrderStatusService {

  static const String url =
      "https://deliverypersonnew.medrpha.com/api/OrderApi/update-Order-status";

  Future<UpdateOrderStatusResponseModel?> updateOrderStatus(
      UpdateOrderStatusModel request) async {

    try {

      Uri uri = Uri.parse(url);

      print("------------API CALL------------");
      print("URI : $uri");
      print("Request : ${request.toJson()}");

      final response = await http.post(
        uri,
        body: {
          "orderId": request.orderId.toString(),
        },
      );

      print("Status Code : ${response.statusCode}");
      print("Response : ${response.body}");
      print("--------------------------------");

      if (response.statusCode == 200) {
        return UpdateOrderStatusResponseModel.fromJson(response.body);
      }

    } catch (e) {
      print("API ERROR : $e");
    }

    return null;
  }
}