import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../core/theme/app_colors.dart';
import '../../utils/responsive.dart';
import '../../data/models/profile_model.dart';
import '../widgets/kt_logo.dart';

class ProfileDetailScreen extends StatelessWidget {
  const ProfileDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Get profile from arguments
    final ProfileModel? profile = Get.arguments as ProfileModel?;

    if (profile == null) {
      return Scaffold(
        backgroundColor: AppColors.darkBackground,
        body: const Center(
          child: Text(
            'Profile not found',
            style: TextStyle(color: Colors.white),
          ),
        ),
      );
    }

    return Scaffold(
      backgroundColor: AppColors.darkBackground,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Top Navigation Bar
              _buildTopNavigationBar(context),

              // Profile Card with Image
              _buildProfileCard(context, profile),

              // About Section
              _buildAboutSection(context, profile),
              _buildHobbyChip(context, profile),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTopNavigationBar(BuildContext context) {
    return Container(
      padding: Responsive.padding(context, horizontal: 20, vertical: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Back arrow
          GestureDetector(
            onTap: () => Get.back(),
            child: Container(
              padding: Responsive.padding(context, all: 8),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.arrow_back,
                color: Colors.white,
                size: Responsive.fontSize(context, 24),
              ),
            ),
          ),

          // KT Logo
          KTLogo(
            size: Responsive.getResponsiveValue(
              context,
              mobile: 40,
              tablet: 50,
              desktop: 60,
            ),
          ),

          // Right icon (reddish-brown circular icon)
          Container(
            width: Responsive.getResponsiveValue(
              context,
              mobile: 40,
              tablet: 44,
              desktop: 48,
            ),
            height: Responsive.getResponsiveValue(
              context,
              mobile: 40,
              tablet: 44,
              desktop: 48,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProfileCard(BuildContext context, ProfileModel profile) {
    return Container(
      margin: Responsive.padding(context, horizontal: 20, vertical: 20),
      height: Responsive.getResponsiveValue(
        context,
        mobile: Responsive.heightPercent(context, 0.6),
        tablet: Responsive.heightPercent(context, 0.65),
        desktop: Responsive.heightPercent(context, 0.7),
      ),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(Responsive.spacing(context, 20)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.3),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(Responsive.spacing(context, 20)),
        child: Stack(
          fit: StackFit.expand,
          children: [
            // Profile image
            if (profile.imageUrl != null)
              Image.network(
                profile.imageUrl!,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    color: Colors.grey[800],
                    child: Center(
                      child: Icon(
                        Icons.person,
                        size: Responsive.fontSize(context, 100),
                        color: Colors.white54,
                      ),
                    ),
                  );
                },
              )
            else
              Container(
                color: Colors.grey[800],
                child: Center(
                  child: Icon(
                    Icons.person,
                    size: Responsive.fontSize(context, 100),
                    color: Colors.white54,
                  ),
                ),
              ),

            // Gradient overlay at bottom
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: Container(
                height: Responsive.heightPercent(context, 0.3),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.transparent,
                      Colors.black.withOpacity(0.7),
                      Colors.black.withOpacity(0.9),
                    ],
                    stops: const [0.0, 0.5, 1.0],
                  ),
                ),
              ),
            ),

            // Profile info text overlay
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: Padding(
                padding: EdgeInsets.all(Responsive.spacing(context, 24)),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Name
                    Text(
                      profile.name.toUpperCase(),
                      style: TextStyle(
                        fontSize: Responsive.fontSize(context, 32),
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                        letterSpacing: Responsive.spacing(context, 1.5),
                      ),
                    ),
                    SizedBox(height: Responsive.spacing(context, 8)),
                    // Profession and Age
                    if (profile.profession != null && profile.age > 0)
                      Text(
                        '${profile.profession}, ${profile.age}',
                        style: TextStyle(
                          fontSize: Responsive.fontSize(context, 18),
                          color: Colors.white.withOpacity(0.9),
                          fontWeight: FontWeight.w500,
                        ),
                      )
                    else if (profile.profession != null)
                      Text(
                        profile.profession!,
                        style: TextStyle(
                          fontSize: Responsive.fontSize(context, 18),
                          color: Colors.white.withOpacity(0.9),
                          fontWeight: FontWeight.w500,
                        ),
                      )
                    else if (profile.age > 0)
                      Text(
                        '${profile.age}',
                        style: TextStyle(
                          fontSize: Responsive.fontSize(context, 18),
                          color: Colors.white.withOpacity(0.9),
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAboutSection(BuildContext context, ProfileModel profile) {
    return Padding(
      padding: Responsive.padding(context, horizontal: 20, bottom: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // About heading
          Text(
            'About',
            style: TextStyle(
              fontSize: Responsive.fontSize(context, 24),
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          SizedBox(height: Responsive.spacing(context, 16)),
          // About text
          Text(
            profile.about ??
                'It is a long established fact that a reader will be distracted by the readable content of a page when looking at its layout. The point of using Lorem Ipsum is that it has a more-or-less normal distribution of letters, as opposed to using \'Content here, content here\', making it look like readable English.',
            style: TextStyle(
              fontSize: Responsive.fontSize(context, 16),
              color: AppColors.textSecondary,
              height: 1.6,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHobbyChip(BuildContext context, ProfileModel hobby) {
    return Padding(
      padding: Responsive.padding(context, horizontal: 20, bottom: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Gender',
            style: TextStyle(
              fontSize: Responsive.fontSize(context, 16),
              color: AppColors.textSecondary,
              height: 1.6,
            ),
          ),
          SizedBox(height: 5),
          Container(
            padding: Responsive.padding(context, horizontal: 12, vertical: 8),
            margin: EdgeInsets.only(right: Responsive.spacing(context, 8)),
            decoration: BoxDecoration(
              color: AppColors.primaryRed,
              borderRadius: BorderRadius.circular(
                Responsive.spacing(context, 10),
              ),
            ),
            child: Text(
              hobby.gender ?? "",
              style: TextStyle(
                fontSize: Responsive.fontSize(context, 14),
                color: Colors.white,
              ),
            ),
          ),
          SizedBox(height: 10),
          Text(
            'Looking For',
            style: TextStyle(
              fontSize: Responsive.fontSize(context, 16),
              color: AppColors.textSecondary,
              height: 1.6,
            ),
          ),
          SizedBox(height: 5),
          Container(
            padding: Responsive.padding(context, horizontal: 12, vertical: 8),
            margin: EdgeInsets.only(right: Responsive.spacing(context, 8)),
            decoration: BoxDecoration(
              color: AppColors.primaryRed,
              borderRadius: BorderRadius.circular(
                Responsive.spacing(context, 10),
              ),
            ),
            child: Text(
              hobby.lookingFor ?? "",
              style: TextStyle(
                fontSize: Responsive.fontSize(context, 14),
                color: Colors.white,
              ),
            ),
          ),
          SizedBox(height: 10),
          Text(
            'Your Location',
            style: TextStyle(
              fontSize: Responsive.fontSize(context, 16),
              color: AppColors.textSecondary,
              height: 1.6,
            ),
          ),
          SizedBox(height: 5),
          Container(
            padding: Responsive.padding(context, horizontal: 12, vertical: 8),
            margin: EdgeInsets.only(right: Responsive.spacing(context, 8)),
            decoration: BoxDecoration(
              color: AppColors.primaryRed,
              borderRadius: BorderRadius.circular(
                Responsive.spacing(context, 10),
              ),
            ),
            child: Text(
              hobby.location ?? "",
              style: TextStyle(
                fontSize: Responsive.fontSize(context, 14),
                color: Colors.white,
              ),
            ),
          ),
          SizedBox(height: 10),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Hobbies',
                style: TextStyle(
                  fontSize: Responsive.fontSize(context, 16),
                  color: AppColors.textSecondary,
                  height: 1.6,
                ),
              ),
              const SizedBox(height: 5),

              Wrap(
                spacing: Responsive.spacing(context, 8), // horizontal spacing
                runSpacing: Responsive.spacing(context, 8), // vertical spacing
                children: (hobby.hobbies ?? []).map((h) {
                  return Container(
                    padding: Responsive.padding(
                      context,
                      horizontal: 12,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.primaryRed,
                      borderRadius: BorderRadius.circular(
                        Responsive.spacing(context, 10),
                      ),
                    ),
                    child: Text(
                      h,
                      style: TextStyle(
                        fontSize: Responsive.fontSize(context, 14),
                        color: Colors.white,
                      ),
                    ),
                  );
                }).toList(),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
