class UserModel {
  final String id;
  final String username;
  final String profileImageUrl;
  final bool hasStory;

  const UserModel({
    required this.id,
    required this.username,
    required this.profileImageUrl,
    this.hasStory = false,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'] as String,
      username: json['username'] as String,
      profileImageUrl: json['profileImageUrl'] as String,
      hasStory: json['hasStory'] as bool? ?? false,
    );
  }
}
