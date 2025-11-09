import 'package:get/get.dart';
import '../../data/models/profile_model.dart';
import '../../core/routes/app_routes.dart';

class HomeController extends GetxController {
  var currentIndex = 0.obs; // Default to 0 (Home screen)
  final profiles = <ProfileModel>[].obs;
  final currentProfileIndex = 0.obs;
  final remainingSwipes = 10.obs;
  final showOutOfSwipesDialog = false.obs;

  @override
  void onInit() {
    super.onInit();
    // Ensure home screen is selected by default
    currentIndex.value = 0;
    loadProfiles();
  }

  void loadProfiles() {
    // Mock data
    profiles.value = [
      ProfileModel(
        id: '1',
        name: 'SAM PARCO',
        profession: 'Professional Actor',
        age: 28,
        imageUrl:
            'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=400&h=600&fit=crop',
        about: 'Passionate about acting and exploring new opportunities.',
        gender: 'Male',
        hasKids: false,
        lookingFor: 'Something serious',
        location: 'UK, London',
        hobbies: ['Reading', 'Acting', 'Travel'],
        photos: [],
      ),
      ProfileModel(
        id: '2',
        name: 'JANE',
        profession: 'Designer',
        age: 26,
        imageUrl:
            'https://images.unsplash.com/photo-1494790108377-be9c29b29330?w=400&h=600&fit=crop',
        about: 'Love design and creativity.',
        gender: 'Female',
        hasKids: false,
        lookingFor: 'Something serious',
        location: 'UK, Manchester',
        hobbies: ['Art', 'Fashion', 'Photography'],
        photos: [],
      ),
    ];
  }

  void swipeLeft() {
    if (remainingSwipes.value > 0) {
      remainingSwipes.value--;
      nextProfile();
    } else {
      showOutOfSwipesDialog.value = true;
    }
  }

  void swipeRight() {
    if (remainingSwipes.value > 0) {
      remainingSwipes.value--;
      nextProfile();
    } else {
      showOutOfSwipesDialog.value = true;
    }
  }

  void nextProfile() {
    if (currentProfileIndex.value < profiles.length - 1) {
      currentProfileIndex.value++;
    } else {
      // No more profiles available - will trigger dialog in UI
      // Don't reset, let the UI handle showing the dialog
    }
  }

  bool get hasMoreProfiles {
    return currentProfileIndex.value < profiles.length - 1;
  }

  void changeTab(int index) {
    currentIndex.value = index;
    // Navigation is handled by IndexedStack in MainNavigationScreen
  }

  void viewProfileDetail(ProfileModel profile) {
    Get.toNamed(AppRoutes.profileDetail, arguments: profile);
  }

  void closeOutOfSwipesDialog() {
    showOutOfSwipesDialog.value = false;
  }

  void subscribe() {
    // Handle subscription
    remainingSwipes.value = 999; // Unlimited
    showOutOfSwipesDialog.value = false;
  }
}
