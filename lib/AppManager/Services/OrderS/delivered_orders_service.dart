import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../../Core/Constant/api_constant.dart';
import '../../Model/OrderM/delivered_orders_model.dart';

class DeliveredOrdersService {

  Future<List<DeliveredOrdersModel>> getDeliveredOrders(int dpId) async {

    final uri = Uri.parse(ApiConstants.deliveredOrder(dpId));

    print("API URI: $uri");

    final response = await http.get(uri);

    print("Request Method: GET");
    print("Status Code: ${response.statusCode}");
    print("Response Body: ${response.body}");

    if (response.statusCode == 200) {
      List data = jsonDecode(response.body);
      return DeliveredOrdersModel.listFromJson(data);
    } else {
      throw Exception("Failed to load delivered orders");
    }
  }
}