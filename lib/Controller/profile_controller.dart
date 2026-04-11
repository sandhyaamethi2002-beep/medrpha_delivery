import 'package:get/get.dart';
import '../AppManager/ViewModel/LoginVM/GetDeliveryPersonById_vm.dart';

class ProfileController extends GetxController {

  final vm = Get.put(GetDeliveryPersonByIdVM());

  RxString name = "".obs;
  RxString userId = "".obs;
  RxString phone = "".obs;
  RxString address = "".obs;

  @override
  void onInit() {
    super.onInit();
    loadProfile();
  }

  void loadProfile() async {

    await vm.fetchDeliveryPerson();

    name.value = vm.deliveryPerson.value.dpName ?? "";
    userId.value = vm.deliveryPerson.value.dpUserId ?? "";
    phone.value = vm.deliveryPerson.value.dpMobile ?? "";
    address.value = vm.deliveryPerson.value.dpAddress ?? "";
  }

  void logout() {}
}