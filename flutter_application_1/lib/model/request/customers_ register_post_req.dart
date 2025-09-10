// To parse this JSON data, do
//
//     final customersRegisterPostReq = customersRegisterPostReqFromJson(jsonString);

import 'dart:convert';

CustomersRegisterPostReq customersRegisterPostReqFromJson(String str) =>
    CustomersRegisterPostReq.fromJson(json.decode(str));

String customersRegisterPostReqToJson(CustomersRegisterPostReq data) =>
    json.encode(data.toJson());

class CustomersRegisterPostReq {
  String fullname;
  String phone;
  String email;
  String password;
  String image;

  CustomersRegisterPostReq({
    required this.fullname,
    required this.phone,
    required this.email,
    required this.password,
    required this.image,
  });

  factory CustomersRegisterPostReq.fromJson(Map<String, dynamic> json) =>
      CustomersRegisterPostReq(
        fullname: json["fullname"],
        phone: json["phone"],
        email: json["email"],
        password: json["password"],
        image: json["image"],
      );

  Map<String, dynamic> toJson() => {
    "fullname": fullname,
    "phone": phone,
    "email": email,
    "password": password,
    "image": image,
  };
}
