// To parse this JSON data, do
//
//     final customersLoginResponse = customersLoginResponseFromJson(jsonString);

import 'dart:convert';

List<CustomersLoginResponse> customersLoginResponseFromJson(String str) =>
    List<CustomersLoginResponse>.from(
      json.decode(str).map((x) => CustomersLoginResponse.fromJson(x)),
    );

String customersLoginResponseToJson(List<CustomersLoginResponse> data) =>
    json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class CustomersLoginResponse {
  int idx;
  String name;
  String country;
  String coverimage;
  String detail;
  int price;
  int duration;
  String destinationZone;

  @override
  String toString() {
    return 'CustomersLoginResponse(idx: $idx, name: $name, country: $country, destinationZone: $destinationZone, price: $price, duration: $duration)';
  }

  CustomersLoginResponse({
    required this.idx,
    required this.name,
    required this.country,
    required this.coverimage,
    required this.detail,
    required this.price,
    required this.duration,
    required this.destinationZone,
  });

  CustomersLoginResponse copyWith({
    int? idx,
    String? name,
    String? country,
    String? coverimage,
    String? detail,
    int? price,
    int? duration,
    String? destinationZone,
  }) => CustomersLoginResponse(
    idx: idx ?? this.idx,
    name: name ?? this.name,
    country: country ?? this.country,
    coverimage: coverimage ?? this.coverimage,
    detail: detail ?? this.detail,
    price: price ?? this.price,
    duration: duration ?? this.duration,
    destinationZone: destinationZone ?? this.destinationZone,
  );

  factory CustomersLoginResponse.fromJson(Map<String, dynamic> json) =>
      CustomersLoginResponse(
        idx: json["idx"],
        name: json["name"],
        country: json["country"],
        coverimage: json["coverimage"],
        detail: json["detail"],
        price: json["price"],
        duration: json["duration"],
        destinationZone: json["destination_zone"],
      );

  Map<String, dynamic> toJson() => {
    "idx": idx,
    "name": name,
    "country": country,
    "coverimage": coverimage,
    "detail": detail,
    "price": price,
    "duration": duration,
    "destination_zone": destinationZone,
  };
}
