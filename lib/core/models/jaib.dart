class Jaib {
  final String accessToken;
  final String userName;
  final String pinApi;
  final int expire;
  static const tableName = "jaibwallettemp";

  Jaib({
    required this.accessToken,
    required this.userName,
    required this.pinApi,
    required this.expire,
  });

  factory Jaib.fromjson(Map<String, dynamic> json) {
    return Jaib(
      accessToken: json["accessToken"],
      userName: json["username"],
      pinApi: json["pinapi"],
      expire: json["expire"],
    );
  }
}
