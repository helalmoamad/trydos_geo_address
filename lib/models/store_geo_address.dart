class StoreGeoModel {
  final String country;
  final String countryIso;
  final String province;
  final String city;
  final String town;
  final String street;
  final String building;
  final String countryAr;
  final String provinceAr;
  final String cityAr;
  final String townAr;
  final String streetAr;
  final String buildingAr;
  final bool isDeliverable;
  final List<CoordinateModel> coordinates;

  StoreGeoModel({
    required this.country,
    required this.countryIso,
    required this.province,
    required this.city,
    required this.town,
    required this.street,
    required this.building,
    required this.countryAr,
    required this.provinceAr,
    required this.cityAr,
    required this.townAr,
    required this.streetAr,
    required this.buildingAr,
    required this.isDeliverable,
    required this.coordinates,
  });

  factory StoreGeoModel.fromJson(Map<String, dynamic> json) => StoreGeoModel(
        country: json["country"],
        countryIso: json["country_iso"],
        province: json["province"],
        city: json["city"],
        town: json["town"],
        street: json["street"],
        building: json["building"],
        countryAr: json["country_ar"],
        cityAr: json["city_ar"],
        provinceAr: json["province_ar"],
        townAr: json["town_ar"],
        streetAr: json["street_ar"],
        buildingAr: json["building_ar"],
        isDeliverable: json["is_deliverable"],
        coordinates: List<CoordinateModel>.from(
            json["coordinates"].map((x) => CoordinateModel.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "country": country,
        "country_iso": countryIso,
        "city": city == '' ? null : city,
        "province": province,
        "town": town == '' ? null : town,
        "street": street,
        "building": building,
        "country_ar": countryAr,
        "city_ar": cityAr == '' ? null : cityAr,
        "province_ar": provinceAr,
        "town_ar": townAr == '' ? null : townAr,
        "street_ar": streetAr,
        "building_ar": buildingAr,
        "is_deliverable": isDeliverable,
        "coordinates": List<dynamic>.from(coordinates.map((x) => x.toJson())),
      };
}

class CoordinateModel {
  final double latitude;
  final double longitude;

  CoordinateModel({
    required this.latitude,
    required this.longitude,
  });

  factory CoordinateModel.fromJson(Map<String, dynamic> json) =>
      CoordinateModel(
        latitude: json["latitude"]?.toDouble(),
        longitude: json["longitude"]?.toDouble(),
      );

  Map<String, dynamic> toJson() => {
        "latitude": latitude,
        "longitude": longitude,
      };
}

class StoreGeoResponseModel {
  final String status;
  final List<Response> responses;

  StoreGeoResponseModel({
    required this.status,
    required this.responses,
  });

  factory StoreGeoResponseModel.fromJson(Map<String, dynamic> json) =>
      StoreGeoResponseModel(
        status: json["status"],
        responses: List<Response>.from(
            json["responses"].map((x) => Response.fromJson(x))),
      );
}

class Response {
  final String status;

  Response({
    required this.status,
  });

  factory Response.fromJson(Map<String, dynamic> json) => Response(
        status: json["status"],
      );
}
