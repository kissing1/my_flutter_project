// To parse this JSON data, do
//
//     final customersProfilePutRes = customersProfilePutResFromJson(jsonString);

import 'dart:convert';

CustomersProfilePutRes customersProfilePutResFromJson(String str) =>
    CustomersProfilePutRes.fromJson(json.decode(str));

String customersProfilePutResToJson(CustomersProfilePutRes data) =>
    json.encode(data.toJson());

class CustomersProfilePutRes {
  String fullname;
  String phone;
  String email;
  String image;

  CustomersProfilePutRes({
    required this.fullname,
    required this.phone,
    required this.email,
    required this.image,
  });

  factory CustomersProfilePutRes.fromJson(Map<String, dynamic> json) =>
      CustomersProfilePutRes(
        fullname: json["fullname"],
        phone: json["phone"],
        email: json["email"],
        image: json["image"],
      );

  Map<String, dynamic> toJson() => {
    "fullname": fullname,
    "phone": phone,
    "email": email,
    "image": image,
  };
}
