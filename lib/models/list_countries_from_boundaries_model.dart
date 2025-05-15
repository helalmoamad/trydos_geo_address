class ListCountriesFromBoundariesModel {
  final String? status;
  final List<ListCountriesFromBoundariesCountryModel>? countries;

  ListCountriesFromBoundariesModel({
    this.status,
    this.countries,
  });

  factory ListCountriesFromBoundariesModel.fromJson(
          Map<String, dynamic> json) =>
      ListCountriesFromBoundariesModel(
        status: json["status"],
        countries: json["countries"] == null
            ? []
            : List<ListCountriesFromBoundariesCountryModel>.from(
                json["countries"]!.map((x) =>
                    ListCountriesFromBoundariesCountryModel.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "countries": countries == null
            ? []
            : List<dynamic>.from(countries!.map((x) => x.toJson())),
      };
}

class ListCountriesFromBoundariesCountryModel {
  final String? countryIso;
  final String? countryNameEn;
  final String? countryNameAr;

  ListCountriesFromBoundariesCountryModel({
    this.countryIso,
    this.countryNameEn,
    this.countryNameAr,
  });

  factory ListCountriesFromBoundariesCountryModel.fromJson(
          Map<String, dynamic> json) =>
      ListCountriesFromBoundariesCountryModel(
        countryIso: json["country_iso"],
        countryNameEn: json["country_name_en"],
        countryNameAr: json["country_name_ar"],
      );

  Map<String, dynamic> toJson() => {
        "country_iso": countryIso,
        "country_name_en": countryNameEn,
        "country_name_ar": countryNameAr,
      };
}
