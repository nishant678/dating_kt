import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/routes/app_routes.dart';
import '../../utils/responsive.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    // Navigate to welcome screen after 2.5 seconds
    Future.delayed(const Duration(seconds: 2, milliseconds: 500), () {
      Get.offNamed(AppRoutes.onboarding);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primaryRed,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: Responsive.spacing(context, 24.0),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Spacer(flex: 2),
              // Main Title
              Text(
                'AFTER LIFE',
                style: AppTextStyles.splashTitle.copyWith(
                  fontSize: Responsive.fontSize(context, 56),
                  fontWeight: FontWeight.bold,
                  letterSpacing: Responsive.spacing(context, 3),
                ),
              ),
              SizedBox(height: Responsive.spacing(context, 24)),
              // Tagline
              Text(
                'Find meaningful connections nearby, Share activities, and build lasting friendships.',
                style: AppTextStyles.splashSubtitle.copyWith(
                  fontSize: Responsive.fontSize(context, 16),
                  height: 1.6,
                ),
              ),
              Spacer(flex: 3),
              // Copyright
              Padding(
                padding: EdgeInsets.only(
                  bottom: Responsive.spacing(context, 32.0),
                ),
                child: Text(
                  'K-Brain Solutions © 2023. All rights reserved',
                  style: AppTextStyles.copyright.copyWith(
                    fontSize: Responsive.fontSize(context, 12),
                    color: Colors.white,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
