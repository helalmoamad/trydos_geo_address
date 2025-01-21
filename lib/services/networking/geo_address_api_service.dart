import '../../controllers/Client/client_service.dart';
import '../../controllers/Client/timer_service.dart';
import '../../models/address_model.dart';
import '../../models/store_geo_address.dart';
import 'api_config/api_methods.dart';

abstract class GeoAddressApiService {
  Future<StoreGeoResponseModel> postStoreCoordinates({
    required StoreGeoModel address,
  });
  Future<AddressModel> getAddressByCoordinates({
    required CoordinatesModel coordinates,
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
}
