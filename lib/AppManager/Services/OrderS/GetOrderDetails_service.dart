import 'dart:convert';
import 'dart:developer';
import 'package:http/http.dart' as http;
import '../../../Core/Constant/api_constant.dart';
import '../../Model/OrderM/GetOrderDetails_model.dart';

class GetOrderDetailsService {

  Future<GetOrderDetailsModel?> getOrderDetails(int orderId) async {
    try {
      final String url = ApiConstants.orderDetails(orderId.toString());
      final Uri uri = Uri.parse(url);

      log("--- API CALL START ---");
      log("REQUEST URI : $uri");

      final response = await http.get(uri);

      log("STATUS CODE : ${response.statusCode}");
      log("RESPONSE BODY : ${response.body}");

      if (response.statusCode == 200) {
        final Map<String, dynamic> decodedData = jsonDecode(response.body);

        return GetOrderDetailsModel.fromJson(decodedData);
      } else {
        log("Error: Server returned status code ${response.statusCode}");
        return null;
      }
    } catch (e) {
      log("Exception in getOrderDetails: $e");
      return null;
    }
  }
}