import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:geo_address_app/routes/routes.dart';
import 'package:geo_address_app/shared/constants/rendering_ids.dart';
import 'package:get/get.dart';
import 'package:latlong2/latlong.dart';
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
    super.initState();
    /////////////////////////
    mainController.getCurrentCoordinates(isForMap: true);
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
                    alignment: Alignment.bottomCenter,
                    children: [
                      GetBuilder<MainController>(
                        id: RenderingIds.moveMapMarkerId,
                        builder: (_) {
                          return buildMap();
                        },
                      ),
                      ///////////////
                      Padding(
                        padding: const EdgeInsets.only(
                          bottom: 20,
                        ),
                        child: AppButton.normalButton(
                          backgroundColor: AppColors.primaryDark,
                          title: 'Add Address'.tr,
                          height: 60,
                          width: ScreenSizeUtils.getWidthInPercent(context, 70),
                          onPress: () {
                            Get.toNamed(
                              Routes.addAddressPage,
                            );
                          },
                        ),
                      ),
                    ],
                  );
          },
        ),
      ),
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

  //////////////////////////
  Widget buildMap() {
    return FlutterMap(
      options: MapOptions(
        initialCenter: LatLng(
          mainController.mapCurrentLat,
          mainController.mapCurrentLong,
        ),
        initialZoom: 7,
        maxZoom: 20,
        minZoom: 3,
        onTap: (tapPosition, point) {
          mainController.moveMapMarker(point: point);
        },
      ),
      children: [
        TileLayer(
          urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
          userAgentPackageName: 'com.example.app',
        ),
        MarkerLayer(
          markers: [
            Marker(
              point: LatLng(
                mainController.mapCurrentLat,
                mainController.mapCurrentLong,
              ),
              width: 100,
              height: 100,
              child: const Icon(
                Icons.location_on,
                color: AppColors.primaryDark,
              ),
            ),
            ///////
          ],
        ),
      ],
    );
  }
}
