import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../core/theme/app_colors.dart';
import '../../core/routes/app_routes.dart';
import '../../utils/responsive.dart';
import '../widgets/kt_logo.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  bool _obscurePassword = true;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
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
          child: SingleChildScrollView(
            padding: EdgeInsets.symmetric(
              horizontal: Responsive.spacing(context, 24.0),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SizedBox(height: Responsive.spacing(context, 20)),
                // Back arrow
                Row(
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
                  ],
                ),
                SizedBox(height: Responsive.spacing(context, 20)),
                // KT Logo
                Center(
                  child: KTLogo(
                    size: Responsive.getResponsiveValue(
                      context,
                      mobile: 80,
                      tablet: 100,
                      desktop: 120,
                    ),
                  ),
                ),
                SizedBox(height: Responsive.spacing(context, 24)),
                // Welcome text
                Text(
                  'Welcome to After Life',
                  style: TextStyle(
                    fontSize: Responsive.fontSize(context, 24),
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                SizedBox(height: Responsive.spacing(context, 8)),
                // Tagline
                Text(
                  'DATE WITH CLASS',
                  style: TextStyle(
                    fontSize: Responsive.fontSize(context, 18),
                    fontWeight: FontWeight.w500,
                    color: Colors.white,
                    fontFamily: 'serif',
                    letterSpacing: Responsive.spacing(context, 1),
                  ),
                ),
                SizedBox(height: Responsive.spacing(context, 40)),
                // Email/Phone field
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Email/Phone',
                      style: TextStyle(
                        fontSize: Responsive.fontSize(context, 16),
                        color: Colors.white,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    SizedBox(height: Responsive.spacing(context, 8)),
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.black.withOpacity(0.4),
                        borderRadius: BorderRadius.circular(
                          Responsive.spacing(context, 12),
                        ),
                        border: Border.all(
                          color: Colors.white.withOpacity(0.2),
                          width: 1,
                        ),
                      ),
                      child: TextField(
                        controller: _emailController,
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: Responsive.fontSize(context, 16),
                        ),
                        decoration: InputDecoration(
                          border: InputBorder.none,
                          contentPadding: EdgeInsets.symmetric(
                            horizontal: Responsive.spacing(context, 16),
                            vertical: Responsive.spacing(context, 16),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: Responsive.spacing(context, 20)),
                // Password field
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Password',
                      style: TextStyle(
                        fontSize: Responsive.fontSize(context, 16),
                        color: Colors.white,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    SizedBox(height: Responsive.spacing(context, 8)),
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.black.withOpacity(0.4),
                        borderRadius: BorderRadius.circular(
                          Responsive.spacing(context, 12),
                        ),
                        border: Border.all(
                          color: Colors.white.withOpacity(0.2),
                          width: 1,
                        ),
                      ),
                      child: TextField(
                        controller: _passwordController,
                        obscureText: _obscurePassword,
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: Responsive.fontSize(context, 16),
                        ),
                        decoration: InputDecoration(
                          border: InputBorder.none,
                          contentPadding: EdgeInsets.symmetric(
                            horizontal: Responsive.spacing(context, 16),
                            vertical: Responsive.spacing(context, 16),
                          ),
                          suffixIcon: IconButton(
                            icon: Icon(
                              _obscurePassword
                                  ? Icons.visibility_off
                                  : Icons.visibility,
                              color: Colors.white.withOpacity(0.7),
                              size: Responsive.fontSize(context, 20),
                            ),
                            onPressed: () {
                              setState(() {
                                _obscurePassword = !_obscurePassword;
                              });
                            },
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: Responsive.spacing(context, 32)),
                // Login button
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
                      // Handle login
                      Get.toNamed(AppRoutes.home);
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
                      'Login',
                      style: TextStyle(
                        fontSize: Responsive.fontSize(context, 18),
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
                SizedBox(height: Responsive.spacing(context, 32)),
                // OR separator
                Row(
                  children: [
                    Expanded(
                      child: Container(
                        height: 1,
                        color: Colors.white.withOpacity(0.3),
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: Responsive.spacing(context, 16),
                      ),
                      child: Text(
                        'OR',
                        style: TextStyle(
                          fontSize: Responsive.fontSize(context, 14),
                          color: Colors.white,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                    Expanded(
                      child: Container(
                        height: 1,
                        color: Colors.white.withOpacity(0.3),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: Responsive.spacing(context, 24)),
                // Continue with text
                Text(
                  'Continue with',
                  style: TextStyle(
                    fontSize: Responsive.fontSize(context, 16),
                    color: Colors.white,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                SizedBox(height: Responsive.spacing(context, 20)),
                // Social login buttons
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // Facebook
                    _SocialLoginButton(
                      icon: Text(
                        'f',
                        style: TextStyle(
                          color: AppColors.primaryRed,
                          fontSize: Responsive.fontSize(context, 24),
                          fontWeight: FontWeight.bold,
                          fontFamily: 'serif',
                        ),
                      ),
                      onTap: () {
                        // Handle Facebook login
                      },
                    ),
                    SizedBox(width: Responsive.spacing(context, 20)),
                    // Google
                    _SocialLoginButton(
                      icon: Text(
                        'G',
                        style: TextStyle(
                          color: AppColors.primaryRed,
                          fontSize: Responsive.fontSize(context, 24),
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      onTap: () {
                        // Handle Google login
                      },
                    ),
                    SizedBox(width: Responsive.spacing(context, 20)),
                    // Apple
                    _SocialLoginButton(
                      icon: Icon(
                        Icons.apple,
                        color: AppColors.primaryRed,
                        size: Responsive.fontSize(context, 28),
                      ),
                      onTap: () {
                        // Handle Apple login
                      },
                    ),
                  ],
                ),
                SizedBox(height: Responsive.spacing(context, 40)),
                // Sign up link
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'Don\'t have an account? ',
                      style: TextStyle(
                        fontSize: Responsive.fontSize(context, 14),
                        color: Colors.white,
                      ),
                    ),
                    GestureDetector(
                      onTap: () {
                        Get.toNamed(AppRoutes.signup);
                      },
                      child: Text(
                        'Sign up',
                        style: TextStyle(
                          fontSize: Responsive.fontSize(context, 14),
                          color: const Color(0xFFFF6B9D), // Reddish-pink
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: Responsive.spacing(context, 20)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// Social login button widget
class _SocialLoginButton extends StatelessWidget {
  final Widget icon;
  final VoidCallback onTap;

  const _SocialLoginButton({
    required this.icon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: Responsive.getResponsiveValue(
          context,
          mobile: 56,
          tablet: 64,
          desktop: 72,
        ),
        height: Responsive.getResponsiveValue(
          context,
          mobile: 56,
          tablet: 64,
          desktop: 72,
        ),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(
            Responsive.getResponsiveValue(
              context,
              mobile: 28,
              tablet: 32,
              desktop: 36,
            ),
          ),
        ),
        child: Center(child: icon),
      ),
    );
  }
}
