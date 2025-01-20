class GeoCoordinatesModel {
  final double latitude;
  final double longitude;
  final AddressModel address;

  GeoCoordinatesModel({
    required this.latitude,
    required this.longitude,
    required this.address,
  });

  factory GeoCoordinatesModel.fromJson(Map<String, dynamic> json) =>
      GeoCoordinatesModel(
        latitude: json["latitude"]?.toDouble(),
        longitude: json["longitude"]?.toDouble(),
        address: AddressModel.fromJson(json["address"]),
      );

  Map<String, dynamic> toJson() => {
        "latitude": latitude,
        "longitude": longitude,
        "address": address.toJson(),
      };
}

class AddressModel {
  final LocaleAddressModel country;
  final LocaleAddressModel city;
  final LocaleAddressModel region;
  final LocaleAddressModel neighborhood;
  final LocaleAddressModel street;
  final LocaleAddressModel building;

  AddressModel({
    required this.country,
    required this.city,
    required this.region,
    required this.neighborhood,
    required this.street,
    required this.building,
  });

  factory AddressModel.fromJson(Map<String, dynamic> json) => AddressModel(
        country: LocaleAddressModel.fromJson(json["country"]),
        city: LocaleAddressModel.fromJson(json["city"]),
        region: LocaleAddressModel.fromJson(json["region"]),
        neighborhood: LocaleAddressModel.fromJson(json["neighborhood"]),
        street: LocaleAddressModel.fromJson(json["street"]),
        building: LocaleAddressModel.fromJson(json["building"]),
      );

  Map<String, dynamic> toJson() => {
        "country": country.toJson(),
        "city": city.toJson(),
        "region": region.toJson(),
        "neighborhood": neighborhood.toJson(),
        "street": street.toJson(),
        "building": building.toJson(),
      };
}

class LocaleAddressModel {
  final String en;
  final String ar;

  LocaleAddressModel({
    required this.en,
    required this.ar,
  });

  factory LocaleAddressModel.fromJson(Map<String, dynamic> json) =>
      LocaleAddressModel(
        en: json["en"],
        ar: json["ar"],
      );

  Map<String, dynamic> toJson() => {
        "en": en,
        "ar": ar,
      };
}
