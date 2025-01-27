import 'package:get/get.dart';
import '../../providers/Address_list_providers/get_countries_list_provider.dart';
import '../../providers/Address_list_providers/get_provinces_list_provider.dart';
import '../../providers/Geo_address_providers/get_address_by_coordinates_provider.dart';
import '../../providers/Geo_address_providers/store_coordinates_provider.dart';
import '../../repositories/geo_address_repository.dart';
import '../../services/networking/geo_address_api_service.dart';

class MainBinding implements Bindings {
  @override
  void dependencies() {
    ///////////Auth///////////////////////////////////////////////////////////////
    Get.lazyPut<GeoAddressApiService>(
      () => GeoAddressApiServiceImpWithHttp(
        clientController: Get.find(),
        timerService: Get.find(),
      ),
    );

    Get.lazyPut<GeoAddressRepository>(
      () => GeoAddressRepository(
        networkInfo: Get.find(),
        geoAddressApiService: Get.find(),
      ),
    );

    Get.lazyPut<StoreCoordinatesProvider>(
        () => StoreCoordinatesProvider(Get.find()));

    Get.lazyPut<GetAddressByCoordinatesProvider>(
        () => GetAddressByCoordinatesProvider(Get.find()));

    Get.lazyPut<GetCountriesListProvider>(
        () => GetCountriesListProvider(Get.find()));

    Get.lazyPut<GetProvincesListProvider>(
        () => GetProvincesListProvider(Get.find()));
  }
}
