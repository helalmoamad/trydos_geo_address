import 'dart:async';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';
import 'package:geo_address_app/models/get_address_by_text_model.dart';
import 'package:geo_address_app/models/list_countries_from_boundaries_model.dart';
import 'package:geo_address_app/models/update_address_model.dart';
import 'package:geo_address_app/providers/Address_list_providers/delete_address_by_coordinate_provider.dart';
import 'package:geo_address_app/providers/Address_list_providers/get_address_by_text_provider.dart';
import 'package:geo_address_app/providers/Address_list_providers/update_address_with_coordinate.dart';
import 'package:geo_address_app/routes/routes.dart';
import 'package:geo_address_app/shared/constants/color_constants.dart';
import 'package:geo_address_app/shared/global_functions/global_functions.dart';
import 'package:geo_address_app/shared/network_info/network_info.dart';
import 'package:geodesy/geodesy.dart' as geod;
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import '../../models/RequestInfo/request_info_model.dart';
import '../../models/address_model.dart';
import '../../models/country_boundary_by_iso_model.dart';
import '../../models/store_country_boundary_model.dart';
import '../../models/store_geo_address.dart';
import '../../providers/Address_list_providers/get_cities_list_provider.dart';
import '../../providers/Address_list_providers/get_countries_list_provider.dart';
import '../../providers/Address_list_providers/get_provinces_list_provider.dart';
import '../../providers/Address_list_providers/get_towns_list_provider.dart';
import '../../providers/Geo_address_providers/get_address_by_coordinates_provider.dart';
import '../../providers/Geo_address_providers/get_country_boundary_by_iso_provider.dart';
import '../../providers/Geo_address_providers/get_list_countries_from_boundaries_provider.dart';
import '../../providers/Geo_address_providers/store_coordinates_provider.dart';
import '../../providers/Geo_address_providers/store_country_boundary_provider.dart';
import '../../shared/constants/failure_messages.dart';
import '../../shared/constants/prefs_keys.dart';
import '../../shared/constants/rendering_ids.dart';
import '../../shared/constants/settings_constants.dart';
import '../../shared/constants/success_messages.dart';
import '../../shared/global_functions/prefs.dart';
import '../../shared/handling_errors/handling_errors.dart';
import '../../shared/widgets/snackbar_widgets.dart';

class MainController extends GetxController {
  bool isGetCurrentCoordinatesCircleShown = false;
  bool isGetMultiCoordinatesCircleShown = false;
  bool isSaveAddressCircleShown = false;
  bool isGetAddressCircleShown = false;

  bool isFromMapPage = false;

  late StoreCoordinatesProvider storeCoordinatesProvider =
      Get.find<StoreCoordinatesProvider>();

  late GetAddressByCoordinatesProvider getAddressByCoordinatesProvider =
      Get.find<GetAddressByCoordinatesProvider>();

  late GetCountriesListProvider getCountriesListProvider =
      Get.find<GetCountriesListProvider>();

  late GetProvincesListProvider getProvincesListProvider =
      Get.find<GetProvincesListProvider>();

  late GetCitiesListProvider getCitiesListProvider =
      Get.find<GetCitiesListProvider>();

  late GetTownsListProvider getTownsListProvider =
      Get.find<GetTownsListProvider>();

  late UpdateAddressWithCoordinateProvider updateAddressWithCoordinateProvider =
      Get.find<UpdateAddressWithCoordinateProvider>();

  late GetAddressByTextProvider getAddressByTextProvider =
      Get.find<GetAddressByTextProvider>();

  late DeleteAddressByCoordinateProvider deleteAddressByCoordinateProvider =
      Get.find<DeleteAddressByCoordinateProvider>();

  late StoreCountryBoundaryProvider storeCountryBoundaryProvider =
      Get.find<StoreCountryBoundaryProvider>();

  late GetCountryBoundaryByIsoProvider getCountryBoundaryByIsoProvider =
      Get.find<GetCountryBoundaryByIsoProvider>();

  late GetlistCountriesFromBoundariesProvider
      getlistCountriesFromBoundariesProvider =
      Get.find<GetlistCountriesFromBoundariesProvider>();

  Position? coordinatesData;
  List<Position> multiCoordinatesData = [];

  double mapCurrentLat = 33.5132;
  double mapCurrentLong = 36.2768;

  bool isNoConnectionMessageShown = false;
  bool isBackConnectionMessageShown = true;
  final Connectivity connectivity = Get.find<Connectivity>();
  final NetworkInfo networkInfo = Get.find<NetworkInfo>();

  bool isMultiCoordinates = false;

  Future<void> autoCheckConnection() async {
    connectivity.onConnectivityChanged
        .listen((List<ConnectivityResult> result) async {
      debugPrint(result.toString());
      ////////////////////////////////////////////
      if (!await networkInfo.isConnected) {
        if (!isNoConnectionMessageShown) {
          SnackBarWidgets.showFailureSnackBar(
            title: 'No Connection'.tr,
            message: AppFailureMessages.offlineFailureMessage,
          );
          isNoConnectionMessageShown = true;
          isBackConnectionMessageShown = false;
        }
      } else {
        if (!isBackConnectionMessageShown) {
          SnackBarWidgets.showSuccessSnackBar(
            title: AppSuccessMessages.connectionBackSucceededMessage,
            message: '',
          );
          isBackConnectionMessageShown = true;
          isNoConnectionMessageShown = false;
        }
      }
    });
    //////////////////////////
    if (!await networkInfo.isConnected) {
      if (!isNoConnectionMessageShown) {
        SnackBarWidgets.showFailureSnackBar(
          title: 'No Connection'.tr,
          message: AppFailureMessages.offlineFailureMessage,
        );
        isNoConnectionMessageShown = true;
        isBackConnectionMessageShown = false;
      }
    }
  }

  bool isDeliverable = true;

  void switchIsDelivered() {
    isDeliverable = !isDeliverable;
    update([RenderingIds.isDeliveredId]);
  }

