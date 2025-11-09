import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../core/theme/app_colors.dart';
import '../controllers/home_controller.dart';
import '../widgets/bottom_nav_bar.dart';
import 'home_screen.dart';
import 'messages_screen.dart';
import 'settings_screen.dart';

class MainNavigationScreen extends StatelessWidget {
  const MainNavigationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Initialize controller if not already initialized
    if (!Get.isRegistered<HomeController>()) {
      Get.put(HomeController());
    }
    
    final controller = Get.find<HomeController>();
    
    return Scaffold(
      backgroundColor: AppColors.darkBackground,
      body: Obx(
        () => IndexedStack(
          index: controller.currentIndex.value,
          children: const [
            HomeScreen(),
            MessagesScreen(),
            SettingsScreen(),
          ],
        ),
      ),
      bottomNavigationBar: const BottomNavBar(),
    );
  }
}
