import 'dart:math';
import 'package:flutter/material.dart';
import 'package:geo_address_app/routes/routes.dart';
import 'package:geo_address_app/shared/constants/rendering_ids.dart';
import 'package:geo_address_app/shared/global_functions/prefs.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import '../../controllers/Main/main_controller.dart';
import '../../shared/constants/color_constants.dart';
import '../../shared/helpers/screen_size_utils.dart';
import '../../shared/widgets/app_buttons.dart';
import '../../shared/widgets/custom_drawer.dart';
import '../../shared/widgets/text_widget.dart';

class MapPage extends StatefulWidget {
  const MapPage({super.key});

  @override
  State<MapPage> createState() => _MapPageState();
}

class _MapPageState extends State<MapPage> {
  final MainController mainController = Get.find<MainController>();

  @override
  void initState() {
    mainController.resetMapVars();
    List<String> lastCoordinate = PrefsFunctions.getLastCoordinate();
    mainController.getLastCoordinates(lastCoordinate: lastCoordinate);
    super.initState();
    ///////////////
  }

  void getData() async {
    mainController.resetMapVars();
    await mainController.getCurrentCoordinates(isForMap: true);
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: buildAppBar(),
        drawer: CustomDrawer(),
        body: GetBuilder<MainController>(
          id: RenderingIds.getCurrentCoordinatesId,
          builder: (_) {
            return mainController.isGetCurrentCoordinatesCircleShown
                ? const Center(child: CircularProgressIndicator())
                : Stack(
                    children: [
                      GetBuilder<MainController>(
                        id: RenderingIds.moveMapMarkerId,
                        builder: (_) {
                          return buildMap();
                        },
                      ),
                      Positioned(
                          bottom: 170,
                          right: 10,
                          child: Container(
                            color: Colors.white,
                            width: 40,
                            height: 40,
                            child: InkWell(
                              onTap: () {
                                getData();
                              },
                              child: const Icon(Icons.my_location),
                            ),
                          )),
                      Positioned(
                          bottom: 120,
                          right: 10,
                          child: Container(
                            color: Colors.white,
                            width: 40,
                            height: 40,
                            child: InkWell(
                              onTap: () {
                                mainController.mapController?.animateCamera(
                                    CameraUpdate.newLatLngZoom(
                                        LatLng(mainController.mapCurrentLat,
                                            mainController.mapCurrentLong),
                                        16));
                              },
                              child: const Icon(Icons.location_on),
                            ),
                          )),
                      ///////////////
                      Align(
                        alignment: Alignment.bottomCenter,
                        child: GetBuilder<MainController>(
                          id: RenderingIds.getAddressId,
                          builder: (_) {
                            return mainController.isGetAddressCircleShown
                                ? const Padding(
                                    padding: EdgeInsets.only(bottom: 20),
                                    child: CircularProgressIndicator(),
                                  )
                                : Padding(
                                    padding: const EdgeInsets.symmetric(
                                      vertical: 20,
                                      horizontal: 20,
                                    ),
                                    child:
                                        // Responsive.isTablet(context)
                                        //     ? buildTabletButtons()
                                        //     :
                                        buildMobileButtons(context),
                                  );
                          },
                        ),
                      ),
                      ///////////////
                      GetBuilder<MainController>(
                        id: RenderingIds.getAddressId,
                        builder: (_) {
                          return mainController.addressData == null
                              ? const SizedBox()
                              : buildAddressInfo(context);
                        },
                      ),
                    ],
                  );
          },
        ),
      ),
    );
  }

  Widget buildAddressInfo(BuildContext context) {
    return Align(
      alignment: AlignmentDirectional.topStart,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
        child: Container(
          width: 180,
          height: ScreenSizeUtils.getHeightInPercent(context, 37),
          padding: const EdgeInsets.all(4),
          decoration: BoxDecoration(
            color: const Color.fromARGB(255, 70, 6, 1).withOpacity(0.5),
            borderRadius: const BorderRadius.all(Radius.circular(20)),
          ),
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                TextWidget(
                  text: 'Coordinate Address'.tr,
                  color: AppColors.white,
                  fontSize: 17,
                  fontWeight: FontWeight.bold,
                  textAlign: TextAlign.center,
                  minFontSize: 8,
                  maxline: 1,
                  height: 2,
                ),
                ///////////
                SizedBox(
                  height: ScreenSizeUtils.getHeightInPercent(context, 2),
                ),
                ///////////
                buildAddressItem(
                  title: 'Country'.tr,
                  value: mainController.addressData!.country,
                ),
                ////////
                SizedBox(
                  height: ScreenSizeUtils.getHeightInPercent(context, 1),
                ),
                ///////////
                buildAddressItem(
                  title: 'Province'.tr,
                  value: mainController.addressData!.province,
                ),
                ////////
                SizedBox(
                  height: ScreenSizeUtils.getHeightInPercent(context, 1),
                ),
                ///////////
                buildAddressItem(
                  title: 'City'.tr,
                  value: mainController.addressData!.city!,
                ),
                ////////
                SizedBox(
                  height: ScreenSizeUtils.getHeightInPercent(context, 1),
                ),
                ///////////
                buildAddressItem(
                  title: 'Town'.tr,
                  value: mainController.addressData!.town!,
                ),
                ////////
                SizedBox(
                  height: ScreenSizeUtils.getHeightInPercent(context, 1),
                ),
                ///////////
                buildAddressItem(
                  title: 'Street'.tr,
                  value: mainController.addressData!.street!,
                ),
                ////////
                SizedBox(
                  height: ScreenSizeUtils.getHeightInPercent(context, 1),
                ),
                ///////////
                buildAddressItem(
                  title: 'Building'.tr,
                  value: mainController.addressData!.building!,
                ),
                ////////
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget buildAddressItem({
    required String title,
    required String value,
  }) {
    return Row(
      children: [
        Expanded(
          child: TextWidget(
            text: title,
            color: Colors.white,
            fontSize: 14,
            fontWeight: FontWeight.normal,
            textAlign: TextAlign.center,
            minFontSize: 8,
            maxline: 1,
            height: 2,
          ),
        ),
        //////////////
        const SizedBox(
          width: 2,
        ),
        //////////////
        Expanded(
          child: TextWidget(
            text: value,
            color: Colors.limeAccent,
            fontSize: 14,
            fontWeight: FontWeight.normal,
            textAlign: TextAlign.center,
            minFontSize: 8,
            maxline: 1,
            height: 2,
          ),
        ),
      ],
    );
  }

  List<Widget> getButtons(bool isWidth) {
    return [
      Expanded(
        flex: isWidth ? 1 : 0,
        child: AppButton.normalButton(
          backgroundColor: AppColors.primaryDark,
          title: 'Add Address'.tr,
          height: 50,
          width: ScreenSizeUtils.getWidthInPercent(context, 60),
          onPress: () {
            if (mainController.markers.isNotEmpty) {
              mainController.isFromMapPage = true;
              ////////////////////
              Get.toNamed(
                Routes.addAddressPage,
              );
            }
          },
        ),
      ),
      //////////
      // isWidth
      //     ? const SizedBox(
      //         width: 10,
      //       )
      //     : const SizedBox(
      //         height: 10,
      //       ),
      // //////////////////
      // Expanded(
      //   flex: isWidth ? 1 : 0,
      //   child: AppButton.normalButton(
      //     backgroundColor: AppColors.blackDark,
      //     title: 'Get Address'.tr,
      //     height: 50,
      //     width: ScreenSizeUtils.getWidthInPercent(context, 70),
      //     onPress: () async {
      //       if (mainController.seletedMarkerId == null) {
      //         SnackBarWidgets.showFailureSnackBar(
      //           title: 'You should select marker'.tr,
      //           message: '',
      //         );
      //       } else {
      //         LatLng point = mainController.markers
      //             .toList()
      //             .firstWhere(
      //               (element) =>
      //                   mainController.seletedMarkerId ==
      //                   element.markerId.value,
      //             )
      //             .position;

      //         debugPrint('polylines ////');

      //         debugPrint(mainController.polylines
      //             .toList()[0]
      //             .points
      //             .toList()
      //             .toString());

      //         debugPrint('markers ////');

      //         debugPrint(mainController.markers
      //             .map(
      //               (e) => e.position,
      //             )
      //             .toList()
      //             .toString());
      //         ///////////////////////////////
      //         CoordinatesModel coordinates = CoordinatesModel(
      //           lat: point.latitude,
      //           lon: point.longitude,
      //         );
      //         ///////////////////////
      //         await mainController.getAddressByCoordinates(
      //           coordinates: coordinates,
      //         );
      //       }
      //     },
      //   ),
      // ),
    ];
  }

  Widget buildMobileButtons(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.end,
      children: getButtons(false),
    );
  }

  Widget buildTabletButtons() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: getButtons(true),
    );
  }

  AppBar buildAppBar() {
    return AppBar(
      title: TextWidget(
        text: 'Map'.tr,
        color: AppColors.blackDark,
        fontSize: 18,
        fontWeight: FontWeight.bold,
        textAlign: TextAlign.start,
      ),
      elevation: 6,
    );
  }

  double _degreesToRadians(double degrees) {
    return degrees * pi / 180;
  }

  /// Calculate the distance between two coordinates using the Haversine formula
  double _calculateDistance(
      double lat1, double lon1, double lat2, double lon2) {
    const double R = 6371000; // Radius of Earth in meters
    double dLat = _degreesToRadians(lat2 - lat1);
    double dLon = _degreesToRadians(lon2 - lon1);

    double a = sin(dLat / 2) * sin(dLat / 2) +
        cos(_degreesToRadians(lat1)) *
            cos(_degreesToRadians(lat2)) *
            sin(dLon / 2) *
            sin(dLon / 2);

    double c = 2 * atan2(sqrt(a), sqrt(1 - a));

    return R * c; // Distance in meters
  }

  //////////////////////////
  Widget buildMap() {
    return GoogleMap(
      onMapCreated: mainController.onMapCreated,
      mapType: MapType.hybrid,
      initialCameraPosition: CameraPosition(
        target: LatLng(
          mainController.mapCurrentLat,
          mainController.mapCurrentLong,
        ),
        zoom: 12,
      ),
      zoomControlsEnabled: true,
      zoomGesturesEnabled: true,
      markers: mainController.markers,
      polylines: mainController.polylines,
      onTap: (argument) {
        debugPrint(argument.toString());
        if (mainController.seletedMarkerId != null) {
          mainController.moveMapMarker(
            markerId: mainController.seletedMarkerId!,
            newPosition: argument,
          );
        }
      },
      onLongPress: (argument) {
        debugPrint('onLongPress');
        debugPrint(argument.toString());

        // Check if the position already exists
        bool exists =
            mainController.markers.any((marker) => marker.position == argument);

        if (exists) {
          debugPrint("Marker already exists at this position!");
          return;
        }

        // Check if position is too close to any existing marker
        for (var marker in mainController.markers) {
          double distance = _calculateDistance(
            argument.latitude,
            argument.longitude,
            marker.position.latitude,
            marker.position.longitude,
          );

          double minDistanceThreshold = 50.0;

          if (distance < minDistanceThreshold) {
            debugPrint("Too close to another marker!");
            return;
          }
        }

        debugPrint("Added //////////////////");

        mainController.addNewMarker(position: argument, id: null);
      },
    );
  }
}
