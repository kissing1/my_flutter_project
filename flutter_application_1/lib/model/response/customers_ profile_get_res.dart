// To parse this JSON data, do
//
//     final customersProfileGetRes = customersProfileGetResFromJson(jsonString);

import 'dart:convert';

CustomersProfileGetRes customersProfileGetResFromJson(String str) =>
    CustomersProfileGetRes.fromJson(json.decode(str));

String customersProfileGetResToJson(CustomersProfileGetRes data) =>
    json.encode(data.toJson());

class CustomersProfileGetRes {
  int idx;
  String fullname;
  String phone;
  String email;
  String image;

  CustomersProfileGetRes({
    required this.idx,
    required this.fullname,
    required this.phone,
    required this.email,
    required this.image,
  });

  factory CustomersProfileGetRes.fromJson(Map<String, dynamic> json) =>
      CustomersProfileGetRes(
        idx: json["idx"],
        fullname: json["fullname"],
        phone: json["phone"],
        email: json["email"],
        image: json["image"],
      );

  Map<String, dynamic> toJson() => {
    "idx": idx,
    "fullname": fullname,
    "phone": phone,
    "email": email,
    "image": image,
  };
}
