import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../utils/responsive.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.darkBackground,
      appBar: AppBar(
        backgroundColor: AppColors.darkBackground,
        elevation: 0,
        title: Text(
          'Settings',
          style: TextStyle(
            fontSize: Responsive.fontSize(context, 24),
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
      ),
      body: Center(
        child: Text(
          'Settings',
          style: TextStyle(
            fontSize: Responsive.fontSize(context, 18),
            color: Colors.white.withOpacity(0.6),
          ),
        ),
      ),
    );
  }
}
