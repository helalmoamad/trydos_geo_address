import 'package:geo_address_app/models/get_address_by_text_model.dart';
import 'package:geo_address_app/models/update_address_model.dart';
import '../../controllers/Client/client_service.dart';
import '../../controllers/Client/timer_service.dart';
import '../../models/address_list_model.dart';
import '../../models/address_model.dart';
import '../../models/country_boundary_by_iso_model.dart';
import '../../models/country_model.dart';
import '../../models/list_countries_from_boundaries_model.dart';
import '../../models/store_country_boundary_model.dart';
import '../../models/store_geo_address.dart';
import 'api_config/api_methods.dart';

abstract class GeoAddressApiService {
  Future<GetAddressByTextModel> getAddressByText({
    required String query,
    required List<String>? offset,
  });

  Future<UpdateAddressModel> updateAddressWithCoordinates({
    required List<UpdateAddressBody> updateAddressBody,
  });

  Future<UpdateAddressModel> deleteAddressbyCoordinates({
    required List<UpdateCoordinates> deleteAddressBody,
  });
  Future<StoreGeoResponseModel> postStoreCoordinates({
    required StoreGeoModel address,
  });

  Future<AddressModel> getAddressByCoordinates({
    required CoordinatesModel coordinates,
  });

  Future<CountryModel> getCountriesList({
    required bool isEn,
  });

  Future<AddressListModel> getProvincesList({
    required String country,
    required bool isEn,
  });

  Future<AddressListModel> getCitiesList({
    required String country,
    required String provinces,
    required bool isEn,
  });

  Future<AddressListModel> getTownsList({
    required String country,
    required String provinces,
    required String city,
    required bool isEn,
  });

  Future<StoreCountryBoundaryResModel> storeCountryBoundary({
    required StoreCountryBoundaryModel boundaryData,
  });

  Future<CountryBoundaryByIsoModel> getCountryBoundaryByIso({
    required String iso,
  });

  Future<ListCountriesFromBoundariesModel> getlistCountriesFromBoundaries();
}

class GeoAddressApiServiceImpWithHttp implements GeoAddressApiService {
  final HttpClientService clientController;
  final TimerService timerService;

  GeoAddressApiServiceImpWithHttp({
    required this.clientController,
    required this.timerService,
  });

  @override
  Future<StoreGeoResponseModel> postStoreCoordinates({
    required StoreGeoModel address,
  }) async {
    clientController.reOpenClient();

    final response = await ApiMethods.postRequest<StoreGeoResponseModel>(
      urlPath: 'addresses/store-coordinates-data',
      token: '',
      client: clientController.globalClient,
      timerService: timerService,
      isGlobalTimer: true,
      body: address.toJson(),
      fromJson: StoreGeoResponseModel.fromJson,
    );

    return response;
  }

  @override
  Future<AddressModel> getAddressByCoordinates({
    required CoordinatesModel coordinates,
  }) async {
    clientController.reOpenClient();

    final response = await ApiMethods.postRequest<AddressModel>(
      urlPath: 'addresses/get-address-by-coordinates',
      token: '',
      client: clientController.globalClient,
      timerService: timerService,
      isGlobalTimer: true,
      body: {
        "latitude": coordinates.lat,
        "longitude": coordinates.lon,
      },
      fromJson: AddressModel.fromJson,
    );

    return response;
  }

  @override
  Future<GetAddressByTextModel> getAddressByText({
    required List<String>? offset,
    required String query,
  }) async {
    clientController.reOpenSecondaryClient();

    final response = await ApiMethods.postRequest<GetAddressByTextModel>(
      urlPath: 'addresses/get-address-by-text',
      token: '',
      client: clientController.secondaryClient,
      timerService: timerService,
      isGlobalTimer: false,
      isEnAndAr: true,
      body: {"query": query, "offset": offset},
      fromJson: GetAddressByTextModel.fromJson,
    );

    return response;
  }

  @override
  Future<UpdateAddressModel> updateAddressWithCoordinates({
    required List<UpdateAddressBody> updateAddressBody,
  }) async {
    clientController.reOpenClient();
    final response = await ApiMethods.postRequest<UpdateAddressModel>(
      urlPath: 'addresses/update-address-with-coordinates',
      token: '',
      client: clientController.globalClient,
      timerService: timerService,
      isGlobalTimer: true,
      isEnAndAr: true,
      body: {"data": updateAddressBody.map((e) => e.toJson()).toList()},
      fromJson: UpdateAddressModel.fromJson,
    );

    return response;
  }

