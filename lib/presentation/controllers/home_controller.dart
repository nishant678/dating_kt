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
    // Mock data - 10 profiles
    profiles.value = [
      ProfileModel(
        id: '1',
        name: 'SAM PARCO',
        profession: 'Professional Actor',
        age: 28,
        imageUrl:
            'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=400&h=600&fit=crop',
        about: 'Passionate about acting and exploring new opportunities. Love traveling and meeting new people.',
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
        about: 'Love design and creativity. Always looking for inspiration in everyday life.',
        gender: 'Female',
        hasKids: false,
        lookingFor: 'Something serious',
        location: 'UK, Manchester',
        hobbies: ['Art', 'Fashion', 'Photography'],
        photos: [],
      ),
      ProfileModel(
        id: '3',
        name: 'MICHAEL',
        profession: 'Software Engineer',
        age: 30,
        imageUrl:
            'https://images.unsplash.com/photo-1500648767791-00dcc994a43e?w=400&h=600&fit=crop',
        about: 'Tech enthusiast who loves coding and building innovative solutions. Enjoy outdoor activities on weekends.',
        gender: 'Male',
        hasKids: false,
        lookingFor: 'Something serious',
        location: 'UK, Birmingham',
        hobbies: ['Coding', 'Hiking', 'Gaming'],
        photos: [],
      ),
      ProfileModel(
        id: '4',
        name: 'EMMA',
        profession: 'Marketing Manager',
        age: 27,
        imageUrl:
            'https://images.unsplash.com/photo-1438761681033-6461ffad8d80?w=400&h=600&fit=crop',
        about: 'Creative marketing professional with a passion for storytelling and brand building. Love coffee and good conversations.',
        gender: 'Female',
        hasKids: false,
        lookingFor: 'Something serious',
        location: 'UK, Edinburgh',
        hobbies: ['Reading', 'Yoga', 'Cooking'],
        photos: [],
      ),
      ProfileModel(
        id: '5',
        name: 'DAVID',
        profession: 'Photographer',
        age: 32,
        imageUrl:
            'https://images.unsplash.com/photo-1506794778202-cad84cf45f1d?w=400&h=600&fit=crop',
        about: 'Professional photographer capturing life\'s beautiful moments. Always exploring new places and cultures.',
        gender: 'Male',
        hasKids: false,
        lookingFor: 'Something casual',
        location: 'UK, Liverpool',
        hobbies: ['Photography', 'Travel', 'Music'],
        photos: [],
      ),
      ProfileModel(
        id: '6',
        name: 'SOPHIA',
        profession: 'Teacher',
        age: 29,
        imageUrl:
            'https://images.unsplash.com/photo-1544005313-94ddf0286df2?w=400&h=600&fit=crop',
        about: 'Dedicated educator passionate about teaching and learning. Love reading books and spending time in nature.',
        gender: 'Female',
        hasKids: false,
        lookingFor: 'Something serious',
        location: 'UK, Bristol',
        hobbies: ['Reading', 'Gardening', 'Painting'],
        photos: [],
      ),
      ProfileModel(
        id: '7',
        name: 'JAMES',
        profession: 'Chef',
        age: 31,
        imageUrl:
            'https://images.unsplash.com/photo-1506794778202-cad84cf45f1d?w=400&h=600&fit=crop',
        about: 'Culinary artist who loves creating delicious meals. Passionate about food, wine, and good company.',
        gender: 'Male',
        hasKids: false,
        lookingFor: 'Something serious',
        location: 'UK, Leeds',
        hobbies: ['Cooking', 'Fine dining', 'Wine tasting'],
        photos: [],
      ),
      ProfileModel(
        id: '8',
        name: 'OLIVIA',
        profession: 'Fitness Trainer',
        age: 25,
        imageUrl:
            'https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=400&h=600&fit=crop',
        about: 'Fitness enthusiast helping people achieve their health goals. Love staying active and trying new workouts.',
        gender: 'Female',
        hasKids: false,
        lookingFor: 'Something casual',
        location: 'UK, Glasgow',
        hobbies: ['Fitness', 'Running', 'Dancing'],
        photos: [],
      ),
      ProfileModel(
        id: '9',
        name: 'ROBERT',
        profession: 'Architect',
        age: 33,
        imageUrl:
            'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=400&h=600&fit=crop',
        about: 'Creative architect designing beautiful spaces. Passionate about sustainable design and urban planning.',
        gender: 'Male',
        hasKids: false,
        lookingFor: 'Something serious',
        location: 'UK, Cambridge',
        hobbies: ['Architecture', 'Drawing', 'Travel'],
        photos: [],
      ),
      ProfileModel(
        id: '10',
        name: 'ISABELLA',
        profession: 'Doctor',
        age: 28,
        imageUrl:
            'https://images.unsplash.com/photo-1531746020798-e6953c6e8e04?w=400&h=600&fit=crop',
        about: 'Dedicated medical professional committed to helping others. Enjoy reading medical journals and volunteering.',
        gender: 'Female',
        hasKids: false,
        lookingFor: 'Something serious',
        location: 'UK, Oxford',
        hobbies: ['Reading', 'Volunteering', 'Yoga'],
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
