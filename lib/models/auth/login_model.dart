class LoginModel {
  User user;
  String token;

  LoginModel({
    required this.user,
    required this.token,
  });

  static LoginModel fromJson(Map<String, dynamic> json) {
    return LoginModel(
      user: User.fromJson(json['user']),
      token: json['token'],
    );
  }

}

class User {
  int id;
  String fullName;
  String email;
  String password;
  String userType;

  User({
    required this.id,
    required this.fullName,
    required this.email,
    required this.password,
    required this.userType,
  });

  static User fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'],
      fullName: json['fullName'],
      email: json['email'],
      password: json['password'],
      userType: json['userType'],
    );
  }

}
