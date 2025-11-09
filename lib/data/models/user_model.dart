class UserModel {
  final String? id;
  final String? name;
  final String? email;
  final String? phone;
  final String? password;
  final String? gender;
  final String? lookingFor;
  final String? about;
  final DateTime? dateOfBirth;
  final String? location;
  final List<String>? photos;
  final List<String>? interests;
  final bool? hasKids;
  final String? profession;
  final int? age;

  UserModel({
    this.id,
    this.name,
    this.email,
    this.phone,
    this.password,
    this.gender,
    this.lookingFor,
    this.about,
    this.dateOfBirth,
    this.location,
    this.photos,
    this.interests,
    this.hasKids,
    this.profession,
    this.age,
  });

  UserModel copyWith({
    String? id,
    String? name,
    String? email,
    String? phone,
    String? password,
    String? gender,
    String? lookingFor,
    String? about,
    DateTime? dateOfBirth,
    String? location,
    List<String>? photos,
    List<String>? interests,
    bool? hasKids,
    String? profession,
    int? age,
  }) {
    return UserModel(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      password: password ?? this.password,
      gender: gender ?? this.gender,
      lookingFor: lookingFor ?? this.lookingFor,
      about: about ?? this.about,
      dateOfBirth: dateOfBirth ?? this.dateOfBirth,
      location: location ?? this.location,
      photos: photos ?? this.photos,
      interests: interests ?? this.interests,
      hasKids: hasKids ?? this.hasKids,
      profession: profession ?? this.profession,
      age: age ?? this.age,
    );
  }
}


