class CountryModel {
  final String status;
  final List<CountryDataModel> data;

  CountryModel({
    required this.status,
    required this.data,
  });

  factory CountryModel.fromJson(Map<String, dynamic> json) => CountryModel(
        status: json["status"],
        data: List<CountryDataModel>.from(
            json["data"].map((x) => CountryDataModel.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "data": List<dynamic>.from(data.map((x) => x.toJson())),
      };
}

class CountryDataModel {
  final String country;
  final String countryIso;

  CountryDataModel({
    required this.country,
    required this.countryIso,
  });

  factory CountryDataModel.fromJson(Map<String, dynamic> json) =>
      CountryDataModel(
        country: json["country"],
        countryIso: json["country_iso"],
      );

  Map<String, dynamic> toJson() => {
        "country": country,
        "country_iso": countryIso,
      };
}
