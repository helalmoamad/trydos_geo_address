import 'package:flutter/material.dart';
import 'package:geo_address_app/models/geo_coordinates_model.dart';
import 'package:geo_address_app/shared/widgets/custom_text_field.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import '../../controllers/Main/main_controller.dart';
import '../../shared/constants/color_constants.dart';
import '../../shared/constants/rendering_ids.dart';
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
            padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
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
                                        'Number of positions : ${mainController.multiCoordinatesData.length}');
                                    AddressModel addressData = AddressModel(
                                      country: LocaleAddressModel(
                                          en: countryEnKey.text,
                                          ar: countryArKey.text),
                                      city: LocaleAddressModel(
                                          en: cityEnKey.text,
                                          ar: cityArKey.text),
                                      region: LocaleAddressModel(
                                          en: regionEnKey.text,
                                          ar: regionArKey.text),
                                      neighborhood: LocaleAddressModel(
                                          en: neighborhoodEnKey.text,
                                          ar: neighborhoodArKey.text),
                                      street: LocaleAddressModel(
                                          en: streetEnKey.text,
                                          ar: streetArKey.text),
                                      building: LocaleAddressModel(
                                          en: buildingEnKey.text,
                                          ar: buildingArKey.text),
                                    );
                                    ///////////////
                                    // await mainController
                                    //     .saveMultiAddressToFirestore(
                                    //   address: addressData.toJson(),
                                    // );
                                  } else {
                                    AddressModel addressData = AddressModel(
                                      country: LocaleAddressModel(
                                          en: countryEnKey.text,
                                          ar: countryArKey.text),
                                      city: LocaleAddressModel(
                                          en: cityEnKey.text,
                                          ar: cityArKey.text),
                                      region: LocaleAddressModel(
                                          en: regionEnKey.text,
                                          ar: regionArKey.text),
                                      neighborhood: LocaleAddressModel(
                                          en: neighborhoodEnKey.text,
                                          ar: neighborhoodArKey.text),
                                      street: LocaleAddressModel(
                                          en: streetEnKey.text,
                                          ar: streetArKey.text),
                                      building: LocaleAddressModel(
                                          en: buildingEnKey.text,
                                          ar: buildingArKey.text),
                                    );
                                    ///////////////
                                    // await mainController.saveAddressToFirestore(
                                    //   coordinate:
                                    //       mainController.coordinatesData!,
                                    //   address: addressData.toJson(),
                                    // );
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
