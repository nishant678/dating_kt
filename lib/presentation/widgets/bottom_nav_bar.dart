import 'package:dating_assignment/presentation/controllers/home_controller.dart';
import 'package:dating_assignment/presentation/views/chat_screen.dart';
import 'package:dating_assignment/presentation/views/home_screen.dart';
import 'package:dating_assignment/presentation/views/setting_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../core/theme/app_colors.dart';

class BottomNavBar extends StatefulWidget {
  const BottomNavBar({super.key});

  @override
  State<BottomNavBar> createState() => _BottomNavBarState();
}

class _BottomNavBarState extends State<BottomNavBar> {
  final HomeController controller = Get.put(HomeController());

  final List<Widget> _screens = const [
    HomeScreen(),
    ChatScreen(),
    SettingScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Scaffold(
        backgroundColor: Colors.black,
        body: _screens[controller.currentIndex.value],

        bottomNavigationBar: SafeArea(
          child: Container(
            height: 70,
            decoration: const BoxDecoration(color: Color(0xFF1A1A1A)),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Expanded(
                  child: _buildNavItem(
                    icon: Icons.home,
                    isSelected: controller.currentIndex.value == 0,
                    onTap: () => controller.changeTab(0),
                  ),
                ),
                _buildSeparator(),

                Expanded(
                  child: _buildNavItem(
                    icon: Icons.chat_bubble,
                    isSelected: controller.currentIndex.value == 1,
                    onTap: () => controller.changeTab(1),
                  ),
                ),
                _buildSeparator(),

                Expanded(
                  child: _buildNavItem(
                    icon: Icons.settings,
                    isSelected: controller.currentIndex.value == 2,
                    onTap: () => controller.changeTab(2),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSeparator() =>
      Container(width: 1, height: 40, color: const Color(0xFFD4AF37));

  Widget _buildNavItem({
    required IconData icon,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    final Color selectedColor = const Color(0xFFD4AF37);
    final Color unselectedColor = AppColors.primaryRed;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12),
        child: Stack(
          alignment: Alignment.center,
          children: [
            if (isSelected)
              Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(
                    colors: [
                      selectedColor.withOpacity(0.2),
                      Colors.transparent,
                    ],
                  ),
                ),
              ),
            Icon(
              icon,
              color: isSelected ? selectedColor : unselectedColor,
              size: 32,
            ),
          ],
        ),
      ),
    );
  }
}
