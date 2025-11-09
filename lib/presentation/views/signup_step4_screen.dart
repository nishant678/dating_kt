import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../core/theme/app_colors.dart';
import '../../core/routes/app_routes.dart';
import '../widgets/kt_logo.dart';

class SignupStep4Screen extends StatefulWidget {
  const SignupStep4Screen({super.key});

  @override
  State<SignupStep4Screen> createState() => _SignupStep4ScreenState();
}

class _SignupStep4ScreenState extends State<SignupStep4Screen> {
  final List<TextEditingController> _dayControllers = List.generate(
    2,
    (_) => TextEditingController(),
  );
  final List<TextEditingController> _monthControllers = List.generate(
    2,
    (_) => TextEditingController(),
  );
  final List<TextEditingController> _yearControllers = List.generate(
    4,
    (_) => TextEditingController(),
  );

  @override
  void dispose() {
    for (var controller in _dayControllers) {
      controller.dispose();
    }
    for (var controller in _monthControllers) {
      controller.dispose();
    }
    for (var controller in _yearControllers) {
      controller.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              const Color(0xFF4A148C), // Deep purple at top
              const Color(0xFF6A1B9A), // Purple
              const Color(0xFF7B1FA2), // Lighter purple
              const Color(0xFFE91E63), // Pink-red at horizon
              const Color(0xFFFF6B6B), // Warm red-pink
            ],
            stops: const [0.0, 0.3, 0.5, 0.7, 1.0],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const SizedBox(height: 20),
                // Back arrow
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    GestureDetector(
                      onTap: () => Get.back(),
                      child: Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.2),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.arrow_back,
                          color: Colors.white,
                          size: 24,
                        ),
                      ),
                    ),
                    KTLogo(size: 40),
                    SizedBox(),
                  ],
                ),
                // const SizedBox(height: 20),
                // // KT Logo
                // Center(child: KTLogo(size: 80)),
                const SizedBox(height: 40),
                // Question text
                const Text(
                  'What is your Date of birth',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 40),
                // Day fields
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    _buildDateField(
                      controller: _dayControllers[0],
                      label: 'd',
                      width: 50,
                    ),
                    SizedBox(width: 8),
                    _buildDateField(
                      controller: _dayControllers[0],
                      label: 'd',
                      width: 50,
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                // Month fields
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    _buildDateField(
                      controller: _dayControllers[0],
                      label: 'm',
                      width: 50,
                    ),
                    SizedBox(width: 8),
                    _buildDateField(
                      controller: _dayControllers[0],
                      label: 'm',
                      width: 50,
                    ),
                    SizedBox(width: 8),
                    _buildDateField(
                      controller: _dayControllers[0],
                      label: 'y',
                      width: 50,
                    ),
                    SizedBox(width: 8),
                    _buildDateField(
                      controller: _dayControllers[0],
                      label: 'y',
                      width: 50,
                    ),
                    SizedBox(width: 8),
                    _buildDateField(
                      controller: _dayControllers[0],
                      label: 'y',
                      width: 50,
                    ),
                    SizedBox(width: 8),
                    _buildDateField(
                      controller: _dayControllers[0],
                      label: 'y',
                      width: 50,
                    ),
                  ],
                ),
                const Spacer(),
                SizedBox(
                  width: double.infinity,
                  height: 56,
                  child: ElevatedButton(
                    onPressed: () {
                      Get.toNamed(AppRoutes.profileStep3);
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primaryRed,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: const Text(
                      'Continue',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 40),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildBackground({required Widget child}) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            const Color(0xFF4A148C),
            const Color(0xFF6A1B9A),
            const Color(0xFF7B1FA2),
            const Color(0xFFE91E63),
            const Color(0xFFFF6B6B),
          ],
          stops: const [0.0, 0.3, 0.5, 0.7, 1.0],
        ),
      ),
      child: Stack(children: [child]),
    );
  }

  Widget _buildDateField({
    required TextEditingController controller,
    required String label,
    required double width,
  }) {
    return Container(
      width: width,
      height: 60,
      decoration: BoxDecoration(
        color: Colors.black.withOpacity(0.4),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.white.withOpacity(0.3), width: 1),
      ),
      child: TextField(
        controller: controller,
        textAlign: TextAlign.center,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 18,
          fontWeight: FontWeight.bold,
        ),
        keyboardType: TextInputType.number,
        maxLength: 1,
        decoration: InputDecoration(
          hintText: label,
          hintStyle: const TextStyle(color: Colors.white54, fontSize: 16),
          border: InputBorder.none,
          counterText: '',
          contentPadding: EdgeInsets.zero,
        ),
      ),
    );
  }
}
