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
import '../../shared/widgets/app_dialogs.dart';
import '../../shared/widgets/custom_dropdown_button.dart';
import '../../shared/widgets/text_widget.dart';

class AddAddressPage extends StatefulWidget {
  const AddAddressPage({super.key});

  @override
  State<AddAddressPage> createState() => _AddAddressPageState();
}

class _AddAddressPageState extends State<AddAddressPage> {
  final MainController mainController = Get.find<MainController>();

  final GlobalKey<FormState> formKey = GlobalKey();

  final TextEditingController countryEnKey = TextEditingController();

  final TextEditingController countryArKey = TextEditingController();

  final TextEditingController cityEnKey = TextEditingController();

  final TextEditingController cityArKey = TextEditingController();

  final TextEditingController provinceEnKey = TextEditingController();

  final TextEditingController provinceArKey = TextEditingController();

  final TextEditingController townEnKey = TextEditingController();

  final TextEditingController townArKey = TextEditingController();

  final TextEditingController streetEnKey = TextEditingController();

  final TextEditingController streetArKey = TextEditingController();

  final TextEditingController buildingEnKey = TextEditingController();

  final TextEditingController buildingArKey = TextEditingController();

  @override
  void initState() {
    super.initState();
    ////////////////////////
    getCountriesData();
  }

