import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../../Core/Constant/api_constant.dart';
import '../../Model/OrderM/getdeliveredorders_model.dart';

class GetDeliveredOrdersService {

  Future<List<GetDeliveredOrdersModel>> getDeliveredOrders(int dpersonid) async {

    final String urlString = ApiConstants.getDeliveredOrders(dpersonid);

    final Uri uri = Uri.parse(urlString);

    print("------------- API CALL -------------");
    print("URI : $uri");
    print("Request : dpersonid = $dpersonid");

    try {
      final response = await http.get(uri);

      print("Status Code : ${response.statusCode}");
      print("Response : ${response.body}");

      if (response.statusCode == 200) {
        List data = json.decode(response.body);

        return data
            .map((e) => GetDeliveredOrdersModel.fromJson(e))
            .toList();
      } else {
        throw Exception("Failed to load orders: ${response.statusCode}");
      }
    } catch (e) {

      print("Error in GetDeliveredOrdersService: $e");
      rethrow;
    }
  }
}