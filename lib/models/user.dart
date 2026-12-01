// models/user.dart
class User {
  final String username;
  final String email;
  final String password;
  final String department;
  final String title;
  final int age;

  User({
    required this.username,
    required this.email,
    required this.password,
    required this.department,
    required this.title,
    required this.age,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      username: json['username'],
      email: json['email'],
      password: json['password'],
      department: json['department'],
      title: json['title'],
      age: json['age']
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'username': username,
      'email': email,
      'password': password,
      'department': department,
      'title': title,
      'age': age,
    };
  }
}