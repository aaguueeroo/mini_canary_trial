class UserProfileViewModel {
  final String id;
  final String name;
  final int age;
  final String country;
  final String countryFlagCode;
  final String learningLanguage;
  final String learningLanguageFlagCode;
  final String profilePictureUrl;
  final String description;

  UserProfileViewModel({
    required this.id,
    required this.name,
    required this.age,
    required this.country,
    required this.countryFlagCode,
    required this.learningLanguage,
    required this.learningLanguageFlagCode,
    required this.profilePictureUrl,
    required this.description,
  });

  factory UserProfileViewModel.fromJson(Map<String, dynamic> json) {
    return UserProfileViewModel(
      id: json['id'] as String,
      name: json['name'] as String,
      age: json['age'] as int,
      country: json['country'] as String,
      countryFlagCode: json['countryFlagCode'] as String,
      learningLanguage: json['learningLanguage'] as String,
      learningLanguageFlagCode: json['learningLanguageFlagCode'] as String,
      profilePictureUrl: json['profilePictureUrl'] as String,
      description: json['description'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'age': age,
      'country': country,
      'countryFlagCode': countryFlagCode,
      'learningLanguage': learningLanguage,
      'learningLanguageFlagCode': learningLanguageFlagCode,
      'profilePictureUrl': profilePictureUrl,
      'description': description,
    };
  }
}

