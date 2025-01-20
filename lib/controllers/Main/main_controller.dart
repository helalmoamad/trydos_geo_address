import 'dart:async';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';
import 'package:geo_address_app/routes/routes.dart';
import 'package:geo_address_app/shared/global_functions/global_functions.dart';
import 'package:geo_address_app/shared/network_info/network_info.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:latlong2/latlong.dart';
import '../../shared/constants/failure_messages.dart';
import '../../shared/constants/rendering_ids.dart';
import '../../shared/constants/settings_constants.dart';
import '../../shared/constants/success_messages.dart';
import '../../shared/global_functions/prefs.dart';
import '../../shared/widgets/snackbar_widgets.dart';

class MainController extends GetxController {
  bool isGetCurrentCoordinatesCircleShown = false;
  bool isGetMultiCoordinatesCircleShown = false;
  bool isSaveAddressCircleShown = false;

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
  }

  ////////////////////////////////////////////////////
  // Future<void> saveAddressToFirestore({
  //   required Position coordinate,
  //   required Map<String, dynamic> address,
  // }) async {
  //   try {
  //     showSaveAddressCircleIndicator();
  //     ///////////////////////////////
  //     final collectionRef =
  //         FirebaseFirestore.instance.collection('geo_coordinates');

  //     // Query to check if the latitude and longitude already exist
  //     final querySnapshot = await collectionRef
  //         .where('latitude', isEqualTo: coordinate.latitude)
  //         .where('longitude', isEqualTo: coordinate.longitude)
  //         .get();

  //     if (querySnapshot.docs.isNotEmpty) {
  //       debugPrint('Coordinates already exist.');
  //       hideSaveAddressCircleIndicator();
  //       ///////////////////////////////////////////
  //       SnackBarWidgets.showFailureSnackBar(
  //         title: 'Coordinates already exist.'.tr,
  //         message: '',
  //       );
  //       return;
  //     }

  //     // Save the new address if coordinates are not found
  //     final docRef = collectionRef.doc();

  //     await docRef.set(
  //       {
  //         'latitude': coordinate.latitude,
  //         'longitude': coordinate.longitude,
  //         'address': address,
  //         'timestamp': FieldValue.serverTimestamp(),
  //       },
  //     ).then(
  //       (value) {
  //         hideSaveAddressCircleIndicator();
  //         Get.back();
  //         SnackBarWidgets.showSuccessSnackBar(
  //           title: 'Address saved successfully!'.tr,
  //           message: '',
  //         );
  //       },
  //     );
  //   } catch (e) {
  //     debugPrint('/////// error W: $e  ///////');
  //     hideSaveAddressCircleIndicator();
  //     SnackBarWidgets.showFailureSnackBar(
  //       title: 'Error saving address.'.tr,
  //       message: '',
  //     );
  //   }
  // }

  ////////////////////////////////////////////////////
  // Future<void> saveMultiAddressToFirestore({
  //   required Map<String, dynamic> address,
  // }) async {
  //   showSaveAddressCircleIndicator();
  //   ///////////////////////////////
  //   final collectionRef =
  //       FirebaseFirestore.instance.collection('geo_coordinates');

  //   bool hasError = false;

  //   for (Position position in multiCoordinatesData) {
  //     // Query to check if the latitude and longitude already exist
  //     final querySnapshot = await collectionRef
  //         .where('latitude', isEqualTo: position.latitude)
  //         .where('longitude', isEqualTo: position.longitude)
  //         .get();

  //     if (querySnapshot.docs.isNotEmpty) {
  //       debugPrint('Coordinates already exist.');
  //       continue;
  //     } else {
  //       // Save the new address if coordinates are not found
  //       final docRef = collectionRef.doc();

  //       await docRef.set(
  //         {
  //           'latitude': position.latitude,
  //           'longitude': position.longitude,
  //           'address': address,
  //           'timestamp': FieldValue.serverTimestamp(),
  //         },
  //       ).catchError(
  //         (e) {
  //           debugPrint('/////// error W: $e  ///////');
  //           hasError = true;
  //         },
  //       );
  //     }
  //   }
  //   hideSaveAddressCircleIndicator();
  //   if (hasError) {
  //     SnackBarWidgets.showFailureSnackBar(
  //       title: 'Error saving address.'.tr,
  //       message: '',
  //     );
  //   } else {
  //     multiCoordinatesData.clear();
  //     Get.back();
  //     SnackBarWidgets.showSuccessSnackBar(
  //       title: 'Address saved successfully!'.tr,
  //       message: '',
  //     );
  //   }
  // }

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
