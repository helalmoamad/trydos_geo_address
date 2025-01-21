class StoreGeoModel {
  final String country;
  final String city;
  final String region;
  final String neighborhood;
  final String street;
  final String building;
  final String countryAr;
  final String cityAr;
  final String regionAr;
  final String neighborhoodAr;
  final String streetAr;
  final String buildingAr;
  final List<CoordinateModel> coordinates;

  StoreGeoModel({
    required this.country,
    required this.city,
    required this.region,
    required this.neighborhood,
    required this.street,
    required this.building,
    required this.countryAr,
    required this.cityAr,
    required this.regionAr,
    required this.neighborhoodAr,
    required this.streetAr,
    required this.buildingAr,
    required this.coordinates,
  });

  factory StoreGeoModel.fromJson(Map<String, dynamic> json) => StoreGeoModel(
        country: json["country"],
        city: json["city"],
        region: json["region"],
        neighborhood: json["neighborhood"],
        street: json["street"],
        building: json["building"],
        countryAr: json["country_ar"],
        cityAr: json["city_ar"],
        regionAr: json["region_ar"],
        neighborhoodAr: json["neighborhood_ar"],
        streetAr: json["street_ar"],
        buildingAr: json["building_ar"],
        coordinates: List<CoordinateModel>.from(
            json["coordinates"].map((x) => CoordinateModel.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "country": country,
        "city": city,
        "region": region,
        "neighborhood": neighborhood,
        "street": street,
        "building": building,
        "country_ar": countryAr,
        "city_ar": cityAr,
        "region_ar": regionAr,
        "neighborhood_ar": neighborhoodAr,
        "street_ar": streetAr,
        "building_ar": buildingAr,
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
