// To parse this JSON data, do
//
//     final getAddressByTextModel = getAddressByTextModelFromJson(jsonString);

import 'dart:convert';

GetAddressByTextModel getAddressByTextModelFromJson(String str) =>
    GetAddressByTextModel.fromJson(json.decode(str));

String getAddressByTextModelToJson(GetAddressByTextModel data) =>
    json.encode(data.toJson());

class GetAddressByTextModel {
  final String? status;
  final List<SearchAddressResult>? results;
  final List<String>? offset;

  GetAddressByTextModel({
    this.status,
    this.results,
    this.offset,
  });

  GetAddressByTextModel copyWith({
    String? status,
    List<SearchAddressResult>? results,
    List<String>? offset,
  }) =>
      GetAddressByTextModel(
        status: status ?? this.status,
        results: results ?? this.results,
        offset: offset ?? this.offset,
      );

  factory GetAddressByTextModel.fromJson(Map<String, dynamic> json) =>
      GetAddressByTextModel(
        status: json["status"],
        results: json["results"] == null
            ? []
            : List<SearchAddressResult>.from(
                json["results"]!.map((x) => SearchAddressResult.fromJson(x))),
        offset: json["offset"] == null
            ? []
            : List<String>.from(json["offset"]!.map((x) => x)),
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "results": results == null
            ? []
            : List<dynamic>.from(results!.map((x) => x.toJson())),
        "offset":
            offset == null ? [] : List<dynamic>.from(offset!.map((x) => x)),
      };
}

class SearchAddressResult {
  final String? countryAr;
  final String? country;
  final String? province;
  final String? provinceAr;
  final String? cityAr;
  final String? city;
  final String? townAr;
  final String? town;
  final String? streetAr;
  final String? street;
  final String? buildingAr;
  final String? building;
  final List<Coordinate>? coordinates;

  SearchAddressResult({
    this.countryAr,
    this.country,
    this.province,
    this.provinceAr,
    this.cityAr,
    this.city,
    this.townAr,
    this.town,
    this.streetAr,
    this.street,
    this.buildingAr,
    this.building,
    this.coordinates,
  });

  SearchAddressResult copyWith({
    String? countryAr,
    String? country,
    String? province,
    String? provinceAr,
    String? cityAr,
    String? city,
    String? townAr,
    String? town,
    String? streetAr,
    String? street,
    String? buildingAr,
    String? building,
    List<Coordinate>? coordinates,
  }) =>
      SearchAddressResult(
        countryAr: countryAr ?? this.countryAr,
        country: country ?? this.country,
        province: province ?? this.province,
        provinceAr: provinceAr ?? this.provinceAr,
        cityAr: cityAr ?? this.cityAr,
        city: city ?? this.city,
        townAr: townAr ?? this.townAr,
        town: town ?? this.town,
        streetAr: streetAr ?? this.streetAr,
        street: street ?? this.street,
        buildingAr: buildingAr ?? this.buildingAr,
        building: building ?? this.building,
        coordinates: coordinates ?? this.coordinates,
      );

  factory SearchAddressResult.fromJson(Map<String, dynamic> json) =>
      SearchAddressResult(
        countryAr: json["country_ar"],
        country: json["country"],
        province: json["province"],
        provinceAr: json["province_ar"],
        cityAr: json["city_ar"],
        city: json["city"],
        townAr: json["town_ar"],
        town: json["town"],
        streetAr: json["street_ar"],
        street: json["street"],
        buildingAr: json["building_ar"],
        building: json["building"],
        coordinates: json["coordinates"] == null
            ? []
            : List<Coordinate>.from(
                json["coordinates"]!.map((x) => Coordinate.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "country_ar": countryAr,
        "country": country,
        "province": province,
        "province_ar": provinceAr,
        "city_ar": cityAr,
        "city": city,
        "town_ar": townAr,
        "town": town,
        "street_ar": streetAr,
        "street": street,
        "building_ar": buildingAr,
        "building": building,
        "coordinates": coordinates == null
            ? []
            : List<dynamic>.from(coordinates!.map((x) => x.toJson())),
      };
}

class Coordinate {
  final double? lat;
  final double? lon;

  Coordinate({
    this.lat,
    this.lon,
  });

  Coordinate copyWith({
    double? lat,
    double? lon,
  }) =>
      Coordinate(
        lat: lat ?? this.lat,
        lon: lon ?? this.lon,
      );

  factory Coordinate.fromJson(Map<String, dynamic> json) => Coordinate(
        lat: json["lat"]?.toDouble(),
        lon: json["lon"]?.toDouble(),
      );

  Map<String, dynamic> toJson() => {
        "lat": lat,
        "lon": lon,
      };
}
