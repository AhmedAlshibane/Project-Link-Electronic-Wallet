class Purchase {
  String? refranceid;

  Purchase({this.refranceid});

  factory Purchase.fromJson(Map<String, dynamic> json) {
    return Purchase(refranceid: json["reference"]);
  }
}
