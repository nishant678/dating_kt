import 'package:flutter/material.dart';
import 'core/theme/app_colors.dart';
import 'core/routes/app_routes.dart';
import 'presentation/views/splash_screen.dart';
import 'presentation/views/welcome_screen.dart';
import 'presentation/views/login_screen.dart';
import 'presentation/views/signup_step1_screen.dart';
import 'presentation/views/signup_step2_screen.dart';
import 'presentation/views/signup_step3_screen.dart';
import 'presentation/views/signup_step4_screen.dart';
import 'presentation/views/signup_step5_screen.dart';
import 'presentation/views/main_navigation_screen.dart';
import 'presentation/views/profile_detail_screen.dart';
import 'presentation/controllers/home_controller.dart';
import 'package:get/get.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'After Life',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: AppColors.primaryRed,
        scaffoldBackgroundColor: AppColors.darkBackground,
        colorScheme: ColorScheme.dark(
          primary: AppColors.primaryRed,
          background: AppColors.darkBackground,
        ),
        useMaterial3: true,
      ),
      initialRoute: AppRoutes.splash,
      getPages: [
        GetPage(name: AppRoutes.splash, page: () => const SplashScreen()),
        GetPage(name: AppRoutes.onboarding, page: () => const WelcomeScreen()),
        GetPage(name: AppRoutes.login, page: () => const LoginScreen()),
        GetPage(name: AppRoutes.signup, page: () => const SignupStep1Screen()),
        GetPage(
          name: AppRoutes.profileStep1,
          page: () => const SignupStep1Screen(),
        ),
        GetPage(
          name: AppRoutes.profileStep2,
          page: () => const SignupStep2Screen(),
        ),
        GetPage(
          name: AppRoutes.profileStep3,
          page: () => const SignupStep3Screen(),
        ),
        GetPage(
          name: AppRoutes.profileStep4,
          page: () => const SignupStep4Screen(),
        ),
        GetPage(
          name: AppRoutes.profileHobbies,
          page: () => const SignupStep5Screen(),
        ),
        GetPage(
          name: AppRoutes.home,
          page: () => const MainNavigationScreen(),
          binding: BindingsBuilder(() {
            Get.put(HomeController());
          }),
        ),
        GetPage(
          name: AppRoutes.mainNavigation,
          page: () => const MainNavigationScreen(),
          binding: BindingsBuilder(() {
            Get.put(HomeController());
          }),
        ),
        GetPage(
          name: AppRoutes.profileDetail,
          page: () => ProfileDetailScreen(),
        ),
      ],
    );
  }
}
