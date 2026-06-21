class UserProfile {
  const UserProfile({
    required this.name,
    required this.email,
    required this.instagram,
    required this.photoUrl,
  });

  final String name;
  final String email;
  final String instagram;
  final String photoUrl;

  factory UserProfile.fromMap(Map<String, dynamic> data) => UserProfile(
    name: data['name'] as String? ?? '',
    email: data['email'] as String? ?? '',
    instagram: data['instagram'] as String? ?? '',
    photoUrl: data['photoUrl'] as String? ?? '',
  );
}
