import 'package:get/get.dart';
import '../../data/models/user_model.dart';
import '../../core/routes/app_routes.dart';

class ProfileCreationController extends GetxController {
  final user = UserModel().obs;
  final currentStep = 1.obs;
  
  // Step 1
  final nameController = ''.obs;
  final gender = ''.obs;
  final lookingFor = ''.obs;
  final aboutController = ''.obs;
  
  // Step 2
  final selectedMonth = ''.obs;
  final selectedDay = 0.obs;
  final selectedYear = 0.obs;
  
  // Step 3
  final locationController = ''.obs;
  final photos = <String>[].obs;
  
  // Step 4
  final selectedInterests = <String>[].obs;

  void updateStep1({
    String? name,
    String? gender,
    String? lookingFor,
    String? about,
  }) {
    if (name != null) nameController.value = name;
    if (gender != null) this.gender.value = gender;
    if (lookingFor != null) this.lookingFor.value = lookingFor;
    if (about != null) aboutController.value = about;
  }

  void updateStep2({
    String? month,
    int? day,
    int? year,
  }) {
    if (month != null) selectedMonth.value = month;
    if (day != null) selectedDay.value = day;
    if (year != null) selectedYear.value = year;
  }

  void updateStep3({
    String? location,
    List<String>? photos,
  }) {
    if (location != null) locationController.value = location;
    if (photos != null) this.photos.value = photos;
  }

  void toggleInterest(String interest) {
    if (selectedInterests.contains(interest)) {
      selectedInterests.remove(interest);
    } else {
      selectedInterests.add(interest);
    }
  }

  void nextStep() {
    if (currentStep.value < 4) {
      currentStep.value++;
    } else {
      completeProfile();
    }
  }

  void previousStep() {
    if (currentStep.value > 1) {
      currentStep.value--;
    } else {
      Get.back();
    }
  }

  void completeProfile() {
    // Create user model
    final newUser = UserModel(
      name: nameController.value,
      gender: gender.value,
      lookingFor: lookingFor.value,
      about: aboutController.value,
      location: locationController.value,
      photos: photos.toList(),
      interests: selectedInterests.toList(),
    );
    
    user.value = newUser;
    Get.offAllNamed(AppRoutes.home);
  }
}


