import 'package:geo_address_app/providers/Address_list_providers/delete_address_by_coordinate_provider.dart';
import 'package:geo_address_app/providers/Address_list_providers/get_address_by_text_provider.dart';
import 'package:geo_address_app/providers/Address_list_providers/update_address_with_coordinate.dart';
import 'package:get/get.dart';
import '../../providers/Address_list_providers/get_cities_list_provider.dart';
import '../../providers/Address_list_providers/get_countries_list_provider.dart';
import '../../providers/Address_list_providers/get_provinces_list_provider.dart';
import '../../providers/Address_list_providers/get_towns_list_provider.dart';
import '../../providers/Geo_address_providers/get_address_by_coordinates_provider.dart';
import '../../providers/Geo_address_providers/get_country_boundary_by_iso_provider.dart';
import '../../providers/Geo_address_providers/get_list_countries_from_boundaries_provider.dart';
import '../../providers/Geo_address_providers/store_coordinates_provider.dart';
import '../../providers/Geo_address_providers/store_country_boundary_provider.dart';
import '../../repositories/geo_address_repository.dart';
import '../../services/networking/geo_address_api_service.dart';

class MainBinding implements Bindings {
  @override
  void dependencies() {
    ///////////Auth///////////////////////////////////////////////////////////////
    Get.lazyPut<GeoAddressApiService>(
      fenix: true,
      () => GeoAddressApiServiceImpWithHttp(
        clientController: Get.find(),
        timerService: Get.find(),
      ),
    );

    Get.lazyPut<GeoAddressRepository>(
      fenix: true,
      () => GeoAddressRepository(
        networkInfo: Get.find(),
        geoAddressApiService: Get.find(),
      ),
    );

    Get.lazyPut<StoreCoordinatesProvider>(
        fenix: true, () => StoreCoordinatesProvider(Get.find()));

    Get.lazyPut<GetAddressByCoordinatesProvider>(
        fenix: true, () => GetAddressByCoordinatesProvider(Get.find()));

    Get.lazyPut<GetCountriesListProvider>(
        fenix: true, () => GetCountriesListProvider(Get.find()));

    Get.lazyPut<GetProvincesListProvider>(
        fenix: true, () => GetProvincesListProvider(Get.find()));

    Get.lazyPut<GetCitiesListProvider>(
        fenix: true, () => GetCitiesListProvider(Get.find()));

    Get.lazyPut<GetTownsListProvider>(
        fenix: true, () => GetTownsListProvider(Get.find()));

    Get.lazyPut<GetAddressByTextProvider>(
        fenix: true, () => GetAddressByTextProvider(Get.find()));

    Get.lazyPut<DeleteAddressByCoordinateProvider>(
        fenix: true, () => DeleteAddressByCoordinateProvider(Get.find()));

    Get.lazyPut<UpdateAddressWithCoordinateProvider>(
        fenix: true, () => UpdateAddressWithCoordinateProvider(Get.find()));

    Get.lazyPut<StoreCountryBoundaryProvider>(
        fenix: true, () => StoreCountryBoundaryProvider(Get.find()));

    Get.lazyPut<GetCountryBoundaryByIsoProvider>(
        fenix: true, () => GetCountryBoundaryByIsoProvider(Get.find()));

    Get.lazyPut<GetlistCountriesFromBoundariesProvider>(
        fenix: true, () => GetlistCountriesFromBoundariesProvider(Get.find()));
  }
}
