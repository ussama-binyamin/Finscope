class AuthUser {
  final int id;
  final String fullName;
  final String email;

  AuthUser({
    required this.id,
    required this.fullName,
    required this.email,
  });

  factory AuthUser.fromJson(Map<String, dynamic> json) {
    return AuthUser(
      id: int.tryParse(json['id'].toString()) ?? 0,
      fullName: json['full_name'] ?? '',
      email: json['email'] ?? '',
    );
  }
}