  @override
  void onInit() async {
    super.onInit();
    debugPrint('Main Controller Init');

    autoCheckConnection();
  }

  /////////////////////////
  void showGetCurrentCoordinatesCircleIndicator() {
    if (isGetCurrentCoordinatesCircleShown == false) {
      isGetCurrentCoordinatesCircleShown = true;
      update([RenderingIds.getCurrentCoordinatesId]);
    }
  }

////////////////////////////
  void hideGetCurrentCoordinatesCircleIndicator() {
    if (isGetCurrentCoordinatesCircleShown == true) {
      isGetCurrentCoordinatesCircleShown = false;
      update([RenderingIds.getCurrentCoordinatesId]);
    }
  }

  /////////////////////////
  void showGetMultiCoordinatesCircleIndicator() {
    if (isGetMultiCoordinatesCircleShown == false) {
      isGetMultiCoordinatesCircleShown = true;
      update([RenderingIds.getMultiCoordinatesId]);
    }
  }

////////////////////////////
  void hideGetMultiCoordinatesCircleIndicator() {
    if (isGetMultiCoordinatesCircleShown == true) {
      isGetMultiCoordinatesCircleShown = false;
      update([RenderingIds.getMultiCoordinatesId]);
    }
  }

  /////////////////////////
  void showSaveAddressCircleIndicator() {
    if (isSaveAddressCircleShown == false) {
      isSaveAddressCircleShown = true;
      update([RenderingIds.saveAddressId]);
    }
  }

////////////////////////////
  void hideSaveAddressCircleIndicator() {
    if (isSaveAddressCircleShown == true) {
      isSaveAddressCircleShown = false;
      update([RenderingIds.saveAddressId]);
    }
  }

  ////////////////////////

  void showGetAddressCircleIndicator() {
    if (isGetAddressCircleShown == false) {
      isGetAddressCircleShown = true;
      update([RenderingIds.getAddressId]);
    }
  }

////////////////////////////
  void hideGetAddressCircleIndicator() {
    if (isGetAddressCircleShown == true) {
      isGetAddressCircleShown = false;
      update([RenderingIds.getAddressId]);
    }
  }

  Future<void> getLastCoordinates(
      {required List<String> lastCoordinate}) async {
    if (lastCoordinate.isEmpty) {
      return;
    }

    if (countryBorders.isNotEmpty) {
      bool inside = geodesy.isGeoPointInPolygon(
        geod.LatLng(double.tryParse(lastCoordinate[0].toString()) ?? 0,
            double.tryParse(lastCoordinate[1].toString()) ?? 0),
        countryBorders,
      );
      if (!inside) {
        return;
      }
    }

    mapCurrentLat = double.tryParse(lastCoordinate[0].toString()) ?? 0;
    mapCurrentLong = double.tryParse(lastCoordinate[1].toString()) ?? 0;

    /////////////////////////////////////////////////
    LatLng positionVar = LatLng(
      mapCurrentLat,
      mapCurrentLong,
    );
    addNewMarker(
      position: positionVar,
    );

    /////////////
    polylines.add(
      Polyline(
        polylineId: PolylineId(polylineNewId),
        points: [positionVar],
        color: AppColors.primaryDark,
        width: 4,
      ),
    );

    ////////////
  }

  Future<void> getCurrentCoordinates({
    bool isForMap = false,
  }) async {
    if (await networkInfo.isConnected) {
      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (serviceEnabled) {
        LocationPermission permission = await Geolocator.checkPermission();

        if (permission == LocationPermission.denied) {
          await GlobalFunctions.requestLocationPermission();
          SnackBarWidgets.showFailureSnackBar(
            title: 'Location permissions are denied'.tr,
            message: '',
          );
        } else {
          showGetCurrentCoordinatesCircleIndicator();
          //////////////////////////////////////////////
          await Geolocator.getCurrentPosition().then(
            (position) {
              if (isForMap) {
                mapCurrentLat = position.latitude;
                mapCurrentLong = position.longitude;
                /////////////////////////////////////////////////
                LatLng positionVar = LatLng(
                  mapCurrentLat,
                  mapCurrentLong,
                );
                addNewMarker(
                  position: positionVar,
                );
                /////////////
                polylines.add(
                  Polyline(
                    polylineId: PolylineId(polylineNewId),
                    points: [positionVar],
                    color: AppColors.primaryDark,
                    width: 4,
                  ),
                );
              } else {
                coordinatesData = position;
              }

              debugPrint(position.toString());
              hideGetCurrentCoordinatesCircleIndicator();
              ////////////
              isMultiCoordinates = false;
              isFromMapPage = false;
              isForMap ? null : Get.toNamed(Routes.addAddressPage);
            },
          ).catchError(
            (e) {
              hideGetCurrentCoordinatesCircleIndicator();
              ///////////////////////////////////////
              debugPrint(
                  '/////////////////////////////catchError////////////////////////////////');
              debugPrint(e.toString());
              SnackBarWidgets.showFailureSnackBar(
                title: 'Get Current Position failed'.tr,
                message: '',
              );
            },
          );
        }
      } else {
        await GlobalFunctions.requestLocationPermission();
        SnackBarWidgets.showFailureSnackBar(
          title: 'Location services are disabled'.tr,
          message: '',
        );
      }
    } else {
      SnackBarWidgets.showFailureSnackBar(
        title: 'No Connection'.tr,
        message: AppFailureMessages.offlineFailureMessage,
      );
    }
  }

  Timer? timer;

