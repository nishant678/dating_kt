import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../core/theme/app_colors.dart';
import '../../core/routes/app_routes.dart';
import '../../utils/responsive.dart';
import '../widgets/kt_logo.dart';

class SignupStep1Screen extends StatefulWidget {
  const SignupStep1Screen({super.key});

  @override
  State<SignupStep1Screen> createState() => _SignupStep1ScreenState();
}

class _SignupStep1ScreenState extends State<SignupStep1Screen> {
  final TextEditingController _firstNameController = TextEditingController();
  final TextEditingController _lastNameController = TextEditingController();
  final TextEditingController _aboutMeController = TextEditingController();
  String? _selectedGender;
  String? _selectedLookingFor;

  @override
  void dispose() {
    _firstNameController.dispose();
    _lastNameController.dispose();
    _aboutMeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _buildBackground(
        child: SafeArea(
          child: SingleChildScrollView(
            padding: EdgeInsets.symmetric(
              horizontal: Responsive.spacing(context, 24.0),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: Responsive.spacing(context, 20)),
                // Back arrow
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
                    SizedBox(width: Responsive.spacing(context, 40)),
                  ],
                ),
                SizedBox(height: Responsive.spacing(context, 40)),
                // Name section
                Text(
                  'What is your name?',
                  style: TextStyle(
                    fontSize: Responsive.fontSize(context, 18),
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
                SizedBox(height: Responsive.spacing(context, 13)),
                Row(
                  children: [
                    Expanded(
                      child: _buildInputField(
                        controller: _firstNameController,
                        hint: 'First name',
                      ),
                    ),
                    SizedBox(width: Responsive.spacing(context, 12)),
                    Expanded(
                      child: _buildInputField(
                        controller: _lastNameController,
                        hint: 'Last name',
                      ),
                    ),
                  ],
                ),
                SizedBox(height: Responsive.spacing(context, 32)),
                // Gender section
                Text(
                  'What is your Gender',
                  style: TextStyle(
                    fontSize: Responsive.fontSize(context, 18),
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
                SizedBox(height: Responsive.spacing(context, 16)),
                Row(
                  children: [
                    Expanded(
                      child: _buildSelectionButton(
                        text: 'Male',
                        isSelected: _selectedGender == 'Male',
                        onTap: () {
                          setState(() => _selectedGender = 'Male');
                        },
                      ),
                    ),
                    SizedBox(width: Responsive.spacing(context, 12)),
                    Expanded(
                      child: _buildSelectionButton(
                        text: 'Female',
                        isSelected: _selectedGender == 'Female',
                        onTap: () {
                          setState(() => _selectedGender = 'Female');
                        },
                      ),
                    ),
                    SizedBox(width: Responsive.spacing(context, 12)),
                    Expanded(
                      child: _buildSelectionButton(
                        text: 'Other',
                        isSelected: _selectedGender == 'Other',
                        onTap: () {
                          setState(() => _selectedGender = 'Other');
                        },
                      ),
                    ),
                  ],
                ),
                SizedBox(height: Responsive.spacing(context, 32)),
                // Looking for section
                Text(
                  'What are you looking for',
                  style: TextStyle(
                    fontSize: Responsive.fontSize(context, 18),
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
                SizedBox(height: Responsive.spacing(context, 16)),
                Row(
                  children: [
                    Expanded(
                      child: _buildSelectionButton(
                        text: 'Something casual',
                        isSelected: _selectedLookingFor == 'Something casual',
                        onTap: () {
                          setState(
                            () => _selectedLookingFor = 'Something casual',
                          );
                        },
                      ),
                    ),
                    SizedBox(width: Responsive.spacing(context, 12)),
                    Expanded(
                      child: _buildSelectionButton(
                        text: 'Something serious',
                        isSelected: _selectedLookingFor == 'Something serious',
                        onTap: () {
                          setState(
                            () => _selectedLookingFor = 'Something serious',
                          );
                        },
                      ),
                    ),
                  ],
                ),
                SizedBox(height: Responsive.spacing(context, 12)),
                Row(
                  children: [
                    Expanded(
                      child: _buildSelectionButton(
                        text: 'Friendship',
                        isSelected: _selectedLookingFor == 'Friendship',
                        onTap: () {
                          setState(() => _selectedLookingFor = 'Friendship');
                        },
                      ),
                    ),
                    SizedBox(width: Responsive.spacing(context, 12)),
                    Expanded(
                      child: _buildSelectionButton(
                        text: 'Don\'t know yet',
                        isSelected: _selectedLookingFor == 'Don\'t know yet',
                        onTap: () {
                          setState(
                            () => _selectedLookingFor = 'Don\'t know yet',
                          );
                        },
                      ),
                    ),
                  ],
                ),
                SizedBox(height: Responsive.spacing(context, 32)),
                // About me section
                Text(
                  'About me',
                  style: TextStyle(
                    fontSize: Responsive.fontSize(context, 18),
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
                SizedBox(height: Responsive.spacing(context, 16)),
                Container(
                  height: Responsive.getResponsiveValue(
                    context,
                    mobile: 120,
                    tablet: 140,
                    desktop: 160,
                  ),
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
                    controller: _aboutMeController,
                    maxLines: null,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: Responsive.fontSize(context, 16),
                    ),
                    decoration: InputDecoration(
                      hintText: 'Tell us something about yourself',
                      hintStyle: TextStyle(
                        color: Colors.white54,
                        fontSize: Responsive.fontSize(context, 14),
                      ),
                      border: InputBorder.none,
                      contentPadding: EdgeInsets.all(
                        Responsive.spacing(context, 16),
                      ),
                    ),
                  ),
                ),
                SizedBox(height: Responsive.spacing(context, 40)),
                // Continue button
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
                      Get.toNamed(AppRoutes.profileStep4);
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
                SizedBox(height: Responsive.spacing(context, 90)),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildBackground({required Widget child}) {
    return Builder(
      builder: (context) => Container(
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
        child: SafeArea(child: Stack(children: [child])),
      ),
    );
  }

  Widget _buildInputField({
    required TextEditingController controller,
    required String hint,
  }) {
    return Builder(
      builder: (context) => Container(
        decoration: BoxDecoration(
          color: Colors.black.withOpacity(0.4),
          borderRadius: BorderRadius.circular(Responsive.spacing(context, 12)),
          border: Border.all(
            color: Colors.white.withOpacity(0.2),
            width: 1,
          ),
        ),
        child: TextField(
          controller: controller,
          style: TextStyle(
            color: Colors.white,
            fontSize: Responsive.fontSize(context, 16),
          ),
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: TextStyle(
              color: Colors.white54,
              fontSize: Responsive.fontSize(context, 14),
            ),
            border: InputBorder.none,
            contentPadding: EdgeInsets.symmetric(
              horizontal: Responsive.spacing(context, 16),
              vertical: Responsive.spacing(context, 16),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSelectionButton({
    required String text,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return Builder(
      builder: (context) => GestureDetector(
        onTap: onTap,
        child: Container(
          padding: EdgeInsets.symmetric(
            vertical: Responsive.spacing(context, 16),
          ),
          decoration: BoxDecoration(
            color: isSelected
                ? AppColors.primaryRed
                : Colors.black.withOpacity(0.4),
            borderRadius: BorderRadius.circular(Responsive.spacing(context, 12)),
            border: Border.all(
              color: Colors.white.withOpacity(0.2),
              width: 1,
            ),
          ),
          child: Center(
            child: Text(
              text,
              style: TextStyle(
                fontSize: Responsive.fontSize(context, 14),
                color: Colors.white,
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
