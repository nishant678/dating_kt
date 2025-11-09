import 'package:dating_assignment/presentation/widgets/bottom_nav_bar.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../core/theme/app_colors.dart';
import '../../core/constants/app_constants.dart';
import '../../utils/responsive.dart';
import '../widgets/kt_logo.dart';

class SignupStep5Screen extends StatefulWidget {
  const SignupStep5Screen({super.key});

  @override
  State<SignupStep5Screen> createState() => _SignupStep5ScreenState();
}

class _SignupStep5ScreenState extends State<SignupStep5Screen> {
  final Set<String> _selectedInterests = {'Acting'};

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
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
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: Responsive.spacing(context, 20)),
                // Back arrow and KT Logo row
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    GestureDetector(
                      onTap: () => Get.back(),
                      child: Container(
                        padding: EdgeInsets.all(Responsive.spacing(context, 8)),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.2),
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          Icons.arrow_back,
                          color: Colors.white,
                          size: Responsive.fontSize(context, 24),
                        ),
                      ),
                    ),
                    KTLogo(
                      size: Responsive.getResponsiveValue(
                        context,
                        mobile: 40,
                        tablet: 50,
                        desktop: 60,
                      ),
                    ),
                    SizedBox(
                      width: Responsive.spacing(context, 40),
                    ), // Spacer for balance
                  ],
                ),
                SizedBox(height: Responsive.spacing(context, 40)),
                // Question text
                Text(
                  'What do you like?',
                  style: TextStyle(
                    fontSize: Responsive.fontSize(context, 24),
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                SizedBox(height: Responsive.spacing(context, 32)),
                // Interests grid
                Wrap(
                  spacing: Responsive.spacing(context, 12),
                  runSpacing: Responsive.spacing(context, 12),
                  children: AppConstants.availableInterests.map((interest) {
                    final isSelected = _selectedInterests.contains(interest);
                    return _buildInterestTag(context, interest, isSelected);
                  }).toList(),
                ),
                SizedBox(height: Responsive.spacing(context, 40)),
                // Continue button
                const Spacer(),
                SizedBox(
                  width: double.infinity,
                  height: Responsive.getResponsiveValue(
                    context,
                    mobile: 56,
                    tablet: 60,
                    desktop: 64,
                  ),
                  child: ElevatedButton(
                    onPressed: () {
                      // Navigate to home or main screen
                      Get.to(BottomNavBar());
                      // Get.offAllNamed(AppRoutes.home);
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primaryRed,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(
                          Responsive.spacing(context, 12),
                        ),
                      ),
                    ),
                    child: Text(
                      'Continue',
                      style: TextStyle(
                        fontSize: Responsive.fontSize(context, 18),
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
                SizedBox(height: Responsive.spacing(context, 40)),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildInterestTag(
    BuildContext context,
    String interest,
    bool isSelected,
  ) {
    return GestureDetector(
      onTap: () {
        setState(() {
          if (isSelected) {
            _selectedInterests.remove(interest);
          } else {
            _selectedInterests.add(interest);
          }
        });
      },
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: Responsive.spacing(context, 20),
          vertical: Responsive.spacing(context, 12),
        ),
        decoration: BoxDecoration(
          color: isSelected
              ? AppColors.primaryRed
              : Colors.black.withOpacity(0.4),
          borderRadius: BorderRadius.circular(Responsive.spacing(context, 12)),
          border: Border.all(color: Colors.white.withOpacity(0.2), width: 1),
        ),
        child: Text(
          interest,
          style: TextStyle(
            fontSize: Responsive.fontSize(context, 14),
            color: Colors.white,
            fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
          ),
        ),
      ),
    );
  }
}