  /////////////////////////////
  Future<void> getMultiCoordinates({
    int seconds = 10,
  }) async {
    if (await networkInfo.isConnected) {
      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (serviceEnabled) {
        LocationPermission permission = await Geolocator.checkPermission();
        if (permission == LocationPermission.denied) {
          await GlobalFunctions.requestLocationPermission();
          SnackBarWidgets.showFailureSnackBar(
            title: 'Location permissions are denied'.tr,
            message: '',
          );
        } else {
          showGetMultiCoordinatesCircleIndicator();
          //////////////////////////////
          timer = Timer.periodic(
            Duration(seconds: seconds),
            (timer) async {
              await Geolocator.getCurrentPosition().then(
                (position) {
                  if (multiCoordinatesData.isNotEmpty) {
                    bool test = multiCoordinatesData.any(
                      (element) {
                        return element.latitude == position.latitude &&
                            element.longitude == position.longitude;
                      },
                    );
                    if (!test) {
                      multiCoordinatesData.add(position);
                    }
                  } else {
                    multiCoordinatesData.add(position);
                  }

                  debugPrint(position.toString());
                },
              ).catchError(
                (e) {
                  hideGetMultiCoordinatesCircleIndicator();
                  timer.cancel();
                  ///////////////////////////////////////
                  debugPrint(
                      '/////////////////////////////catchError////////////////////////////////');
                  debugPrint(e.toString());
                  SnackBarWidgets.showFailureSnackBar(
                    title: 'Get Current Position failed'.tr,
                    message: '',
                  );
                },
              );
            },
          );
        }
      } else {
        await GlobalFunctions.requestLocationPermission();
        SnackBarWidgets.showFailureSnackBar(
          title: 'Location services are disabled'.tr,
          message: '',
        );
      }
    } else {
      SnackBarWidgets.showFailureSnackBar(
        title: 'No Connection'.tr,
        message: AppFailureMessages.offlineFailureMessage,
      );
    }
  }

  void stopGetMultiCoordinates() {
    timer?.cancel();
    isMultiCoordinates = true;

    hideGetMultiCoordinatesCircleIndicator();
    isFromMapPage = false;
    Get.toNamed(Routes.addAddressPage);
  }

  ////////////////////////////////////////////////////
  Future<void> storeCoordinates({
    required StoreGeoModel address,
  }) async {
    showSaveAddressCircleIndicator();
    ////////////////////////////////////////
    final failureOrData = await storeCoordinatesProvider.call(address: address);

    failureOrData.fold(
      (failure) {
        HandlingErrors.networkErrorrHandling(
          failure: failure,
          hideCircleIndicator: hideSaveAddressCircleIndicator,
          showServerErrorPage: () {},
          isShowMessage: true,
          isShowNoConnectionMessage: true,
        );
      },
      (data) async {
        hideSaveAddressCircleIndicator();
        resetMapVars();
        /////////////////
        Get.back();
        ///////////////////
        SnackBarWidgets.showSuccessSnackBar(
          title: 'Address saved successfully!'.tr,
          message: '',
        );
      },
    );
  }

  AddressDataModel? addressData;

  ////////////////////////////////////////////////////
  Future<void> getAddressByCoordinates({
    required CoordinatesModel coordinates,
  }) async {
    showGetAddressCircleIndicator();
    ////////////////////////////////////////
    final failureOrData =
        await getAddressByCoordinatesProvider.call(coordinates: coordinates);

    failureOrData.fold(
      (failure) {
        HandlingErrors.networkErrorrHandling(
          failure: failure,
          hideCircleIndicator: hideGetAddressCircleIndicator,
          showServerErrorPage: () {},
          isShowMessage: true,
          isShowNoConnectionMessage: true,
        );
      },
      (data) async {
        if (data.data == null) {
          SnackBarWidgets.showFailureSnackBar(
            title: 'There is no address for this Coordinates'.tr,
            message: '',
          );
        } else {
          addressData = data.data;
        }
        hideGetAddressCircleIndicator();
        /////////////////
      },
    );
  }

  ////////////////////////////////////////////////////
  bool isGetCountriesEnListCircleShown = false;
  bool isGetCountriesArListCircleShown = false;

  void showGetCountriesCircleIndicator() {
    if (isGetCountriesEnListCircleShown == false) {
      isGetCountriesEnListCircleShown = true;
      update([RenderingIds.addressListId]);
    }
  }

  void showGetCountriesArCircleIndicator() {
    if (isGetCountriesArListCircleShown == false) {
      isGetCountriesArListCircleShown = true;
      update([RenderingIds.addressListId]);
    }
  }

////////////////////////////
  void hideGetCountriesCircleIndicator() {
    if (isGetCountriesEnListCircleShown == true) {
      isGetCountriesEnListCircleShown = false;
      update([RenderingIds.addressListId]);
    }
  }

  void hideGetCountriesArCircleIndicator() {
    if (isGetCountriesArListCircleShown == true) {
      isGetCountriesArListCircleShown = false;
      update([RenderingIds.addressListId]);
    }
  }

  List<String> countriesEnList = [''];
  List<String> countriesArList = [''];
  List<String> countriesIsoList = [''];

  String selectedCountryEnItem = '';
  String selectedCountryArItem = '';

  void onChangeCountry({required int index}) async {
    selectedCountryEnItem = countriesEnList[index];
    selectedCountryArItem = countriesArList[index];

    await PrefsFunctions.setCountryEnLocal(countryEn: selectedCountryEnItem);
    await PrefsFunctions.setCountryArLocal(countryAr: selectedCountryArItem);

    await PrefsFunctions.setProvinceEnLocal(provinceEn: '');
    await PrefsFunctions.setProvinceArLocal(provinceAr: '');

    await PrefsFunctions.setCitiesEnLocal(citiesEn: '');
    await PrefsFunctions.setCitiesArLocal(citiesAr: '');

    await PrefsFunctions.setTownsEnLocal(townsEn: '');
    await PrefsFunctions.setTownsArLocal(townsAr: '');

    selectedProvinceEnItem = '';
    selectedProvinceArItem = '';
    provinceEnList = [''];
    provinceArList = [''];

    selectedCitiesEnItem = '';
    selectedCitiesArItem = '';
    citiesEnList = [''];
    citiesArList = [''];

    selectedTownsEnItem = '';
    selectedTownsArItem = '';
    townsEnList = [''];
    townsArList = [''];

    if (selectedCountryEnItem.isNotEmpty || selectedCountryArItem.isNotEmpty) {
      Future.wait([
        getProvinceList(isEn: true, country: selectedCountryEnItem),
        getProvinceList(isEn: false, country: selectedCountryArItem),
      ]);
    }

    update([RenderingIds.addressListId]);
  }

