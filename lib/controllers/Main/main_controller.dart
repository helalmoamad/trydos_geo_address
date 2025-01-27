import 'dart:async';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';
import 'package:geo_address_app/routes/routes.dart';
import 'package:geo_address_app/shared/global_functions/global_functions.dart';
import 'package:geo_address_app/shared/network_info/network_info.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:latlong2/latlong.dart';
import '../../models/address_model.dart';
import '../../models/store_geo_address.dart';
import '../../providers/Address_list_providers/get_countries_list_provider.dart';
import '../../providers/Address_list_providers/get_provinces_list_provider.dart';
import '../../providers/Geo_address_providers/get_address_by_coordinates_provider.dart';
import '../../providers/Geo_address_providers/store_coordinates_provider.dart';
import '../../shared/constants/failure_messages.dart';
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

  late StoreCoordinatesProvider storeCoordinatesProvider =
      Get.find<StoreCoordinatesProvider>();
  late GetAddressByCoordinatesProvider getAddressByCoordinatesProvider =
      Get.find<GetAddressByCoordinatesProvider>();
  late GetCountriesListProvider getCountriesListProvider =
      Get.find<GetCountriesListProvider>();
  late GetProvincesListProvider getProvincesListProvider =
      Get.find<GetProvincesListProvider>();

  Position? coordinatesData;
  List<Position> multiCoordinatesData = [];

  double mapCurrentLat = 0.0;
  double mapCurrentLong = 0.0;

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
              } else {
                coordinatesData = position;
              }

              debugPrint(position.toString());
              hideGetCurrentCoordinatesCircleIndicator();
              ////////////
              isMultiCoordinates = false;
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
    Get.toNamed(Routes.addAddressPage);
  }

  void moveMapMarker({required LatLng point}) {
    mapCurrentLat = point.latitude;
    mapCurrentLong = point.longitude;
    debugPrint('new location : ${point.latitude} , ${point.longitude}');
    update([RenderingIds.moveMapMarkerId]);
    if (addressData != null) {
      addressData = null;
      update([RenderingIds.getAddressId]);
    }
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

  String selectedCountryEnItem = '';
  String selectedCountryArItem = '';

  void onChangeCountry({required int index}) async {
    selectedCountryEnItem = countriesEnList[index];
    selectedCountryArItem = countriesArList[index];

    selectedProvinceEnItem = '';
    selectedProvinceArItem = '';
    provinceEnList = [''];
    provinceArList = [''];

    Future.wait([
      getProvinceList(isEn: true, country: selectedCountryEnItem),
      getProvinceList(isEn: false, country: selectedCountryArItem),
    ]);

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
        if (isEn) {
          countriesEnList = data.data;
          countriesEnList.insert(0, '');
          selectedCountryEnItem = countriesEnList[0];
        } else {
          countriesArList = data.data;
          countriesArList.insert(0, '');
          selectedCountryArItem = countriesArList[0];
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
          provinceEnList = data.data;
          provinceEnList.insert(0, '');
          selectedProvinceEnItem = provinceEnList[0];
        } else {
          provinceArList = data.data;
          provinceArList.insert(0, '');
          selectedProvinceArItem = provinceArList[0];
        }

        isEn
            ? hideGetProvinceCircleIndicator()
            : hideGetProvinceArCircleIndicator();
        /////////////////
      },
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
}
