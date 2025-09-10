// To parse this JSON data, do
//
//     final customersProfilePutReq = customersProfilePutReqFromJson(jsonString);

import 'dart:convert';

CustomersProfilePutReq customersProfilePutReqFromJson(String str) =>
    CustomersProfilePutReq.fromJson(json.decode(str));

String customersProfilePutReqToJson(CustomersProfilePutReq data) =>
    json.encode(data.toJson());

class CustomersProfilePutReq {
  String fullname;
  String phone;
  String email;
  String image;

  CustomersProfilePutReq({
    required this.fullname,
    required this.phone,
    required this.email,
    required this.image,
  });

  factory CustomersProfilePutReq.fromJson(Map<String, dynamic> json) =>
      CustomersProfilePutReq(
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
