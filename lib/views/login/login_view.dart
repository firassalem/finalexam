import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/auth_controller.dart';
import '../../core/constants/app_colors.dart';
import '../../widgets/custom_button.dart';


class LoginView extends GetView<AuthController> {
  const LoginView({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 40),

              _buildAppLogo(),

              const SizedBox(height: 32),

              Text(
                'Test App',
                style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                      color: AppColors.primary,
                      fontWeight: FontWeight.w900,
                    ),
              ),

              Text(
                'hi_sign_in'.tr,
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 24),

              _UsernameField(controller: controller.usernameController),

              const SizedBox(height: 16),


              Obx(() => _PasswordField(
                    controller: controller.passwordController,
                    isVisible: controller.isPasswordVisible.value,
                    onToggle: controller.togglePasswordVisibility,
                  )),

              const SizedBox(height: 8),

              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: () {
                    Get.snackbar('تنبيه', 'هذه الميزة غير متاحة بعد',
                        snackPosition: SnackPosition.BOTTOM);
                  },
                  child: Text(
                    'forgot_password'.tr,
                    style: const TextStyle(color: AppColors.primary),
                  ),
                ),
              ),

              const SizedBox(height: 16),

              Row(
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('new_member'.tr,
                          style: const TextStyle(fontSize: 12)),
                      TextButton(
                        style: TextButton.styleFrom(
                            padding: EdgeInsets.zero,
                            minimumSize: Size.zero),
                        onPressed: () {
                          Get.snackbar('تنبيه', 'هذه الميزة غير متاحة بعد',
                              snackPosition: SnackPosition.BOTTOM);
                        },
                        child: Text(
                          'sign_up'.tr,
                          style: const TextStyle(
                            color: AppColors.primary,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(width: 16),

                  Expanded(
                    child: Obx(() => CustomButton(
                          text: 'login'.tr,
                          onPressed: controller.login,
                          isLoading: controller.isLoading.value,
                        )),
                  ),
                ],
              ),

              const SizedBox(height: 32),

              const Divider(),
              const SizedBox(height: 16),

              Center(
                child: OutlinedButton(
                  onPressed: controller.loginAsGuest,
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 32, vertical: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(25),
                    ),
                    side: const BorderSide(color: AppColors.primary),
                  ),
                  child: Text(
                    'get_start_now'.tr,
                    style: const TextStyle(color: AppColors.primary),
                  ),
                ),
              ),

              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }


  Widget _buildAppLogo() {
    return Row(
      children: [

        Container(
          width: 60,
          height: 60,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            color: Colors.grey[100],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.asset(
              'assets/icons/app_logo.png',
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => const Icon(
                Icons.apps,
                size: 40,
                color: AppColors.primary,
              ),
            ),
          ),
        ),

        const SizedBox(width: 12),

        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Test App',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              'app_description'.tr,
              style: const TextStyle(fontSize: 12, color: Colors.grey),
            ),
          ],
        ),
      ],
    );
  }
}

class _UsernameField extends StatelessWidget {
  final TextEditingController controller;

  const _UsernameField({required this.controller});

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      keyboardType: TextInputType.phone,
      decoration: InputDecoration(
        prefixIcon: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          margin: const EdgeInsets.symmetric(vertical: 8),
          decoration: const BoxDecoration(
            border: Border(right: BorderSide(color: Colors.grey)),
          ),
          child: DropdownButton<String>(
            value: '+970',
            underline: const SizedBox(),
            items: const [
              DropdownMenuItem(value: '+970', child: Text('+970')),
              DropdownMenuItem(value: '+966', child: Text('+966')),
              DropdownMenuItem(value: '+971', child: Text('+971')),
            ],
            onChanged: (_) {},
          ),
        ),
        hintText: 'username'.tr,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
      ),
    );
  }
}

class _PasswordField extends StatelessWidget {
  final TextEditingController controller;
  final bool isVisible;
  final VoidCallback onToggle;

  const _PasswordField({
    required this.controller,
    required this.isVisible,
    required this.onToggle,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      obscureText: !isVisible,
      decoration: InputDecoration(
        hintText: 'password'.tr,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
        suffixIcon: IconButton(
          icon: Icon(
            isVisible ? Icons.visibility : Icons.visibility_off,
            color: Colors.grey,
          ),
          onPressed: onToggle,
        ),
      ),
    );
  }
}
