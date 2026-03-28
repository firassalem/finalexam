import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../models/user_model.dart';
import '../services/hive_service.dart';
import '../routes/app_routes.dart';
import '../core/constants/app_strings.dart';


class AuthController extends GetxController {
  final TextEditingController usernameController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();


  final RxBool isPasswordVisible = false.obs;


  final RxBool isLoading = false.obs;


  final RxBool isGuest = false.obs;

  final Rx<UserModel?> currentUser = Rx<UserModel?>(null);

  @override
  void onInit() {
    super.onInit();
  }

  @override
  void onReady() {
    super.onReady();
  }

  @override
  void onClose() {
    usernameController.dispose();
    passwordController.dispose();
    super.onClose();
  }


  void togglePasswordVisibility() {
    isPasswordVisible.value = !isPasswordVisible.value;
  }


  Future<void> login() async {
    final username = usernameController.text.trim();
    final password = passwordController.text.trim();

    if (username.isEmpty || password.isEmpty) {
      Get.snackbar(
        'تنبيه',
        'fill_all_fields'.tr,
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.orange,
        colorText: Colors.white,
      );
      return;
    }

    isLoading.value = true;

    await Future.delayed(const Duration(milliseconds: 250));


    final user = HiveService.instance.validateLogin(username, password);

    isLoading.value = false;

    if (user != null) {

      currentUser.value = user;
      isGuest.value = false;

      Get.snackbar(
        'نجاح',
        'login_success'.tr,
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.green,
        colorText: Colors.white,
        duration: const Duration(seconds: 2),
      );

      Get.offNamed(AppRoutes.halls);
    } else {
      Get.snackbar(
        'خطأ',
        'login_failed'.tr,
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    }
  }

  void loginAsGuest() {
    isGuest.value = true;
    currentUser.value = null;

    Get.offNamed(AppRoutes.halls);
  }


  bool checkGuestAndRedirect() {
    if (isGuest.value) {
      Get.dialog(
        AlertDialog(
          title: const Text('تنبيه'),
          content: Text('guest_warning'.tr),
          actions: [
            TextButton(
              onPressed: () {
                Get.back();
                Get.offAllNamed(AppRoutes.login);
              },
              child: Text('ok'.tr),
            ),
          ],
        ),
      );
      return true;
    }
    return false;
  }


  String get displayName {
    if (isGuest.value) return 'Guest';
    return currentUser.value?.username ?? 'Mohammed';
  }
}
