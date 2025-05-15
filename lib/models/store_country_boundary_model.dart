class StoreCountryBoundaryResModel {
  final String? status;
  final ResponseModel? response;

  StoreCountryBoundaryResModel({
    this.status,
    this.response,
  });

  factory StoreCountryBoundaryResModel.fromJson(Map<String, dynamic> json) =>
      StoreCountryBoundaryResModel(
        status: json["status"],
        response: json["response"] == null
            ? null
            : ResponseModel.fromJson(json["response"]),
      );
}

class ResponseModel {
  ResponseModel();

  factory ResponseModel.fromJson(Map<String, dynamic> json) => ResponseModel();
}

class StoreCountryBoundaryModel {
  final String? countryIso;
  final String? countryNameEn;
  final String? countryNameAr;
  final BoundaryModel? boundary;

  StoreCountryBoundaryModel({
    this.countryIso,
    this.countryNameEn,
    this.countryNameAr,
    this.boundary,
  });

  factory StoreCountryBoundaryModel.fromJson(Map<String, dynamic> json) =>
      StoreCountryBoundaryModel(
        countryIso: json["country_iso"],
        countryNameEn: json["country_name_en"],
        countryNameAr: json["country_name_ar"],
        boundary: json["boundary"] == null
            ? null
            : BoundaryModel.fromJson(json["boundary"]),
      );

  Map<String, dynamic> toJson() => {
        "country_iso": countryIso,
        "country_name_en": countryNameEn,
        "country_name_ar": countryNameAr,
        "boundary": boundary?.toJson(),
      };
}

class BoundaryCoordinateModel {
  final double latitude;
  final double longitude;

  BoundaryCoordinateModel({
    required this.latitude,
    required this.longitude,
  });

  factory BoundaryCoordinateModel.fromJson(Map<String, dynamic> json) =>
      BoundaryCoordinateModel(
        latitude: json["latitude"]?.toDouble(),
        longitude: json["longitude"]?.toDouble(),
      );

  Map<String, dynamic> toJson() => {
        "latitude": latitude,
        "longitude": longitude,
      };
}

class BoundaryModel {
  final String type;
  final List<List<BoundaryCoordinateModel>> coordinates;

  BoundaryModel({
    required this.type,
    required this.coordinates,
  });

  factory BoundaryModel.fromJson(Map<String, dynamic> json) {
    return BoundaryModel(
      type: json['type'],
      coordinates: (json['coordinates'] as List)
          .map((polygon) => (polygon as List)
              .map((point) => BoundaryCoordinateModel(
                    latitude: point[1].toDouble(),
                    longitude: point[0].toDouble(),
                  ))
              .toList())
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'type': type,
      'coordinates': coordinates
          .map((polygon) => polygon
              .map((coord) => [coord.longitude, coord.latitude])
              .toList())
          .toList(),
    };
  }
}

// class BoundaryModel {
//   final String? type;
//   final List<List<List<double>>>? coordinates;

//   BoundaryModel({
//     this.type,
//     this.coordinates,
//   });

//   factory BoundaryModel.fromJson(Map<String, dynamic> json) => BoundaryModel(
//         type: json["type"],
//         coordinates: json["coordinates"] == null
//             ? []
//             : List<List<List<double>>>.from(json["coordinates"]!.map((x) =>
//                 List<List<double>>.from(x.map(
//                     (x) => List<double>.from(x.map((x) => x?.toDouble())))))),
//       );

//   Map<String, dynamic> toJson() => {
//         "type": type,
//         "coordinates": coordinates == null
//             ? []
//             : List<dynamic>.from(coordinates!.map((x) => List<dynamic>.from(
//                 x.map((x) => List<dynamic>.from(x.map((x) => x)))))),
//       };
// }
