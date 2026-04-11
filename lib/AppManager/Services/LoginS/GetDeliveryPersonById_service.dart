import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../../Core/Constant/api_constant.dart';
import '../../Model/LoginM/GetDeliveryPersonById_model.dart';

class GetDeliveryPersonByIdService {

  Future<GetDeliveryPersonByIdModel?> getDeliveryPersonById(int id) async {

    // final uri = Uri.parse(
    //     "https://deliverypersonnew.medrpha.com/api/AccountApi/GetDeliveryPersonById/$id");

    final uri = Uri.parse(ApiConstants.profile);

    print("----------- API CALL START -----------");
    print("URI : $uri");
    print("Request Method : GET");
    print("Request ID : $id");

    try {

      final response = await http.get(uri);

      print("Status Code : ${response.statusCode}");
      print("Response Body : ${response.body}");
      print("----------- API CALL END -----------");

      if (response.statusCode == 200) {
        final jsonData = json.decode(response.body);
        return GetDeliveryPersonByIdModel.fromJson(jsonData);
      } else {
        print("API Error");
        return null;
      }

    } catch (e) {
      print("Exception : $e");
      return null;
    }
  }
}