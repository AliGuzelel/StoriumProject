class UserProfile {
  final String name;
  final String gender;
  final int age;
  final String email;

  UserProfile({
    required this.name,
    required this.gender,
    required this.age,
    required this.email,
  });
}

class UserSession {
  static UserProfile? currentUser;
}
