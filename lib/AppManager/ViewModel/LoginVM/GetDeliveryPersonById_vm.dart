import 'package:get/get.dart';
import '../../Model/LoginM/GetDeliveryPersonById_model.dart';
import '../../Services/LoginS/GetDeliveryPersonById_service.dart';

class GetDeliveryPersonByIdVM extends GetxController {

  var isLoading = false.obs;
  var deliveryPerson = GetDeliveryPersonByIdModel().obs;

  final GetDeliveryPersonByIdService service = GetDeliveryPersonByIdService();

  @override
  void onInit() {
    fetchDeliveryPerson();
    super.onInit();
  }

  Future<void> fetchDeliveryPerson() async {

    isLoading.value = true;

    final data = await service.getDeliveryPersonById(1);

    if (data != null) {
      deliveryPerson.value = data;
    }

    isLoading.value = false;
  }
}