  Future<void> getCountriesList({
    required bool isEn,
  }) async {
    isEn
        ? showGetCountriesCircleIndicator()
        : showGetCountriesArCircleIndicator();
    ////////////////////////////////////////
    final failureOrData = await getCountriesListProvider.call(isEn: isEn);

    failureOrData.fold(
      (failure) {
        HandlingErrors.networkErrorrHandling(
          failure: failure,
          hideCircleIndicator: isEn
              ? hideGetCountriesCircleIndicator
              : hideGetCountriesArCircleIndicator,
          showServerErrorPage: () {},
          isShowMessage: true,
          isShowNoConnectionMessage: true,
        );
      },
      (data) async {
        countriesIsoList = data.data
            .map(
              (e) => e.countryIso,
            )
            .toList();
        countriesIsoList.insert(0, '');
        /////////////
        if (isEn) {
          countriesEnList = data.data
              .map(
                (e) => e.country,
              )
              .toList();
          countriesEnList.insert(0, '');

          if (PrefsFunctions.getCountryEnLocal() != null &&
              countriesEnList.contains(PrefsFunctions.getCountryEnLocal())) {
            selectedCountryEnItem =
                PrefsFunctions.getCountryEnLocal() ?? countriesEnList[0];
          } else {
            selectedCountryEnItem = countriesEnList[0];
          }
        } else {
          countriesArList = data.data
              .map(
                (e) => e.country,
              )
              .toList();
          countriesArList.insert(0, '');

          if (PrefsFunctions.getCountryArLocal() != null &&
              countriesArList.contains(PrefsFunctions.getCountryArLocal())) {
            selectedCountryArItem =
                PrefsFunctions.getCountryArLocal() ?? countriesArList[0];
          } else {
            selectedCountryArItem = countriesArList[0];
          }
        }

        isEn
            ? hideGetCountriesCircleIndicator()
            : hideGetCountriesArCircleIndicator();
        /////////////////
      },
    );
  }

  ///////////////////////////////////////

  bool isGetProvinceEnListCircleShown = false;
  bool isGetProvinceArListCircleShown = false;

  void showGetProvinceCircleIndicator() {
    if (isGetProvinceEnListCircleShown == false) {
      isGetProvinceEnListCircleShown = true;
      update([RenderingIds.addressListId]);
    }
  }

  void showGetProvinceArCircleIndicator() {
    if (isGetProvinceArListCircleShown == false) {
      isGetProvinceArListCircleShown = true;
      update([RenderingIds.addressListId]);
    }
  }

////////////////////////////
  void hideGetProvinceCircleIndicator() {
    if (isGetProvinceEnListCircleShown == true) {
      isGetProvinceEnListCircleShown = false;
      update([RenderingIds.addressListId]);
    }
  }

  void hideGetProvinceArCircleIndicator() {
    if (isGetProvinceArListCircleShown == true) {
      isGetProvinceArListCircleShown = false;
      update([RenderingIds.addressListId]);
    }
  }

  List<String> provinceEnList = [''];
  List<String> provinceArList = [''];

  String selectedProvinceEnItem = '';
  String selectedProvinceArItem = '';

  void onChangeProvince({required int index}) async {
    selectedProvinceEnItem = provinceEnList[index];
    selectedProvinceArItem = provinceArList[index];

    await PrefsFunctions.setProvinceEnLocal(provinceEn: selectedProvinceEnItem);
    await PrefsFunctions.setProvinceArLocal(provinceAr: selectedProvinceArItem);

    await PrefsFunctions.setCitiesEnLocal(citiesEn: '');
    await PrefsFunctions.setCitiesArLocal(citiesAr: '');

    await PrefsFunctions.setTownsEnLocal(townsEn: '');
    await PrefsFunctions.setTownsArLocal(townsAr: '');

    selectedCitiesEnItem = '';
    selectedCitiesArItem = '';
    citiesEnList = [''];
    citiesArList = [''];

    selectedTownsEnItem = '';
    selectedTownsArItem = '';
    townsEnList = [''];
    townsArList = [''];

    if (selectedProvinceEnItem.isNotEmpty ||
        selectedProvinceArItem.isNotEmpty) {
      Future.wait([
        getCitiesList(
          isEn: true,
          country: selectedCountryEnItem,
          province: selectedProvinceEnItem,
        ),
        getCitiesList(
          isEn: false,
          country: selectedCountryArItem,
          province: selectedProvinceArItem,
        ),
      ]);
    }

    update([RenderingIds.addressListId]);
  }

  Future<void> getProvinceList({
    required bool isEn,
    required String country,
  }) async {
    isEn
        ? showGetProvinceCircleIndicator()
        : showGetProvinceArCircleIndicator();
    ////////////////////////////////////////
    final failureOrData =
        await getProvincesListProvider.call(isEn: isEn, country: country);

    failureOrData.fold(
      (failure) {
        HandlingErrors.networkErrorrHandling(
          failure: failure,
          hideCircleIndicator: isEn
              ? hideGetProvinceCircleIndicator
              : hideGetProvinceArCircleIndicator,
          showServerErrorPage: () {},
          isShowMessage: true,
          isShowNoConnectionMessage: true,
        );
      },
      (data) async {
        if (isEn) {
          provinceEnList = data.data!;
          provinceEnList.insert(0, '');
          if (PrefsFunctions.getProvinceEnLocal() != null &&
              provinceEnList.contains(PrefsFunctions.getProvinceEnLocal())) {
            selectedProvinceEnItem =
                PrefsFunctions.getProvinceEnLocal() ?? provinceEnList[0];
          } else {
            selectedProvinceEnItem = provinceEnList[0];
          }
        } else {
          provinceArList = data.data!;
          provinceArList.insert(0, '');

          if (PrefsFunctions.getProvinceArLocal() != null &&
              provinceArList.contains(PrefsFunctions.getProvinceArLocal())) {
            selectedProvinceArItem =
                PrefsFunctions.getProvinceArLocal() ?? provinceArList[0];
          } else {
            selectedProvinceArItem = provinceArList[0];
          }
        }

        isEn
            ? hideGetProvinceCircleIndicator()
            : hideGetProvinceArCircleIndicator();
        /////////////////
      },
    );
  }

