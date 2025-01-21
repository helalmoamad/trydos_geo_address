class AddressModel {
  final String status;
  final AddressDataModel? data;

  AddressModel({
    required this.status,
    required this.data,
  });

  factory AddressModel.fromJson(Map<String, dynamic> json) => AddressModel(
        status: json["status"],
        data: json["data"] == null
            ? null
            : AddressDataModel.fromJson(json["data"]),
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "data": data?.toJson(),
      };
}

class AddressDataModel {
  final String country;
  final String city;
  final String region;
  final String neighborhood;
  final String building;
  final String street;
  final CoordinatesModel coordinates;
  final String coordinateKey;

  AddressDataModel({
    required this.country,
    required this.city,
    required this.region,
    required this.neighborhood,
    required this.building,
    required this.street,
    required this.coordinates,
    required this.coordinateKey,
  });

  factory AddressDataModel.fromJson(Map<String, dynamic> json) =>
      AddressDataModel(
        country: json["country"],
        city: json["city"],
        region: json["region"],
        neighborhood: json["neighborhood"],
        building: json["building"],
        street: json["street"],
        coordinates: CoordinatesModel.fromJson(json["coordinates"]),
        coordinateKey: json["coordinate_key"],
      );

  Map<String, dynamic> toJson() => {
        "country": country,
        "city": city,
        "region": region,
        "neighborhood": neighborhood,
        "building": building,
        "street": street,
        "coordinates": coordinates.toJson(),
        "coordinate_key": coordinateKey,
      };
}

class CoordinatesModel {
  final double lat;
  final double lon;

  CoordinatesModel({
    required this.lat,
    required this.lon,
  });

  factory CoordinatesModel.fromJson(Map<String, dynamic> json) =>
      CoordinatesModel(
        lat: json["lat"]?.toDouble(),
        lon: json["lon"]?.toDouble(),
      );

  Map<String, dynamic> toJson() => {
        "lat": lat,
        "lon": lon,
      };
}
