class UserModel {
  final int id;
  final String email;
  final String username;
  final String name;

  UserModel({
    required this.id,
    required this.email,
    required this.username,
    required this.name,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'],
      email: json['email'] ?? '',
      username: json['username'] ?? '',
      name: json['name'] is Map
          ? ((json['name']['firstname'] ?? '') +
                ' ' +
                (json['name']['lastname'] ?? ''))
          : '',
    );
  }
}