  ///////////////////////////////////////

  bool isGetCitiesEnListCircleShown = false;
  bool isGetCitiesArListCircleShown = false;

  void showGetCitiesCircleIndicator() {
    if (isGetCitiesEnListCircleShown == false) {
      isGetCitiesEnListCircleShown = true;
      update([RenderingIds.addressListId]);
    }
  }

  void showGetCitiesArCircleIndicator() {
    if (isGetCitiesArListCircleShown == false) {
      isGetCitiesArListCircleShown = true;
      update([RenderingIds.addressListId]);
    }
  }

////////////////////////////
  void hideGetCitiesCircleIndicator() {
    if (isGetCitiesEnListCircleShown == true) {
      isGetCitiesEnListCircleShown = false;
      update([RenderingIds.addressListId]);
    }
  }

  void hideGetCitiesArCircleIndicator() {
    if (isGetCitiesArListCircleShown == true) {
      isGetCitiesArListCircleShown = false;
      update([RenderingIds.addressListId]);
    }
  }

  List<String> citiesEnList = [''];
  List<String> citiesArList = [''];

  String selectedCitiesEnItem = '';
  String selectedCitiesArItem = '';

  void onChangeCities({required int index}) async {
    selectedCitiesEnItem = citiesEnList[index];
    selectedCitiesArItem = citiesArList[index];

    await PrefsFunctions.setCitiesEnLocal(citiesEn: selectedCitiesEnItem);
    await PrefsFunctions.setCitiesArLocal(citiesAr: selectedCitiesArItem);

    await PrefsFunctions.setTownsEnLocal(townsEn: '');
    await PrefsFunctions.setTownsArLocal(townsAr: '');

    selectedTownsEnItem = '';
    selectedTownsArItem = '';
    townsEnList = [''];
    townsArList = [''];

    if (selectedCitiesEnItem.isNotEmpty || selectedCitiesArItem.isNotEmpty) {
      Future.wait([
        getTownsList(
          isEn: true,
          country: selectedCountryEnItem,
          province: selectedProvinceEnItem,
          city: selectedCitiesEnItem,
        ),
        getTownsList(
          isEn: false,
          country: selectedCountryArItem,
          province: selectedProvinceArItem,
          city: selectedCitiesArItem,
        ),
      ]);
    }

    update([RenderingIds.addressListId]);
  }

  Future<void> getCitiesList({
    required bool isEn,
    required String country,
    required String province,
  }) async {
    isEn ? showGetCitiesCircleIndicator() : showGetCitiesArCircleIndicator();
    ////////////////////////////////////////
    final failureOrData = await getCitiesListProvider.call(
      isEn: isEn,
      country: country,
      provinces: province,
    );

    failureOrData.fold(
      (failure) {
        HandlingErrors.networkErrorrHandling(
          failure: failure,
          hideCircleIndicator: isEn
              ? hideGetCitiesCircleIndicator
              : hideGetCitiesArCircleIndicator,
          showServerErrorPage: () {},
          isShowMessage: true,
          isShowNoConnectionMessage: true,
        );
      },
      (data) async {
        if (isEn) {
          citiesEnList = data.data!;
          citiesEnList.insert(0, '');

          if (PrefsFunctions.getCitiesEnLocal() != null &&
              citiesEnList.contains(PrefsFunctions.getCitiesEnLocal())) {
            selectedCitiesEnItem =
                PrefsFunctions.getCitiesEnLocal() ?? citiesEnList[0];
          } else {
            selectedCitiesEnItem = citiesEnList[0];
          }
        } else {
          citiesArList = data.data!;
          citiesArList.insert(0, '');

          if (PrefsFunctions.getCitiesArLocal() != null &&
              citiesArList.contains(PrefsFunctions.getCitiesArLocal())) {
            selectedCitiesArItem =
                PrefsFunctions.getCitiesArLocal() ?? citiesArList[0];
          } else {
            selectedCitiesArItem = citiesArList[0];
          }
        }

        isEn
            ? hideGetCitiesCircleIndicator()
            : hideGetCitiesArCircleIndicator();
        /////////////////
      },
    );
  }

  bool isSearchAddressCircleShown = false;
  List<SearchAddressResult>? searchAddressResult;
  void showSearchAddressCircleIndicator() {
    if (isSearchAddressCircleShown == false) {
      isSearchAddressCircleShown = true;
      update([RenderingIds.searchAddressId]);
    }
  }

  void hideSearchAddressCircleIndicator() {
    if (isSearchAddressCircleShown == true) {
      isSearchAddressCircleShown = false;
      update([RenderingIds.searchAddressId]);
    }
  }

  bool isSearchWithPaginationAddressCircleShown = false;

  void showSearchWithPaginationAddressCircleIndicator() {
    if (isSearchWithPaginationAddressCircleShown == false) {
      isSearchWithPaginationAddressCircleShown = true;
      update([RenderingIds.searchAddressId]);
    }
  }

  void hideSearchWithPaginationAddressCircleIndicator() {
    if (isSearchWithPaginationAddressCircleShown == true) {
      isSearchWithPaginationAddressCircleShown = false;
      update([RenderingIds.searchAddressId]);
    }
  }

