class User {
  String? token;
  int? id;
  String? name;
  String? email;
  String? mobile;

  User({this.token, this.id, this.email, this.name, this.mobile});

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json["id"],
      name: json["name"],
      email: json["email"],
      mobile: json["mobile"],
      token: json["token"],
    );
  }
}
