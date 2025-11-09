class ProfileModel {
  final String id;
  final String name;
  final String? profession;
  final int age;
  final String? imageUrl;
  final String? about;
  final String? gender;
  final bool? hasKids;
  final String? lookingFor;
  final String? location;
  final List<String>? hobbies;
  final List<String>? photos;

  ProfileModel({
    required this.id,
    required this.name,
    this.profession,
    required this.age,
    this.imageUrl,
    this.about,
    this.gender,
    this.hasKids,
    this.lookingFor,
    this.location,
    this.hobbies,
    this.photos,
  });
}


