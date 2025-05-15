class CountryBoundaryByIsoModel {
  final String? status;
  final CountryBoundaryByIsolCountryModel? country;

  CountryBoundaryByIsoModel({
    this.status,
    this.country,
  });

  factory CountryBoundaryByIsoModel.fromJson(Map<String, dynamic> json) =>
      CountryBoundaryByIsoModel(
        status: json["status"],
        country: json["country"] == null
            ? null
            : CountryBoundaryByIsolCountryModel.fromJson(json["country"]),
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "country": country?.toJson(),
      };
}

class CountryBoundaryByIsolCountryModel {
  final String? countryIso;
  final String? countryNameEn;
  final String? countryNameAr;
  final CountryBoundaryByIsoBoundaryModel? boundary;

  CountryBoundaryByIsolCountryModel({
    this.countryIso,
    this.countryNameEn,
    this.countryNameAr,
    this.boundary,
  });

  factory CountryBoundaryByIsolCountryModel.fromJson(
          Map<String, dynamic> json) =>
      CountryBoundaryByIsolCountryModel(
        countryIso: json["country_iso"],
        countryNameEn: json["country_name_en"],
        countryNameAr: json["country_name_ar"],
        boundary: json["boundary"] == null
            ? null
            : CountryBoundaryByIsoBoundaryModel.fromJson(json["boundary"]),
      );

  Map<String, dynamic> toJson() => {
        "country_iso": countryIso,
        "country_name_en": countryNameEn,
        "country_name_ar": countryNameAr,
        "boundary": boundary?.toJson(),
      };
}

class CountryBoundaryByIsoBoundaryModel {
  final String? type;
  final List<CountryBoundaryByIsoCoordinateModel>? coordinates;

  CountryBoundaryByIsoBoundaryModel({
    this.type,
    this.coordinates,
  });

  factory CountryBoundaryByIsoBoundaryModel.fromJson(
          Map<String, dynamic> json) =>
      CountryBoundaryByIsoBoundaryModel(
        type: json["type"],
        coordinates: json["coordinates"] == null
            ? []
            : List<CountryBoundaryByIsoCoordinateModel>.from(
                json["coordinates"]!.map(
                    (x) => CountryBoundaryByIsoCoordinateModel.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "type": type,
        "coordinates": coordinates == null
            ? []
            : List<dynamic>.from(coordinates!.map((x) => x.toJson())),
      };
}

class CountryBoundaryByIsoCoordinateModel {
  final double? lat;
  final double? lon;

  CountryBoundaryByIsoCoordinateModel({
    this.lat,
    this.lon,
  });

  factory CountryBoundaryByIsoCoordinateModel.fromJson(
          Map<String, dynamic> json) =>
      CountryBoundaryByIsoCoordinateModel(
        lat: json["lat"]?.toDouble(),
        lon: json["lon"]?.toDouble(),
      );

  Map<String, dynamic> toJson() => {
        "lat": lat,
        "lon": lon,
      };
}
