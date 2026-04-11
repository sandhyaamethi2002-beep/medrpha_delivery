import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../Model/OrderM/update_payment_model.dart';

class UpdatePaymentService {
  static const String url =
      "https://deliverypersonnew.medrpha.com/api/OrderApi/update-payment";

  Future<UpdatePaymentResponse> updatePayment(
      UpdatePaymentRequest request) async {
    final uri = Uri.parse(url);

    /// PRINT URI
    print("API URL: $uri");

    /// PRINT REQUEST
    print("REQUEST BODY: ${jsonEncode(request.toJson())}");

    final response = await http.post(
      uri,
      headers: {
        "Content-Type": "application/json",
      },
      body: jsonEncode(request.toJson()),
    );

    /// PRINT RESPONSE
    print("RESPONSE STATUS: ${response.statusCode}");
    print("RESPONSE BODY: ${response.body}");

    if (response.statusCode == 200) {
      return UpdatePaymentResponse.fromJson(response.body);
    } else {
      throw Exception("Failed to update payment");
    }
  }
}