import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../Controller/profile_controller.dart';
import '../Widgets/profile_header.dart';
import '../Widgets/profile_info_card.dart';

class ProfileScreen extends StatelessWidget {
  final VoidCallback goToHome;

  ProfileScreen({super.key, required this.goToHome});

  final ProfileController controller = Get.put(ProfileController());

  @override
  Widget build(BuildContext context) {

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) {
        if (didPop) return;
        goToHome();
      },
      child: Container(
        color: const Color(0xFF1A5ED3),
        child: Column(
          children: [
            // --- Custom AppBar ---
            Padding(
              padding: const EdgeInsets.only(top: 45, bottom: 15, left: 10, right: 10),
              child: Row(
                children: [
                  IconButton(
                    icon: const Icon(Icons.arrow_back, color: Colors.white, size: 28),
                    onPressed: goToHome,
                  ),
                  const Expanded(
                    child: Padding(
                      padding: EdgeInsets.only(right: 45),
                      child: Text(
                        "Profile Details",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                            color: Colors.white,
                            fontSize: 22,
                            fontWeight: FontWeight.bold
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // --- Body Section ---
            Expanded(
              child: Container(
                width: double.infinity,
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(30),
                    topRight: Radius.circular(30),
                  ),
                ),
                child: SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  padding: const EdgeInsets.fromLTRB(20, 25, 20, 100),
                  child: Obx(() => Column(
                    children: [
                      _buildShadowWrapper(
                        child: ProfileHeader(
                          name: controller.name.value,

                        ),
                      ),
                      const SizedBox(height: 20),
                      ProfileInfoCard(label: "User Id", value: controller.userId.value),
                      const SizedBox(height: 15),
                      ProfileInfoCard(label: "Phone", value: controller.phone.value),
                      const SizedBox(height: 15),
                      ProfileInfoCard(label: "Address", value: controller.address.value),
                    ],
                  ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildShadowWrapper({required Widget child}) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 12,
            spreadRadius: 2,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: child,
    );
  }
}