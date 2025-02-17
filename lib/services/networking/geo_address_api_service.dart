import '../../controllers/Client/client_service.dart';
import '../../controllers/Client/timer_service.dart';
import '../../models/address_list_model.dart';
import '../../models/address_model.dart';
import '../../models/country_model.dart';
import '../../models/store_geo_address.dart';
import 'api_config/api_methods.dart';

abstract class GeoAddressApiService {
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
}
