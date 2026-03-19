class UserModel {
  final String uid;
  final String email;
  final String role;

  UserModel({required this.uid, required this.email, required this.role});

  Map<String, dynamic> toJson() => {
    'uid': uid,
    'email': email,
    'role': role,
  };
}