import 'package:get/get.dart';
import '../../core/routes/app_routes.dart';

class AuthController extends GetxController {
  final emailController = ''.obs;
  final passwordController = ''.obs;
  final isLoading = false.obs;

  void login() {
    isLoading.value = true;
    // Simulate login
    Future.delayed(const Duration(seconds: 1), () {
      isLoading.value = false;
      Get.offAllNamed(AppRoutes.home);
    });
  }

  void signup() {
    isLoading.value = true;
    // Simulate signup
    Future.delayed(const Duration(seconds: 1), () {
      isLoading.value = false;
      Get.toNamed(AppRoutes.profileStep1);
    });
  }

  void socialLogin(String provider) {
    // Handle social login
    Get.offAllNamed(AppRoutes.home);
  }
}