  void resetSearchAddressResult() {
    if (isSearchAddressCircleShown == true) {
      searchAddressResult = [];
      isSearchAddressCircleShown = false;
      update([RenderingIds.searchAddressId]);
    }
  }

  List<String>? offset;
  bool hasFinishedPagination = false;
  Future<void> getAddressByText({
    required bool isEn,
    required String query,
    required bool forPagination,
  }) async {
    if (!forPagination) {
      hasFinishedPagination = false;
    }
    if (forPagination && hasFinishedPagination) {
      return;
    }

    if (forPagination) {
      showSearchWithPaginationAddressCircleIndicator();
    } else {
      showSearchAddressCircleIndicator();
    }
    ////////////////////////////////////////
    final failureOrData = await getAddressByTextProvider.call(
        isEn: isEn, query: query, offset: !forPagination ? [] : offset);

    failureOrData.fold(
      (failure) {
        HandlingErrors.networkErrorrHandling(
          failure: failure,
          hideCircleIndicator: hideSearchAddressCircleIndicator,
          showServerErrorPage: () {},
          isShowMessage: true,
          isShowNoConnectionMessage: true,
        );
      },
      (data) async {
        if (forPagination && ((data.results?.length ?? 0) < 10)) {
          hasFinishedPagination = true;
        }
        offset = data.offset;
        searchAddressResult = forPagination
            ? [...searchAddressResult ?? [], ...(data.results ?? [])]
            : data.results ?? [];
        if (forPagination) {
          hideSearchWithPaginationAddressCircleIndicator();
        } else {
          hideSearchAddressCircleIndicator();
        }

        /////////////////
      },
    );
  }

  ///////////////////////////////////////

  Future<void> updateAddressWithCoordinate(
      {required bool isEn,
      required List<UpdateAddressBody> updateAddressBody}) async {
    showSaveAddressCircleIndicator();

    ////////////////////////////////////////
    final failureOrData = await updateAddressWithCoordinateProvider.call(
        isEn: isEn, updateAddressBody: updateAddressBody);

    failureOrData.fold(
      (failure) {
        HandlingErrors.networkErrorrHandling(
          failure: failure,
          hideCircleIndicator: hideSaveAddressCircleIndicator,
          showServerErrorPage: () {},
          isShowMessage: true,
          isShowNoConnectionMessage: true,
        );
      },
      (data) async {
        SnackBarWidgets.showSuccessSnackBar(
          title: 'Address saved successfully!'.tr,
          message: '',
        );

        hideSaveAddressCircleIndicator();
        Get.offNamedUntil(
          Routes.homePage,
          (route) => false,
        );
      },
    );
  }

///////////////////////////////////////

  Future<void> deleteAddressWithCoordinate(
      {required bool isEn,
      required int index,
      required List<UpdateCoordinates> deleteAddressBody}) async {
    showSearchAddressCircleIndicator();

    ////////////////////////////////////////
    final failureOrData = await deleteAddressByCoordinateProvider.call(
        isEn: isEn, deleteAddressBody: deleteAddressBody);

    failureOrData.fold(
      (failure) {
        HandlingErrors.networkErrorrHandling(
          failure: failure,
          hideCircleIndicator: hideSearchAddressCircleIndicator,
          showServerErrorPage: () {},
          isShowMessage: true,
          isShowNoConnectionMessage: true,
        );
      },
      (data) async {
        searchAddressResult?.removeAt(index);
        SnackBarWidgets.showSuccessSnackBar(
          title: 'Address deleted successfully!',
          message: '',
        );

        hideSearchAddressCircleIndicator();
      },
    );
  }

/////////////////////////////////////////////////
  bool isGetTownsEnListCircleShown = false;
  bool isGetTownsArListCircleShown = false;

  void showGetTownsCircleIndicator() {
    if (isGetTownsEnListCircleShown == false) {
      isGetTownsEnListCircleShown = true;
      update([RenderingIds.addressListId]);
    }
  }

  void showGetTownsArCircleIndicator() {
    if (isGetTownsArListCircleShown == false) {
      isGetTownsArListCircleShown = true;
      update([RenderingIds.addressListId]);
    }
  }

////////////////////////////
  void hideGetTownsCircleIndicator() {
    if (isGetTownsEnListCircleShown == true) {
      isGetTownsEnListCircleShown = false;
      update([RenderingIds.addressListId]);
    }
  }

  void hideGetTownsArCircleIndicator() {
    if (isGetTownsArListCircleShown == true) {
      isGetTownsArListCircleShown = false;
      update([RenderingIds.addressListId]);
    }
  }

  List<String> townsEnList = [''];
  List<String> townsArList = [''];

  String selectedTownsEnItem = '';
  String selectedTownsArItem = '';

  void onChangeTowns({required int index}) async {
    selectedTownsEnItem = townsEnList[index];
    selectedTownsArItem = townsArList[index];

    await PrefsFunctions.setTownsEnLocal(townsEn: selectedTownsEnItem);
    await PrefsFunctions.setTownsArLocal(townsAr: selectedTownsArItem);

    update([RenderingIds.addressListId]);
  }

