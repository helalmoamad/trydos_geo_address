// To parse this JSON data, do
//
//     final updateAddressModel = updateAddressModelFromJson(jsonString);

import 'dart:convert';

UpdateAddressModel updateAddressModelFromJson(String str) =>
    UpdateAddressModel.fromJson(json.decode(str));

String updateAddressModelToJson(UpdateAddressModel data) =>
    json.encode(data.toJson());

class UpdateAddressModel {
  final String? status;
  final String? message;

  UpdateAddressModel({
    this.status,
    this.message,
  });

  UpdateAddressModel copyWith({
    String? status,
    String? message,
  }) =>
      UpdateAddressModel(
        status: status ?? this.status,
        message: message ?? this.message,
      );

  factory UpdateAddressModel.fromJson(Map<String, dynamic> json) =>
      UpdateAddressModel(
        status: json["status"],
        message: json["message"],
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "message": message,
      };
}
// To parse this JSON data, do
//
//     final updateAddressBody = updateAddressBodyFromJson(jsonString);

List<UpdateAddressBody> updateAddressBodyFromJson(String str) =>
    List<UpdateAddressBody>.from(
        json.decode(str).map((x) => UpdateAddressBody.fromJson(x)));

String updateAddressBodyToJson(List<UpdateAddressBody> data) =>
    json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class UpdateAddressBody {
  final UpdateCoordinates? oldCoordinates;
  final UpdateCoordinates? newCoordinates;
  final String? country;
  final String? province;
  final String? city;
  final String? building;
  final String? street;
  final String? countryIso;
  final String? countryAr;
  final String? townAr;
  final String? town;
  final String? provinceAr;
  final String? cityAr;
  final String? buildingAr;
  final String? streetAr;

  UpdateAddressBody({
    this.oldCoordinates,
    this.newCoordinates,
    this.country,
    this.province,
    this.townAr,
    this.town,
    this.city,
    this.building,
    this.street,
    this.countryIso,
    this.countryAr,
    this.provinceAr,
    this.cityAr,
    this.buildingAr,
    this.streetAr,
  });

  UpdateAddressBody copyWith({
    UpdateCoordinates? oldCoordinates,
    UpdateCoordinates? newCoordinates,
    String? country,
    String? province,
    String? city,
    String? building,
    String? street,
    String? countryIso,
    String? townAr,
    String? town,
    String? countryAr,
    String? provinceAr,
    String? cityAr,
    String? buildingAr,
    String? streetAr,
  }) =>
      UpdateAddressBody(
        oldCoordinates: oldCoordinates ?? this.oldCoordinates,
        newCoordinates: newCoordinates ?? this.newCoordinates,
        country: country ?? this.country,
        province: province ?? this.province,
        city: city ?? this.city,
        building: building ?? this.building,
        street: street ?? this.street,
        townAr: townAr ?? this.townAr,
        town: town ?? this.town,
        countryIso: countryIso ?? this.countryIso,
        countryAr: countryAr ?? this.countryAr,
        provinceAr: provinceAr ?? this.provinceAr,
        cityAr: cityAr ?? this.cityAr,
        buildingAr: buildingAr ?? this.buildingAr,
        streetAr: streetAr ?? this.streetAr,
      );

  factory UpdateAddressBody.fromJson(Map<String, dynamic> json) =>
      UpdateAddressBody(
        oldCoordinates: json["old_coordinates"] == null
            ? null
            : UpdateCoordinates.fromJson(json["old_coordinates"]),
        newCoordinates: json["new_coordinates"] == null
            ? null
            : UpdateCoordinates.fromJson(json["new_coordinates"]),
        country: json["country"],
        province: json["province"],
        city: json["city"],
        building: json["building"],
        townAr: json["town_ar"],
        town: json["town"],
        street: json["street"],
        countryIso: json["country_iso"],
        countryAr: json["country_ar"],
        provinceAr: json["province_ar"],
        cityAr: json["city_ar"],
        buildingAr: json["building_ar"],
        streetAr: json["street_ar"],
      );

  Map<String, dynamic> toJson() => {
        "old_coordinates": oldCoordinates?.toJson(),
        "new_coordinates": newCoordinates?.toJson(),
        "country": country,
        "province": province,
        "city": city,
        "building": building,
        "street": street,
        "country_iso": countryIso,
        "country_ar": countryAr,
        "province_ar": provinceAr,
        "city_ar": cityAr,
        "building_ar": buildingAr,
        "town_ar": townAr,
        "town": town,
        "street_ar": streetAr,
      };
}

class UpdateCoordinates {
  final double? latitude;
  final double? longitude;

  UpdateCoordinates({
    this.latitude,
    this.longitude,
  });

  UpdateCoordinates copyWith({
    double? latitude,
    double? longitude,
  }) =>
      UpdateCoordinates(
        latitude: latitude ?? this.latitude,
        longitude: longitude ?? this.longitude,
      );

  factory UpdateCoordinates.fromJson(Map<String, dynamic> json) =>
      UpdateCoordinates(
        latitude: json["latitude"]?.toDouble(),
        longitude: json["longitude"]?.toDouble(),
      );

  Map<String, dynamic> toJson() => {
        "latitude": latitude,
        "longitude": longitude,
      };
}
