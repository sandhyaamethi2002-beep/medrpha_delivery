import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../Model/OrderM/update_delivery_status_model.dart';


class UpdateDeliveryStatusService {

  Future<String?> updateDeliveryStatus(UpdateDeliveryStatusModel model) async {

    final uri = Uri.parse(
        "https://deliverypersonnew.medrpha.com/api/OrderApi/update-delivery-status");

    print("-------------API CALL-------------");
    print("URI : $uri");
    print("REQUEST : ${model.toJson()}");

    final Map<String, String> requestBody = {
      'orderId' : model.orderId.toString(),
    };

    final response = await http.post(
      uri,
      body: requestBody,
    );

    print("STATUS CODE : ${response.statusCode}");
    print("RESPONSE : ${response.body}");
    print("----------------------------------");

    if (response.statusCode == 200) {
      return response.body;
    } else {
      throw Exception("Failed to update order");
    }
  }
}