  void getCountriesData() async {
    Future.wait([
      mainController.getCountriesList(isEn: true),
      mainController.getCountriesList(isEn: false),
    ]);
  }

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
            child: GetBuilder<MainController>(
              id: RenderingIds.addressListId,
              builder: (_) {
                return Form(
                  key: formKey,
                  child: Column(
                    children: [
                      /////////////////
                      SizedBox(
                        height: ScreenSizeUtils.getHeightInPercent(context, 3),
                      ),
                      /////////////////
                      mainController.isGetCountriesEnListCircleShown
                          ? const Center(child: CircularProgressIndicator())
                          : CustomDropDownButton(
                              validator: (value) {
                                if (value!.isEmpty) {
                                  return 'This field is required'.tr;
                                }
                                return null;
                              },
                              lable: 'Country In English'.tr,
                              onChanged: (val) {
                                int index = mainController.countriesEnList
                                    .indexOf(val ?? '');
                                mainController.onChangeCountry(index: index);
                              },
                              suffixIcon: Icons.add_circle,
                              onTapSuffixIcon: () {
                                AppDialogs.showAppDialogWidget(
                                  context: context,
                                  title: '',
                                  hideTitle: true,
                                  actions: [
                                    buildAddAddressDialogActions(
                                      context: context,
                                      enController: countryEnKey,
                                      arController: countryArKey,
                                      hintArText: 'Country In Arabic'.tr,
                                      hintEnText: 'Country In English'.tr,
                                      title: 'Country'.tr,
                                      onAdd: () {},
                                    ),
                                  ],
                                );
                              },
                              items: mainController.countriesEnList,
                              selectedItem:
                                  mainController.selectedCountryEnItem,
                            ),
                      /////////////////
                      SizedBox(
                        height: ScreenSizeUtils.getHeightInPercent(context, 3),
                      ),
                      /////////////////
                      mainController.isGetCountriesArListCircleShown
                          ? const Center(child: CircularProgressIndicator())
                          : CustomDropDownButton(
                              validator: (value) {
                                if (value!.isEmpty) {
                                  return 'This field is required'.tr;
                                }
                                return null;
                              },
                              lable: 'Country In Arabic'.tr,
                              onChanged: (val) {
                                int index = mainController.countriesArList
                                    .indexOf(val ?? '');
                                mainController.onChangeCountry(index: index);
                              },
                              suffixIcon: Icons.add_circle,
                              onTapSuffixIcon: () {
                                AppDialogs.showAppDialogWidget(
                                  context: context,
                                  title: '',
                                  hideTitle: true,
                                  actions: [
                                    buildAddAddressDialogActions(
                                      context: context,
                                      enController: countryEnKey,
                                      arController: countryArKey,
                                      hintArText: 'Country In Arabic'.tr,
                                      hintEnText: 'Country In English'.tr,
                                      title: 'Country'.tr,
                                      onAdd: () {},
                                    ),
                                  ],
                                );
                              },
                              items: mainController.countriesArList,
                              selectedItem:
                                  mainController.selectedCountryArItem,
                            ),
                      /////////////////
                      SizedBox(
                        height: ScreenSizeUtils.getHeightInPercent(context, 3),
                      ),
                      /////////////////
                      (mainController.selectedCountryEnItem == '' ||
                              mainController.selectedCountryArItem == '')
                          ? const SizedBox()
                          : mainController.isGetProvinceEnListCircleShown
                              ? const Center(child: CircularProgressIndicator())
                              : CustomDropDownButton(
                                  validator: (value) {
                                    if (value!.isEmpty) {
                                      return 'This field is required'.tr;
                                    }
                                    return null;
                                  },
                                  lable: 'Province In English'.tr,
                                  onChanged: (val) {},
                                  suffixIcon: Icons.add_circle,
                                  onTapSuffixIcon: () {
                                    AppDialogs.showAppDialogWidget(
                                      context: context,
                                      title: '',
                                      hideTitle: true,
                                      actions: [
                                        buildAddAddressDialogActions(
                                          context: context,
                                          enController: provinceEnKey,
                                          arController: provinceArKey,
                                          hintEnText: 'Province In English'.tr,
                                          hintArText: 'Province In Arabic'.tr,
                                          title: 'Province'.tr,
                                          onAdd: () {},
                                        ),
                                      ],
                                    );
                                  },
                                  items: mainController.provinceEnList,
                                  selectedItem:
                                      mainController.selectedProvinceEnItem,
                                ),
                      /////////////////
                      SizedBox(
                        height: ScreenSizeUtils.getHeightInPercent(context, 3),
                      ),
                      /////////////////
                      (mainController.selectedCountryEnItem == '' ||
                              mainController.selectedCountryArItem == '')
                          ? const SizedBox()
                          : mainController.isGetProvinceArListCircleShown
                              ? const Center(child: CircularProgressIndicator())
                              : CustomDropDownButton(
                                  validator: (value) {
                                    if (value!.isEmpty) {
                                      return 'This field is required'.tr;
                                    }
                                    return null;
                                  },
                                  lable: 'Province In Arabic'.tr,
                                  onChanged: (val) {},
                                  suffixIcon: Icons.add_circle,
                                  onTapSuffixIcon: () {
                                    AppDialogs.showAppDialogWidget(
                                      context: context,
                                      title: '',
                                      hideTitle: true,
                                      actions: [
                                        buildAddAddressDialogActions(
                                          context: context,
                                          enController: provinceEnKey,
                                          arController: provinceArKey,
                                          hintEnText: 'Province In English'.tr,
                                          hintArText: 'Province In Arabic'.tr,
                                          title: 'Province'.tr,
                                          onAdd: () {},
                                        ),
                                      ],
                                    );
                                  },
                                  items: mainController.provinceArList,
                                  selectedItem:
                                      mainController.selectedProvinceArItem,
                                ),
                      /////////////////
                      // SizedBox(
                      //   height: ScreenSizeUtils.getHeightInPercent(context, 3),
                      // ),
                      // /////////////////
                      // CustomDropDownButton(
                      //   validator: (value) {
                      //     if (value!.isEmpty) {
                      //       return 'This field is required'.tr;
                      //     }
                      //     return null;
                      //   },
                      //   lable: 'City In English'.tr,
                      //   onChanged: (val) {},
                      //   suffixIcon: Icons.add_circle,
                      //   onTapSuffixIcon: () {
                      //     AppDialogs.showAppDialogWidget(
                      //       context: context,
                      //       title: '',
                      //       hideTitle: true,
                      //       actions: [
                      //         buildAddAddressDialogActions(
                      //           context: context,
                      //           enController: cityEnKey,
                      //           title: 'City In English'.tr,
                      //           onAdd: () {},
                      //         ),
                      //       ],
                      //     );
                      //   },
                      //   items: const ['', 'sy', 'ss', 'aa'],
                      //   selectedItem: '',
                      // ),
                      // /////////////////
                      // SizedBox(
                      //   height: ScreenSizeUtils.getHeightInPercent(context, 3),
                      // ),
                      // /////////////////
                      // CustomDropDownButton(
                      //   validator: (value) {
                      //     if (value!.isEmpty) {
                      //       return 'This field is required'.tr;
                      //     }
                      //     return null;
                      //   },
                      //   lable: 'City In Arabic'.tr,
                      //   onChanged: (val) {},
                      //   suffixIcon: Icons.add_circle,
                      //   onTapSuffixIcon: () {
                      //     AppDialogs.showAppDialogWidget(
                      //       context: context,
                      //       title: '',
                      //       hideTitle: true,
                      //       actions: [
                      //         buildAddAddressDialogActions(
                      //           context: context,
                      //           enController: cityArKey,
                      //           title: 'City In Arabic'.tr,
                      //           onAdd: () {},
                      //         ),
                      //       ],
                      //     );
                      //   },
                      //   items: const ['', 'sy', 'ss', 'aa'],
                      //   selectedItem: '',
                      // ),
                      // /////////////////
                      // SizedBox(
                      //   height: ScreenSizeUtils.getHeightInPercent(context, 3),
                      // ),
                      // /////////////////
                      // CustomDropDownButton(
                      //   validator: (value) {
                      //     if (value!.isEmpty) {
                      //       return 'This field is required'.tr;
                      //     }
                      //     return null;
                      //   },
                      //   lable: 'Town In Engilsh'.tr,
                      //   onChanged: (val) {},
                      //   suffixIcon: Icons.add_circle,
                      //   onTapSuffixIcon: () {
                      //     AppDialogs.showAppDialogWidget(
                      //       context: context,
                      //       title: '',
                      //       hideTitle: true,
                      //       actions: [
                      //         buildAddAddressDialogActions(
                      //           context: context,
                      //           enController: townEnKey,
                      //           title: 'Town In Engilsh'.tr,
                      //           onAdd: () {},
                      //         ),
                      //       ],
                      //     );
                      //   },
                      //   items: const ['', 'sy', 'ss', 'aa'],
                      //   selectedItem: '',
                      // ),
                      // /////////////////
                      // SizedBox(
                      //   height: ScreenSizeUtils.getHeightInPercent(context, 3),
                      // ),
                      // /////////////////
                      // CustomDropDownButton(
                      //   validator: (value) {
                      //     if (value!.isEmpty) {
                      //       return 'This field is required'.tr;
                      //     }
                      //     return null;
                      //   },
                      //   lable: 'Town In Arabic'.tr,
                      //   onChanged: (val) {},
                      //   suffixIcon: Icons.add_circle,
                      //   onTapSuffixIcon: () {
                      //     AppDialogs.showAppDialogWidget(
                      //       context: context,
                      //       title: '',
                      //       hideTitle: true,
                      //       actions: [
                      //         buildAddAddressDialogActions(
                      //           context: context,
                      //           enController: townArKey,
                      //           title: 'Town In Arabic'.tr,
                      //           onAdd: () {},
                      //         ),
                      //       ],
                      //     );
                      //   },
                      //   items: const ['', 'sy', 'ss', 'aa'],
                      //   selectedItem: '',
                      // ),
                      // /////////////////
                      // SizedBox(
                      //   height: ScreenSizeUtils.getHeightInPercent(context, 3),
                      // ),
                      // /////////////////
                      // CustomDropDownButton(
                      //   validator: (value) {
                      //     // if (value!.isEmpty) {
                      //     //   return 'This field is required'.tr;
                      //     // }
                      //     return null;
                      //   },
                      //   lable: 'Street In English'.tr,
                      //   onChanged: (val) {},
                      //   suffixIcon: Icons.add_circle,
                      //   onTapSuffixIcon: () {
                      //     AppDialogs.showAppDialogWidget(
                      //       context: context,
                      //       title: '',
                      //       hideTitle: true,
                      //       actions: [
                      //         buildAddAddressDialogActions(
                      //           context: context,
                      //           enController: streetEnKey,
                      //           title: 'Street In English'.tr,
                      //           onAdd: () {},
                      //         ),
                      //       ],
                      //     );
                      //   },
                      //   items: const ['', 'sy', 'ss', 'aa'],
                      //   selectedItem: '',
                      // ),
                      // /////////////////
                      // SizedBox(
                      //   height: ScreenSizeUtils.getHeightInPercent(context, 3),
                      // ),
                      // /////////////////
                      // CustomDropDownButton(
                      //   validator: (value) {
                      //     // if (value!.isEmpty) {
                      //     //   return 'This field is required'.tr;
                      //     // }
                      //     return null;
                      //   },
                      //   lable: 'Street In Arabic'.tr,
                      //   onChanged: (val) {},
                      //   suffixIcon: Icons.add_circle,
                      //   onTapSuffixIcon: () {
                      //     AppDialogs.showAppDialogWidget(
                      //       context: context,
                      //       title: '',
                      //       hideTitle: true,
                      //       actions: [
                      //         buildAddAddressDialogActions(
                      //           context: context,
                      //           enController: streetArKey,
                      //           title: 'Street In Arabic'.tr,
                      //           onAdd: () {},
                      //         ),
                      //       ],
                      //     );
                      //   },
                      //   items: const ['', 'sy', 'ss', 'aa'],
                      //   selectedItem: '',
                      // ),
                      // /////////////////
                      // SizedBox(
                      //   height: ScreenSizeUtils.getHeightInPercent(context, 3),
                      // ),
                      // /////////////////
                      // CustomDropDownButton(
                      //   validator: (value) {
                      //     // if (value!.isEmpty) {
                      //     //   return 'This field is required'.tr;
                      //     // }
                      //     return null;
                      //   },
                      //   lable: 'Building In English'.tr,
                      //   onChanged: (val) {},
                      //   suffixIcon: Icons.add_circle,
                      //   onTapSuffixIcon: () {
                      //     AppDialogs.showAppDialogWidget(
                      //       context: context,
                      //       title: '',
                      //       hideTitle: true,
                      //       actions: [
                      //         buildAddAddressDialogActions(
                      //           context: context,
                      //           enController: buildingEnKey,
                      //           title: 'Building In English'.tr,
                      //           onAdd: () {},
                      //         ),
                      //       ],
                      //     );
                      //   },
                      //   items: const ['', 'sy', 'ss', 'aa'],
                      //   selectedItem: '',
                      // ),
                      // /////////////////
                      // SizedBox(
                      //   height: ScreenSizeUtils.getHeightInPercent(context, 3),
                      // ),
                      // /////////////////
                      // CustomDropDownButton(
                      //   validator: (value) {
                      //     // if (value!.isEmpty) {
                      //     //   return 'This field is required'.tr;
                      //     // }
                      //     return null;
                      //   },
                      //   lable: 'Building In Arabic'.tr,
                      //   onChanged: (val) {},
                      //   suffixIcon: Icons.add_circle,
                      //   onTapSuffixIcon: () {
                      //     AppDialogs.showAppDialogWidget(
                      //       context: context,
                      //       title: '',
                      //       hideTitle: true,
                      //       actions: [
                      //         buildAddAddressDialogActions(
                      //           context: context,
                      //           enController: buildingArKey,
                      //           title: 'Building In Arabic'.tr,
                      //           onAdd: () {},
                      //         ),
                      //       ],
                      //     );
                      //   },
                      //   items: const ['', 'sy', 'ss', 'aa'],
                      //   selectedItem: '',
                      // ),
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
                                        StoreGeoModel addressData =
                                            StoreGeoModel(
                                          country: countryEnKey.text,
                                          city: cityEnKey.text,
                                          province: provinceEnKey.text,
                                          town: townEnKey.text,
                                          street: streetEnKey.text,
                                          building: buildingEnKey.text,
                                          countryAr: countryArKey.text,
                                          cityAr: cityArKey.text,
                                          provinceAr: provinceArKey.text,
                                          townAr: townArKey.text,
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

                                        StoreGeoModel addressData =
                                            StoreGeoModel(
                                          country: countryEnKey.text,
                                          city: cityEnKey.text,
                                          province: provinceEnKey.text,
                                          town: townEnKey.text,
                                          street: streetEnKey.text,
                                          building: buildingEnKey.text,
                                          countryAr: countryArKey.text,
                                          cityAr: cityArKey.text,
                                          provinceAr: provinceArKey.text,
                                          townAr: townArKey.text,
                                          streetAr: streetArKey.text,
                                          buildingAr: buildingArKey.text,
                                          coordinates: [
                                            CoordinateModel(
                                              latitude: check
                                                  ? mainController.mapCurrentLat
                                                  : mainController
                                                      .coordinatesData!
                                                      .latitude,
                                              longitude: check
                                                  ? mainController
                                                      .mapCurrentLong
                                                  : mainController
                                                      .coordinatesData!
                                                      .longitude,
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
                );
              },
            ),
          ),
        ),
      ),
    );
  }

  Widget buildAddAddressDialogActions({
    required BuildContext context,
    required TextEditingController enController,
    required TextEditingController arController,
    required String title,
    required String hintEnText,
    required String hintArText,
    required void Function() onAdd,
  }) {
    final GlobalKey<FormState> formKey = GlobalKey();
    return Form(
      key: formKey,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          TextWidget(
            text: title,
            color: AppColors.blackDark,
            fontSize: 18,
            fontWeight: FontWeight.bold,
            textAlign: TextAlign.center,
            minFontSize: 8,
            maxline: 1,
            height: 2,
          ),
          /////////////////
          SizedBox(
            height: ScreenSizeUtils.getHeightInPercent(context, 7),
          ),
          //////////////////////////
          CustomTextField(
            controller: enController,
            hintText: hintEnText,
            labelText: hintEnText,
            validator: (val) {
              if (val!.isEmpty) {
                return 'This field is required'.tr;
              }
              return null;
            },
          ),
          /////////////////
          SizedBox(
            height: ScreenSizeUtils.getHeightInPercent(context, 3),
          ),
          //////////////////////////
          CustomTextField(
            controller: arController,
            hintText: hintArText,
            labelText: hintArText,
            validator: (val) {
              if (val!.isEmpty) {
                return 'This field is required'.tr;
              }
              return null;
            },
          ),
          /////////////////
          SizedBox(
            height: ScreenSizeUtils.getHeightInPercent(context, 3),
          ),
          //////////////////////////
          AppButton.normalButton(
            backgroundColor: AppColors.primaryDark,
            title: 'Add'.tr,
            height: 45,
            onPress: () {
              if (formKey.currentState!.validate()) {
                onAdd();
              }
            },
          )
        ],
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
