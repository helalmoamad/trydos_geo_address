import 'package:flutter/material.dart';
import 'package:geo_address_app/routes/routes.dart';
import 'package:geo_address_app/shared/widgets/custom_text_field.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import '../../controllers/Main/main_controller.dart';
import '../../models/store_geo_address.dart';
import '../../shared/constants/color_constants.dart';
import '../../shared/constants/rendering_ids.dart';
import '../../shared/helpers/responsive.dart';
import '../../shared/helpers/screen_size_utils.dart';
import '../../shared/widgets/app_buttons.dart';
import '../../shared/widgets/text_widget.dart';

class AddAddressPage extends StatelessWidget {
  final MainController mainController = Get.find<MainController>();
  final GlobalKey<FormState> formKey = GlobalKey();
  final TextEditingController countryEnKey = TextEditingController();
  final TextEditingController countryArKey = TextEditingController();
  final TextEditingController cityEnKey = TextEditingController();
  final TextEditingController cityArKey = TextEditingController();
  final TextEditingController regionEnKey = TextEditingController();
  final TextEditingController regionArKey = TextEditingController();
  final TextEditingController neighborhoodEnKey = TextEditingController();
  final TextEditingController neighborhoodArKey = TextEditingController();
  final TextEditingController streetEnKey = TextEditingController();
  final TextEditingController streetArKey = TextEditingController();
  final TextEditingController buildingEnKey = TextEditingController();
  final TextEditingController buildingArKey = TextEditingController();
  AddAddressPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: buildAppBar(),
        body: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.symmetric(
                vertical: 10,
                horizontal: Responsive.isTablet(context)
                    ? ScreenSizeUtils.getWidthInPercent(context, 25)
                    : 20),
            child: Form(
              key: formKey,
              child: Column(
                children: [
                  /////////////////
                  SizedBox(
                    height: ScreenSizeUtils.getHeightInPercent(context, 3),
                  ),
                  /////////////////
                  CustomTextField(
                    controller: countryEnKey,
                    textInputType: TextInputType.text,
                    contentPadding: 10,
                    hintText: '',
                    labelText: 'Country In English'.tr,
                    validator: (value) {
                      if (value!.isEmpty) {
                        return 'This field is required'.tr;
                      }
                      return null;
                    },
                  ),
                  /////////////////
                  SizedBox(
                    height: ScreenSizeUtils.getHeightInPercent(context, 3),
                  ),
                  /////////////////
                  CustomTextField(
                    controller: countryArKey,
                    textInputType: TextInputType.text,
                    contentPadding: 10,
                    hintText: '',
                    labelText: 'Country In Arabic'.tr,
                    validator: (value) {
                      if (value!.isEmpty) {
                        return 'This field is required'.tr;
                      }
                      return null;
                    },
                  ),
                  /////////////////
                  SizedBox(
                    height: ScreenSizeUtils.getHeightInPercent(context, 3),
                  ),
                  /////////////////
                  CustomTextField(
                    controller: cityEnKey,
                    textInputType: TextInputType.text,
                    contentPadding: 10,
                    hintText: '',
                    labelText: 'City In English'.tr,
                    validator: (value) {
                      if (value!.isEmpty) {
                        return 'This field is required'.tr;
                      }
                      return null;
                    },
                  ),
                  /////////////////
                  SizedBox(
                    height: ScreenSizeUtils.getHeightInPercent(context, 3),
                  ),
                  /////////////////
                  CustomTextField(
                    controller: cityArKey,
                    textInputType: TextInputType.text,
                    contentPadding: 10,
                    hintText: '',
                    labelText: 'City In Arabic'.tr,
                    validator: (value) {
                      if (value!.isEmpty) {
                        return 'This field is required'.tr;
                      }
                      return null;
                    },
                  ),
                  /////////////////
                  SizedBox(
                    height: ScreenSizeUtils.getHeightInPercent(context, 3),
                  ),
                  /////////////////
                  CustomTextField(
                    controller: regionEnKey,
                    textInputType: TextInputType.text,
                    contentPadding: 10,
                    hintText: '',
                    labelText: 'Region In English'.tr,
                    validator: (value) {
                      if (value!.isEmpty) {
                        return 'This field is required'.tr;
                      }
                      return null;
                    },
                  ),
                  /////////////////
                  SizedBox(
                    height: ScreenSizeUtils.getHeightInPercent(context, 3),
                  ),
                  /////////////////
                  CustomTextField(
                    controller: regionArKey,
                    textInputType: TextInputType.text,
                    contentPadding: 10,
                    hintText: '',
                    labelText: 'Region In Arabic'.tr,
                    validator: (value) {
                      if (value!.isEmpty) {
                        return 'This field is required'.tr;
                      }
                      return null;
                    },
                  ),
                  /////////////////
                  SizedBox(
                    height: ScreenSizeUtils.getHeightInPercent(context, 3),
                  ),
                  /////////////////
                  CustomTextField(
                    controller: neighborhoodEnKey,
                    textInputType: TextInputType.text,
                    contentPadding: 10,
                    hintText: '',
                    labelText: 'Neighborhood In Engilsh'.tr,
                    validator: (value) {
                      if (value!.isEmpty) {
                        return 'This field is required'.tr;
                      }
                      return null;
                    },
                  ),
                  /////////////////
                  SizedBox(
                    height: ScreenSizeUtils.getHeightInPercent(context, 3),
                  ),
                  /////////////////
                  CustomTextField(
                    controller: neighborhoodArKey,
                    textInputType: TextInputType.text,
                    contentPadding: 10,
                    hintText: '',
                    labelText: 'Neighborhood In Arabic'.tr,
                    validator: (value) {
                      if (value!.isEmpty) {
                        return 'This field is required'.tr;
                      }
                      return null;
                    },
                  ),
                  /////////////////
                  SizedBox(
                    height: ScreenSizeUtils.getHeightInPercent(context, 3),
                  ),
                  /////////////////
                  CustomTextField(
                    controller: streetEnKey,
                    textInputType: TextInputType.text,
                    contentPadding: 10,
                    hintText: '',
                    labelText: 'Street In English'.tr,
                    validator: (value) {
                      // if (value!.isEmpty) {
                      //   return 'This field is required'.tr;
                      // }
                      return null;
                    },
                  ),
                  /////////////////
                  SizedBox(
                    height: ScreenSizeUtils.getHeightInPercent(context, 3),
                  ),
                  /////////////////
                  CustomTextField(
                    controller: streetArKey,
                    textInputType: TextInputType.text,
                    contentPadding: 10,
                    hintText: '',
                    labelText: 'Street In Arabic'.tr,
                    validator: (value) {
                      // if (value!.isEmpty) {
                      //   return 'This field is required'.tr;
                      // }
                      return null;
                    },
                  ),
                  /////////////////
                  SizedBox(
                    height: ScreenSizeUtils.getHeightInPercent(context, 3),
                  ),
                  /////////////////
                  CustomTextField(
                    controller: buildingEnKey,
                    textInputType: TextInputType.text,
                    contentPadding: 10,
                    hintText: '',
                    labelText: 'Building In English'.tr,
                    validator: (value) {
                      // if (value!.isEmpty) {
                      //   return 'This field is required'.tr;
                      // }
                      return null;
                    },
                  ),
                  /////////////////
                  SizedBox(
                    height: ScreenSizeUtils.getHeightInPercent(context, 3),
                  ),
                  /////////////////
                  CustomTextField(
                    controller: buildingArKey,
                    textInputType: TextInputType.text,
                    contentPadding: 10,
                    hintText: '',
                    labelText: 'Building In Arabic'.tr,
                    validator: (value) {
                      // if (value!.isEmpty) {
                      //   return 'This field is required'.tr;
                      // }
                      return null;
                    },
                  ),
                  /////////////////
                  SizedBox(
                    height: ScreenSizeUtils.getHeightInPercent(context, 7),
                  ),
                  /////////////////
                  GetBuilder<MainController>(
                    id: RenderingIds.saveAddressId,
                    builder: (_) {
                      return mainController.isSaveAddressCircleShown
                          ? const Center(child: CircularProgressIndicator())
                          : AppButton.normalButton(
                              backgroundColor: AppColors.primaryDark,
                              title: 'Send Address'.tr,
                              height: 60,
                              onPress: () async {
                                if (formKey.currentState!.validate()) {
                                  if (mainController.isMultiCoordinates) {
                                    debugPrint(
                                        'Number of Coordinates : ${mainController.multiCoordinatesData.length}');
                                    List<CoordinateModel> coordinates = [];
                                    ////////////////////////////
                                    for (Position p in mainController
                                        .multiCoordinatesData) {
                                      coordinates.add(
                                        CoordinateModel(
                                            latitude: p.latitude,
                                            longitude: p.longitude),
                                      );
                                    }
                                    ////////////////////////////
                                    StoreGeoModel addressData = StoreGeoModel(
                                      country: countryEnKey.text,
                                      city: cityEnKey.text,
                                      region: regionEnKey.text,
                                      neighborhood: neighborhoodEnKey.text,
                                      street: streetEnKey.text,
                                      building: buildingEnKey.text,
                                      countryAr: countryArKey.text,
                                      cityAr: cityArKey.text,
                                      regionAr: regionArKey.text,
                                      neighborhoodAr: neighborhoodArKey.text,
                                      streetAr: streetArKey.text,
                                      buildingAr: buildingArKey.text,
                                      coordinates: coordinates,
                                    );
                                    ///////////////
                                    await mainController.storeCoordinates(
                                      address: addressData,
                                    );
                                  } else {
                                    bool check =
                                        Get.previousRoute == Routes.mapPage;

                                    StoreGeoModel addressData = StoreGeoModel(
                                      country: countryEnKey.text,
                                      city: cityEnKey.text,
                                      region: regionEnKey.text,
                                      neighborhood: neighborhoodEnKey.text,
                                      street: streetEnKey.text,
                                      building: buildingEnKey.text,
                                      countryAr: countryArKey.text,
                                      cityAr: cityArKey.text,
                                      regionAr: regionArKey.text,
                                      neighborhoodAr: neighborhoodArKey.text,
                                      streetAr: streetArKey.text,
                                      buildingAr: buildingArKey.text,
                                      coordinates: [
                                        CoordinateModel(
                                          latitude: check
                                              ? mainController.mapCurrentLat
                                              : mainController
                                                  .coordinatesData!.latitude,
                                          longitude: check
                                              ? mainController.mapCurrentLong
                                              : mainController
                                                  .coordinatesData!.longitude,
                                        )
                                      ],
                                    );
                                    ///////////////
                                    await mainController.storeCoordinates(
                                      address: addressData,
                                    );
                                  }
                                }
                              },
                            );
                    },
                  ),
                  /////////////////
                  SizedBox(
                    height: ScreenSizeUtils.getHeightInPercent(context, 5),
                  ),
                  /////////////////
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  AppBar buildAppBar() {
    return AppBar(
      title: TextWidget(
        text: 'Send Address Info'.tr,
        color: AppColors.blackDark,
        fontSize: 18,
        fontWeight: FontWeight.bold,
        textAlign: TextAlign.start,
      ),
      elevation: 6,
    );
  }
}