  Future<void> getTownsList({
    required bool isEn,
    required String country,
    required String province,
    required String city,
  }) async {
    isEn ? showGetTownsCircleIndicator() : showGetTownsArCircleIndicator();
    ////////////////////////////////////////
    final failureOrData = await getTownsListProvider.call(
      isEn: isEn,
      country: country,
      provinces: province,
      city: city,
    );

    failureOrData.fold(
      (failure) {
        HandlingErrors.networkErrorrHandling(
          failure: failure,
          hideCircleIndicator: isEn
              ? hideGetTownsCircleIndicator
              : hideGetTownsArCircleIndicator,
          showServerErrorPage: () {},
          isShowMessage: true,
          isShowNoConnectionMessage: true,
        );
      },
      (data) async {
        if (isEn) {
          townsEnList = data.data!;
          townsEnList.insert(0, '');
          if (PrefsFunctions.getTownsEnLocal() != null &&
              townsEnList.contains(PrefsFunctions.getTownsEnLocal())) {
            selectedTownsEnItem =
                PrefsFunctions.getTownsEnLocal() ?? townsEnList[0];
          } else {
            selectedTownsEnItem = townsEnList[0];
          }
        } else {
          townsArList = data.data!;
          townsArList.insert(0, '');

          if (PrefsFunctions.getTownsArLocal() != null &&
              townsArList.contains(PrefsFunctions.getTownsArLocal())) {
            selectedTownsArItem =
                PrefsFunctions.getTownsArLocal() ?? townsArList[0];
          } else {
            selectedTownsArItem = townsArList[0];
          }
        }

        isEn ? hideGetTownsCircleIndicator() : hideGetTownsArCircleIndicator();
        /////////////////
      },
    );
  }

  bool isStoreCountryBoundaryCircleShown = false;
  /////////////////////////
  void showStoreCountryBoundaryCircleIndicator() {
    if (isStoreCountryBoundaryCircleShown == false) {
      isStoreCountryBoundaryCircleShown = true;
      update([RenderingIds.storeCountryBoundaryId]);
    }
  }

////////////////////////////
  void hideStoreCountryBoundaryCircleIndicator() {
    if (isStoreCountryBoundaryCircleShown == true) {
      isStoreCountryBoundaryCircleShown = false;
      update([RenderingIds.storeCountryBoundaryId]);
    }
  }

  ////////////////////////////////////////////////////
  Future<void> storeCountryBoundary({
    required StoreCountryBoundaryModel boundaryData,
  }) async {
    showStoreCountryBoundaryCircleIndicator();
    ////////////////////////////////////////
    final failureOrData =
        await storeCountryBoundaryProvider.call(boundaryData: boundaryData);

    failureOrData.fold(
      (failure) {
        HandlingErrors.networkErrorrHandling(
          failure: failure,
          hideCircleIndicator: hideStoreCountryBoundaryCircleIndicator,
          showServerErrorPage: () {},
          isShowMessage: true,
          isShowNoConnectionMessage: true,
        );
      },
      (data) async {
        hideStoreCountryBoundaryCircleIndicator();
        resetMapVars();
        /////////////////
        Get.back();
        ///////////////////
        SnackBarWidgets.showSuccessSnackBar(
          title: 'Address saved successfully!'.tr,
          message: '',
        );
      },
    );
  }

  CountryBoundaryByIsoModel? countryBoundaryByIso;

  bool isCountryBoundaryByIsoCircleShown = false;
  List<geod.LatLng> countryBorders = [];

  void showGetCountryBoundaryByIsoCircleIndicator() {
    if (isCountryBoundaryByIsoCircleShown == false) {
      isCountryBoundaryByIsoCircleShown = true;
      update([RenderingIds.getCountryBoundaryByIsoId]);
    }
  }

////////////////////////////
  void hideGetCountryBoundaryByIsoCircleIndicator() {
    if (isCountryBoundaryByIsoCircleShown == true) {
      isCountryBoundaryByIsoCircleShown = false;
      update([RenderingIds.getCountryBoundaryByIsoId]);
    }
  }

  geod.Geodesy geodesy = geod.Geodesy();

  Set<Polygon> polygons = {};

  List<LatLng> mapBorders = const [];
  final List<LatLng> worldRect = const [
    LatLng(85.0, -180.0),
    LatLng(85.0, 180.0),
    LatLng(-85.0, 180.0),
    LatLng(-85.0, -180.0),
  ];

  LatLng convertToLatLng(geod.LatLng point) {
    return LatLng(point.latitude, point.longitude);
  }

  Future<void> getCountryBoundaryByIso({
    required String iso,
  }) async {
    showGetCountryBoundaryByIsoCircleIndicator();
    ////////////////////////////////////////
    final failureOrData = await getCountryBoundaryByIsoProvider.call(iso: iso);

    failureOrData.fold(
      (failure) {
        HandlingErrors.networkErrorrHandling(
          failure: failure,
          hideCircleIndicator: hideGetCountryBoundaryByIsoCircleIndicator,
          showServerErrorPage: () {},
          isShowMessage: true,
          isShowNoConnectionMessage: true,
        );
      },
      (data) async {
        countryBoundaryByIso = data;
        ////////////////////////////
        countryBorders = data.country?.boundary?.coordinates
                ?.map(
                  (e) => geod.LatLng(e.lat ?? 0, e.lon ?? 0),
                )
                .toList() ??
            [];
        ///////////////////////////
        if (countryBorders.isNotEmpty) {
          mapBorders = countryBorders.map((p) => convertToLatLng(p)).toList();

          polygons = {
            // Polygon(
            //   polygonId: const PolygonId('mask'),
            //   points: worldRect,
            //   // holes: [mapBorders],
            //   fillColor: Colors.black.withOpacity(0.3),
            //   strokeWidth: 0,
            // ),
            // Polygon(
            //   polygonId: const PolygonId('border'),
            //   points: mapBorders,
            //   fillColor: Colors.transparent,
            //   strokeColor: Colors.red,
            //   consumeTapEvents: true,
            //   strokeWidth: 2,
            // ),
          };
        }
        ////////////////////////////
        mapCurrentLat = data.country?.boundary?.coordinates?.first.lat ?? 0.0;
        mapCurrentLong = data.country?.boundary?.coordinates?.first.lon ?? 0.0;
        /////////////////////////////////////////////////
        hideGetCountryBoundaryByIsoCircleIndicator();
        /////////////////
      },
    );
  }

  ListCountriesFromBoundariesModel? listCountriesFromBoundaries;

  String selectedCountryBoundaryItem = '';
  String selectedCountryBoundaryItemIso = '';

  bool islistCountriesFromBoundariesCircleShown = false;