  @override
  Future<UpdateAddressModel> deleteAddressbyCoordinates({
    required List<UpdateCoordinates> deleteAddressBody,
  }) async {
    clientController.reOpenClient();

    final response = await ApiMethods.postRequest<UpdateAddressModel>(
      urlPath: 'addresses/delete-by-coordinates',
      token: '',
      client: clientController.globalClient,
      timerService: timerService,
      isGlobalTimer: true,
      isEnAndAr: true,
      body: {"coordinates": deleteAddressBody.map((e) => e.toJson()).toList()},
      fromJson: UpdateAddressModel.fromJson,
    );

    return response;
  }

  @override
  Future<CountryModel> getCountriesList({
    required bool isEn,
  }) async {
    clientController.reOpenClient();

    final response = await ApiMethods.getRequest<CountryModel>(
      urlPath: 'addresses/get-countries-list',
      token: '',
      client: clientController.globalClient,
      timerService: timerService,
      isGlobalTimer: true,
      isLan: true,
      isEn: isEn,
      fromJson: CountryModel.fromJson,
    );

    return response;
  }

  @override
  Future<AddressListModel> getProvincesList({
    required String country,
    required bool isEn,
  }) async {
    clientController.reOpenClient();

    final response = await ApiMethods.postRequest<AddressListModel>(
      urlPath: 'addresses/get-provinces-list',
      token: '',
      client: clientController.globalClient,
      timerService: timerService,
      isGlobalTimer: true,
      isLan: true,
      isEn: isEn,
      body: {
        "country": country,
      },
      fromJson: AddressListModel.fromJson,
    );

    return response;
  }

  @override
  Future<AddressListModel> getCitiesList({
    required String country,
    required String provinces,
    required bool isEn,
  }) async {
    clientController.reOpenClient();

    final response = await ApiMethods.postRequest<AddressListModel>(
      urlPath: 'addresses/get-cities-list',
      token: '',
      client: clientController.globalClient,
      timerService: timerService,
      isGlobalTimer: true,
      isLan: true,
      isEn: isEn,
      body: {
        "country": country,
        "province": provinces,
      },
      fromJson: AddressListModel.fromJson,
    );

    return response;
  }

  @override
  Future<AddressListModel> getTownsList({
    required String country,
    required String provinces,
    required String city,
    required bool isEn,
  }) async {
    clientController.reOpenClient();

    final response = await ApiMethods.postRequest<AddressListModel>(
      urlPath: 'addresses/get-towns-list',
      token: '',
      client: clientController.globalClient,
      timerService: timerService,
      isGlobalTimer: true,
      isLan: true,
      isEn: isEn,
      body: {
        "country": country,
        "province": provinces,
        "city": city,
      },
      fromJson: AddressListModel.fromJson,
    );

    return response;
  }

  @override
  Future<StoreCountryBoundaryResModel> storeCountryBoundary({
    required StoreCountryBoundaryModel boundaryData,
  }) async {
    clientController.reOpenClient();

    final response = await ApiMethods.postRequest<StoreCountryBoundaryResModel>(
      urlPath: 'addresses/storeCountryBoundary',
      token: '',
      client: clientController.globalClient,
      timerService: timerService,
      isGlobalTimer: true,
      body: boundaryData.toJson(),
      fromJson: StoreCountryBoundaryResModel.fromJson,
    );

    return response;
  }

  @override
  Future<CountryBoundaryByIsoModel> getCountryBoundaryByIso({
    required String iso,
  }) async {
    clientController.reOpenClient();

    final response = await ApiMethods.getRequest<CountryBoundaryByIsoModel>(
      urlPath: 'addresses/CountryBoundaryByIso/$iso',
      token: '',
      client: clientController.globalClient,
      timerService: timerService,
      isGlobalTimer: true,
      fromJson: CountryBoundaryByIsoModel.fromJson,
    );

    return response;
  }

  @override
  Future<ListCountriesFromBoundariesModel>
      getlistCountriesFromBoundaries() async {
    clientController.reOpenClient();

    final response =
        await ApiMethods.getRequest<ListCountriesFromBoundariesModel>(
      urlPath: 'addresses/listCountriesFromBoundaries',
      token: '',
      client: clientController.globalClient,
      timerService: timerService,
      isGlobalTimer: true,
      fromJson: ListCountriesFromBoundariesModel.fromJson,
    );

    return response;
  }
}