  void showGetlistCountriesFromBoundariesCircleIndicator() {
    if (islistCountriesFromBoundariesCircleShown == false) {
      islistCountriesFromBoundariesCircleShown = true;
      update([RenderingIds.getCountryBoundaryByIsoId]);
    }
  }

////////////////////////////
  void hideGetlistCountriesFromBoundariesCircleIndicator() {
    if (islistCountriesFromBoundariesCircleShown == true) {
      islistCountriesFromBoundariesCircleShown = false;
      update([RenderingIds.getCountryBoundaryByIsoId]);
    }
  }

  Future<void> getlistCountriesFromBoundaries() async {
    showGetlistCountriesFromBoundariesCircleIndicator();
    ////////////////////////////////////////
    final failureOrData = await getlistCountriesFromBoundariesProvider.call();

    failureOrData.fold(
      (failure) {
        HandlingErrors.networkErrorrHandling(
          failure: failure,
          hideCircleIndicator:
              hideGetlistCountriesFromBoundariesCircleIndicator,
          showServerErrorPage: () {},
          isShowMessage: true,
          isShowNoConnectionMessage: true,
        );
      },
      (data) async {
        listCountriesFromBoundaries = data;
        hideGetlistCountriesFromBoundariesCircleIndicator();
        /////////////////
      },
    );
  }

  ///////////////////
  // for map
  GoogleMapController? mapController;
  Set<Marker> markers = {};
  Set<Marker> oldMarkerToUpdateAddress = {};
  Set<Polyline> polylines = {};
  int markerNewId = 0;
  String polylineNewId = 'polyline0';
  String? seletedMarkerId;

  void resetMapVars() {
    markers = {};
    polylines = {};
    markerNewId = 0;
    oldMarkerToUpdateAddress = {};
    seletedMarkerId = null;

    update([RenderingIds.moveMapMarkerId]);
  }

  void saveOldMarkerToUpdateAddress() {
    oldMarkerToUpdateAddress = {};
    for (var element in markers) {
      oldMarkerToUpdateAddress.add(element);
    }
  }

  void addNewMarker({
    required LatLng position,
    String? id,
    bool isAddNewpolyline = true,
  }) {
    if (countryBorders.isNotEmpty) {
      bool inside = geodesy.isGeoPointInPolygon(
        geod.LatLng(position.latitude, position.longitude),
        countryBorders,
      );
      if (!inside) {
        SnackBarWidgets.showFailureSnackBar(
          title: 'Outside Available Area'.tr,
          message: '',
        );
        return;
      }
    }

    final String markerId = id ?? 'marker${markerNewId++}';
    debugPrint('markerId : $markerId');
    mapCurrentLat = position.latitude;
    mapCurrentLong = position.longitude;
    PrefsFunctions.setLastCoordinate(
        coordinates: [mapCurrentLat.toString(), mapCurrentLong.toString()]);
    markers.add(
      Marker(
        markerId: MarkerId(markerId),
        draggable: true,
        position: position,
        onTap: () {
          seletedMarkerId = markerId;
        },
        onDragEnd: (newPosition) {
          moveMapMarker(markerId: markerId, newPosition: newPosition);
        },
      ),
    );

    if (polylines.isEmpty) {
      polylines.add(
        Polyline(
          polylineId: PolylineId(polylineNewId),
          points: [position],
          color: AppColors.primaryDark,
          width: 4,
        ),
      );
    } else {
      if (isAddNewpolyline) {
        addNewPointToPolylines();
      }
    }

    update([RenderingIds.moveMapMarkerId]);
  }

/////////////////////////////////////////////
  void onMapCreated(GoogleMapController controller) async {
    mapController = controller;
  }

//////////////////////////////////////////////
  void moveMapMarker({
    required String markerId,
    required LatLng newPosition,
  }) {
    if (countryBorders.isNotEmpty) {
      bool inside = geodesy.isGeoPointInPolygon(
        geod.LatLng(newPosition.latitude, newPosition.longitude),
        countryBorders,
      );
      if (!inside) {
        SnackBarWidgets.showFailureSnackBar(
          title: 'Outside Available Area'.tr,
          message: '',
        );
        return;
      }
    }

    markers.removeWhere(
      (element) {
        return element.markerId.value == markerId;
      },
    );

    addNewMarker(position: newPosition, id: markerId);

    debugPrint(
        'new location : ${newPosition.latitude} , ${newPosition.longitude}');

    if (addressData != null) {
      addressData = null;
      update([RenderingIds.getAddressId]);
    }
  }

  void addNewPointToPolylines() {
    Polyline polyline = polylines.toList()[0];

    List<LatLng> polylinePoints = markers
        .map(
          (e) => e.position,
        )
        .toList();

    polylines.remove(polyline);

    polylines.add(
      Polyline(
        polylineId: PolylineId(polylineNewId),
        points: polylinePoints,
        color: AppColors.primaryDark,
        width: 4,
      ),
    );
  }

  //for setting language
  Future<void> changeLanguage(String lang) async {
    if (PrefsFunctions.getLanLocal() == lang) {
      return;
    }
    if (lang == SettingsConstants.ara) {
      await saveLanguage(SettingsConstants.ara);
    } else {
      await saveLanguage(SettingsConstants.ene);
    }
    await Get.updateLocale(Locale(lang));
    update([RenderingIds.changeLangId]);
  }

  Future<void> saveLanguage(String lang) async {
    await PrefsFunctions.setLanLocal(lanLocal: lang);
  }

  int moreDeveloperInfoIndex = 0;

  Future<void> removeAllRequestsInfo() async {
    await PrefsFunctions.deleteAllLocalStorageData(
        key: PrefsKeys.requestsInfoKey);
    update();
  }

  Future<void> removeRequestFromDeveloperInfo(int index) async {
    await PrefsFunctions.deleteLocalStorageData(
      index: index,
      fromJson: RequestInfoModel.fromJson,
      key: PrefsKeys.requestsInfoKey,
    );
    update();
  }
}
