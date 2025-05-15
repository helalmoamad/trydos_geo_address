import 'package:flutter/material.dart';
import 'package:geo_address_app/shared/widgets/custom_text_field.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import '../../controllers/Main/main_controller.dart';
import '../../models/store_geo_address.dart';
import '../../shared/constants/color_constants.dart';
import '../../shared/constants/rendering_ids.dart';
import '../../shared/global_functions/prefs.dart';
import '../../shared/helpers/responsive.dart';
import '../../shared/helpers/screen_size_utils.dart';
import '../../shared/widgets/app_buttons.dart';
import '../../shared/widgets/app_dialogs.dart';
import '../../shared/widgets/custom_dropdown_button.dart';
import '../../shared/widgets/snackbar_widgets.dart';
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

  final TextEditingController countryIsoKey = TextEditingController();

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
    mainController.selectedCountryEnItem =
        PrefsFunctions.getCountryEnLocal() ?? '';
    mainController.selectedCountryArItem =
        PrefsFunctions.getCountryArLocal() ?? '';
    mainController.countriesEnList = [PrefsFunctions.getCountryEnLocal() ?? ''];
    mainController.countriesArList = [PrefsFunctions.getCountryArLocal() ?? ''];

    mainController.selectedProvinceEnItem =
        PrefsFunctions.getProvinceEnLocal() ?? '';
    mainController.selectedProvinceArItem =
        PrefsFunctions.getProvinceArLocal() ?? '';
    mainController.provinceEnList = [PrefsFunctions.getProvinceEnLocal() ?? ''];
    mainController.provinceArList = [PrefsFunctions.getProvinceArLocal() ?? ''];

    mainController.selectedCitiesEnItem =
        PrefsFunctions.getCitiesEnLocal() ?? '';
    mainController.selectedCitiesArItem =
        PrefsFunctions.getCitiesArLocal() ?? '';
    mainController.citiesEnList = [PrefsFunctions.getCitiesEnLocal() ?? ''];
    mainController.citiesArList = [PrefsFunctions.getCitiesArLocal() ?? ''];

    mainController.selectedTownsEnItem = PrefsFunctions.getTownsEnLocal() ?? '';
    mainController.selectedTownsArItem = PrefsFunctions.getTownsArLocal() ?? '';
    mainController.townsEnList = [PrefsFunctions.getTownsEnLocal() ?? ''];
    mainController.townsArList = [PrefsFunctions.getTownsArLocal() ?? ''];

    Future.wait(
      [
        mainController.getCountriesList(isEn: true),
        mainController.getCountriesList(isEn: false),
      ],
    );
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
                  : 20,
            ),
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
                      (mainController.isGetCountriesEnListCircleShown ||
                              mainController.isGetCountriesArListCircleShown)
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
                                      isoController: countryIsoKey,
                                      hintArText: 'Country In Arabic'.tr,
                                      hintEnText: 'Country In English'.tr,
                                      hintIsoText: 'Country Iso',
                                      title: 'Country'.tr,
                                      onAdd: () {
                                        bool check = mainController
                                                .countriesEnList
                                                .contains(countryEnKey.text) ||
                                            mainController.countriesArList
                                                .contains(countryArKey.text);
                                        /////////////////////////
                                        if (check) {
                                          SnackBarWidgets.showFailureSnackBar(
                                            title:
                                                'This value already exists'.tr,
                                            message: '',
                                          );
                                        } else {
                                          mainController.countriesEnList
                                              .add(countryEnKey.text);
                                          mainController.countriesArList
                                              .add(countryArKey.text);
                                          mainController.countriesIsoList
                                              .add(countryIsoKey.text);
                                          ///////////////////
                                          int index = mainController
                                              .countriesEnList
                                              .indexOf(countryEnKey.text);
                                          mainController.onChangeCountry(
                                            index: index,
                                          );
                                          /////////////////
                                          countryEnKey.clear();
                                          countryArKey.clear();
                                          countryIsoKey.clear();
                                          Get.close(1);
                                        }
                                      },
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
                      (mainController.isGetCountriesArListCircleShown ||
                              mainController.isGetCountriesEnListCircleShown)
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
                                      isoController: countryIsoKey,
                                      hintArText: 'Country In Arabic'.tr,
                                      hintEnText: 'Country In English'.tr,
                                      hintIsoText: 'Country Iso',
                                      title: 'Country'.tr,
                                      onAdd: () {
                                        bool check = mainController
                                                .countriesEnList
                                                .contains(countryEnKey.text) ||
                                            mainController.countriesArList
                                                .contains(countryArKey.text);
                                        mainController.countriesIsoList
                                            .add(countryIsoKey.text);
                                        /////////////////////////
                                        if (check) {
                                          SnackBarWidgets.showFailureSnackBar(
                                            title:
                                                'This value already exists'.tr,
                                            message: '',
                                          );
                                        } else {
                                          mainController.countriesEnList
                                              .add(countryEnKey.text);
                                          mainController.countriesArList
                                              .add(countryArKey.text);
                                          ///////////////////
                                          int index = mainController
                                              .countriesEnList
                                              .indexOf(countryArKey.text);
                                          mainController.onChangeCountry(
                                            index: index,
                                          );
                                          /////////////////
                                          countryEnKey.clear();
                                          countryArKey.clear();
                                          countryIsoKey.clear();
                                          Get.close(1);
                                        }
                                      },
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
                          : (mainController.isGetProvinceEnListCircleShown ||
                                  mainController.isGetProvinceArListCircleShown)
                              ? const Center(child: CircularProgressIndicator())
                              : CustomDropDownButton(
                                  validator: (value) {
                                    if (value!.isEmpty) {
                                      return 'This field is required'.tr;
                                    }
                                    return null;
                                  },
                                  lable: 'Province In English'.tr,
                                  onChanged: (val) {
                                    int index = mainController.provinceEnList
                                        .indexOf(val ?? '');
                                    mainController.onChangeProvince(
                                        index: index);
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
                                          enController: provinceEnKey,
                                          arController: provinceArKey,
                                          hintEnText: 'Province In English'.tr,
                                          hintArText: 'Province In Arabic'.tr,
                                          title: 'Province'.tr,
                                          onAdd: () {
                                            bool check = mainController
                                                    .provinceEnList
                                                    .contains(
                                                        provinceEnKey.text) ||
                                                mainController.provinceArList
                                                    .contains(
                                                        provinceArKey.text);
                                            /////////////////////////
                                            if (check) {
                                              SnackBarWidgets
                                                  .showFailureSnackBar(
                                                title:
                                                    'This value already exists'
                                                        .tr,
                                                message: '',
                                              );
                                            } else {
                                              mainController.provinceEnList
                                                  .add(provinceEnKey.text);
                                              mainController.provinceArList
                                                  .add(provinceArKey.text);
                                              ///////////////////
                                              int index = mainController
                                                  .provinceEnList
                                                  .indexOf(provinceEnKey.text);
                                              mainController.onChangeProvince(
                                                index: index,
                                              );
                                              /////////////////
                                              provinceEnKey.clear();
                                              provinceArKey.clear();
                                              Get.close(1);
                                            }
                                          },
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
                          : (mainController.isGetProvinceArListCircleShown ||
                                  mainController.isGetProvinceEnListCircleShown)
                              ? const Center(child: CircularProgressIndicator())
                              : CustomDropDownButton(
                                  validator: (value) {
                                    if (value!.isEmpty) {
                                      return 'This field is required'.tr;
                                    }
                                    return null;
                                  },
                                  lable: 'Province In Arabic'.tr,
                                  onChanged: (val) {
                                    print(
                                        "1111111111111111111111111111111111111111111111111");
                                    print(
                                        "44444444444444${mainController.provinceArList}............${mainController.provinceEnList}");

                                    int index = mainController.provinceArList
                                        .indexOf(val ?? '');
                                    mainController.onChangeProvince(
                                      index: index,
                                    );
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
                                          enController: provinceEnKey,
                                          arController: provinceArKey,
                                          hintEnText: 'Province In English'.tr,
                                          hintArText: 'Province In Arabic'.tr,
                                          title: 'Province'.tr,
                                          onAdd: () {
                                            bool check = mainController
                                                    .provinceEnList
                                                    .contains(
                                                        provinceEnKey.text) ||
                                                mainController.provinceArList
                                                    .contains(
                                                        provinceArKey.text);
                                            /////////////////////////
                                            if (check) {
                                              SnackBarWidgets
                                                  .showFailureSnackBar(
                                                title:
                                                    'This value already exists'
                                                        .tr,
                                                message: '',
                                              );
                                            } else {
                                              mainController.provinceEnList
                                                  .add(provinceEnKey.text);
                                              mainController.provinceArList
                                                  .add(provinceArKey.text);
                                              ///////////////////
                                              int index = mainController
                                                  .provinceEnList
                                                  .indexOf(provinceArKey.text);
                                              mainController.onChangeProvince(
                                                index: index,
                                              );
                                              /////////////////
                                              provinceEnKey.clear();
                                              provinceArKey.clear();
                                              Get.close(1);
                                            }
                                          },
                                        ),
                                      ],
                                    );
                                  },
                                  items: mainController.provinceArList,
                                  selectedItem:
                                      mainController.selectedProvinceArItem,
                                ),
                      /////////////////
                      SizedBox(
                        height: ScreenSizeUtils.getHeightInPercent(context, 3),
                      ),
                      /////////////////
                      (mainController.selectedProvinceEnItem == '' ||
                              mainController.selectedProvinceArItem == '')
                          ? const SizedBox()
                          : (mainController.isGetCitiesEnListCircleShown ||
                                  mainController.isGetCitiesArListCircleShown)
                              ? const Center(child: CircularProgressIndicator())
                              : CustomDropDownButton(
                                  validator: (value) {
                                    return null;
                                  },
                                  lable: 'City In English'.tr,
                                  onChanged: (val) {
                                    int index = mainController.citiesEnList
                                        .indexOf(val ?? '');
                                    mainController.onChangeCities(index: index);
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
                                          enController: cityEnKey,
                                          arController: cityArKey,
                                          hintEnText: 'City In English'.tr,
                                          hintArText: 'City In Arabic'.tr,
                                          title: 'City'.tr,
                                          onAdd: () {
                                            bool check = mainController
                                                    .citiesEnList
                                                    .contains(cityEnKey.text) ||
                                                mainController.citiesArList
                                                    .contains(cityArKey.text);
                                            /////////////////////////
                                            if (check) {
                                              SnackBarWidgets
                                                  .showFailureSnackBar(
                                                title:
                                                    'This value already exists'
                                                        .tr,
                                                message: '',
                                              );
                                            } else {
                                              mainController.citiesEnList
                                                  .add(cityEnKey.text);
                                              mainController.citiesArList
                                                  .add(cityArKey.text);
                                              ///////////////////
                                              int index = mainController
                                                  .citiesEnList
                                                  .indexOf(cityEnKey.text);
                                              mainController.onChangeCities(
                                                index: index,
                                              );
                                              /////////////////
                                              cityEnKey.clear();
                                              cityArKey.clear();
                                              Get.close(1);
                                            }
                                          },
                                        ),
                                      ],
                                    );
                                  },
                                  items: mainController.citiesEnList,
                                  selectedItem:
                                      mainController.selectedCitiesEnItem,
                                ),
                      /////////////////
                      SizedBox(
                        height: ScreenSizeUtils.getHeightInPercent(context, 3),
                      ),
                      /////////////////
                      (mainController.selectedProvinceEnItem == '' ||
                              mainController.selectedProvinceArItem == '')
                          ? const SizedBox()
                          : (mainController.isGetCitiesArListCircleShown ||
                                  mainController.isGetCitiesEnListCircleShown)
                              ? const Center(child: CircularProgressIndicator())
                              : CustomDropDownButton(
                                  validator: (value) {
                                    return null;
                                  },
                                  lable: 'City In Arabic'.tr,
                                  onChanged: (val) {
                                    int index = mainController.citiesArList
                                        .indexOf(val ?? '');
                                    mainController.onChangeCities(index: index);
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
                                          enController: cityEnKey,
                                          arController: cityArKey,
                                          hintEnText: 'City In English'.tr,
                                          hintArText: 'City In Arabic'.tr,
                                          title: 'City'.tr,
                                          onAdd: () {
                                            bool check = mainController
                                                    .citiesEnList
                                                    .contains(cityEnKey.text) ||
                                                mainController.citiesArList
                                                    .contains(cityArKey.text);
                                            /////////////////////////
                                            if (check) {
                                              SnackBarWidgets
                                                  .showFailureSnackBar(
                                                title:
                                                    'This value already exists'
                                                        .tr,
                                                message: '',
                                              );
                                            } else {
                                              mainController.citiesEnList
                                                  .add(cityEnKey.text);
                                              mainController.citiesArList
                                                  .add(cityArKey.text);
                                              ///////////////////
                                              int index = mainController
                                                  .citiesEnList
                                                  .indexOf(cityArKey.text);
                                              mainController.onChangeCities(
                                                index: index,
                                              );
                                              /////////////////
                                              cityEnKey.clear();
                                              cityArKey.clear();
                                              Get.close(1);
                                            }
                                          },
                                        ),
                                      ],
                                    );
                                  },
                                  items: mainController.citiesArList,
                                  selectedItem:
                                      mainController.selectedCitiesArItem,
                                ),
                      /////////////////
                      SizedBox(
                        height: ScreenSizeUtils.getHeightInPercent(context, 3),
                      ),
                      /////////////////
                      (mainController.selectedProvinceEnItem == '' ||
                              mainController.selectedProvinceArItem == '')
                          ? const SizedBox()
                          : (mainController.isGetTownsArListCircleShown ||
                                  mainController.isGetTownsEnListCircleShown)
                              ? const Center(child: CircularProgressIndicator())
                              : CustomDropDownButton(
                                  validator: (value) {
                                    return null;
                                  },
                                  lable: 'Town In English'.tr,
                                  onChanged: (val) {
                                    int index = mainController.townsEnList
                                        .indexOf(val ?? '');
                                    mainController.onChangeTowns(index: index);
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
                                          enController: townEnKey,
                                          arController: townArKey,
                                          hintEnText: 'Town In English'.tr,
                                          hintArText: 'Town In Arabic'.tr,
                                          title: 'Town'.tr,
                                          onAdd: () {
                                            bool check = mainController
                                                    .townsEnList
                                                    .contains(townEnKey.text) ||
                                                mainController.townsArList
                                                    .contains(townArKey.text);
                                            /////////////////////////
                                            if (check) {
                                              SnackBarWidgets
                                                  .showFailureSnackBar(
                                                title:
                                                    'This value already exists'
                                                        .tr,
                                                message: '',
                                              );
                                            } else {
                                              mainController.townsEnList
                                                  .add(townEnKey.text);
                                              mainController.townsArList
                                                  .add(townArKey.text);
                                              ///////////////////
                                              int index = mainController
                                                  .townsEnList
                                                  .indexOf(townEnKey.text);
                                              mainController.onChangeTowns(
                                                index: index,
                                              );
                                              /////////////////
                                              townEnKey.clear();
                                              townArKey.clear();
                                              Get.close(1);
                                            }
                                          },
                                        ),
                                      ],
                                    );
                                  },
                                  items: mainController.townsEnList,
                                  selectedItem:
                                      mainController.selectedTownsEnItem,
                                ),
                      /////////////////
                      SizedBox(
                        height: ScreenSizeUtils.getHeightInPercent(context, 3),
                      ),
                      /////////////////
                      (mainController.selectedProvinceEnItem == '' ||
                              mainController.selectedProvinceArItem == '')
                          ? const SizedBox()
                          : (mainController.isGetTownsArListCircleShown ||
                                  mainController.isGetTownsEnListCircleShown)
                              ? const Center(child: CircularProgressIndicator())
                              : CustomDropDownButton(
                                  validator: (value) {
                                    return null;
                                  },
                                  lable: 'Town In Arabic'.tr,
                                  onChanged: (val) {
                                    int index = mainController.townsArList
                                        .indexOf(val ?? '');
                                    mainController.onChangeTowns(index: index);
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
                                          enController: townEnKey,
                                          arController: townArKey,
                                          hintEnText: 'Town In English'.tr,
                                          hintArText: 'Town In Arabic'.tr,
                                          title: 'Town'.tr,
                                          onAdd: () {
                                            bool check = mainController
                                                    .townsEnList
                                                    .contains(townEnKey.text) ||
                                                mainController.townsArList
                                                    .contains(townArKey.text);
                                            /////////////////////////
                                            if (check) {
                                              SnackBarWidgets
                                                  .showFailureSnackBar(
                                                title:
                                                    'This value already exists'
                                                        .tr,
                                                message: '',
                                              );
                                            } else {
                                              mainController.townsEnList
                                                  .add(townEnKey.text);
                                              mainController.townsArList
                                                  .add(townArKey.text);
                                              ///////////////////
                                              int index = mainController
                                                  .townsEnList
                                                  .indexOf(townArKey.text);
                                              mainController.onChangeTowns(
                                                index: index,
                                              );
                                              /////////////////
                                              townEnKey.clear();
                                              townArKey.clear();
                                              Get.close(1);
                                            }
                                          },
                                        ),
                                      ],
                                    );
                                  },
                                  items: mainController.townsArList,
                                  selectedItem:
                                      mainController.selectedTownsArItem,
                                ),
                      /////////////////
                      SizedBox(
                        height: ScreenSizeUtils.getHeightInPercent(context, 3),
                      ),
                      /////////////////
                      (mainController.selectedProvinceEnItem == '' ||
                              mainController.selectedProvinceArItem == '')
                          ? const SizedBox()
                          : CustomTextField(
                              controller: streetEnKey,
                              hintText: 'Street In English'.tr,
                              labelText: 'Street In English'.tr,
                            ),
                      /////////////////
                      SizedBox(
                        height: ScreenSizeUtils.getHeightInPercent(context, 3),
                      ),
                      //////////////////////////
                      (mainController.selectedProvinceEnItem == '' ||
                              mainController.selectedProvinceArItem == '')
                          ? const SizedBox()
                          : CustomTextField(
                              controller: streetArKey,
                              hintText: 'Street In Arabic'.tr,
                              labelText: 'Street In Arabic'.tr,
                            ),
                      /////////////////
                      SizedBox(
                        height: ScreenSizeUtils.getHeightInPercent(context, 3),
                      ),
                      /////////////////
                      (mainController.selectedProvinceEnItem == '' ||
                              mainController.selectedProvinceArItem == '')
                          ? const SizedBox()
                          : CustomTextField(
                              controller: buildingEnKey,
                              hintText: 'Building In English'.tr,
                              labelText: 'Building In English'.tr,
                            ),
                      /////////////////
                      SizedBox(
                        height: ScreenSizeUtils.getHeightInPercent(context, 3),
                      ),
                      //////////////////////////
                      (mainController.selectedProvinceEnItem == '' ||
                              mainController.selectedProvinceArItem == '')
                          ? const SizedBox()
                          : CustomTextField(
                              controller: buildingArKey,
                              hintText: 'Building In Arabic'.tr,
                              labelText: 'Building In Arabic'.tr,
                            ),
                      /////////////////
                      SizedBox(
                        height: ScreenSizeUtils.getHeightInPercent(context, 3),
                      ),
                      //////////////////////////
                      GetBuilder<MainController>(
                        id: RenderingIds.isDeliveredId,
                        builder: (_) {
                          return Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              TextWidget(
                                text: 'Is Deliverable'.tr,
                                color: AppColors.blackDark,
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                textAlign: TextAlign.center,
                                minFontSize: 8,
                                maxline: 1,
                                height: 2,
                              ),
                              ////////////////////
                              Switch(
                                value: mainController.isDeliverable,
                                onChanged: (value) {
                                  mainController.switchIsDelivered();
                                },
                              )
                            ],
                          );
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
                                    if (formKey.currentState!.validate() &&
                                        !mainController
                                            .isGetCountriesEnListCircleShown &&
                                        !mainController
                                            .isGetCountriesArListCircleShown &&
                                        !mainController
                                            .isGetCitiesEnListCircleShown &&
                                        !mainController
                                            .isGetCitiesArListCircleShown &&
                                        !mainController
                                            .isGetTownsEnListCircleShown &&
                                        !mainController
                                            .isGetTownsArListCircleShown &&
                                        !mainController
                                            .isGetProvinceEnListCircleShown &&
                                        !mainController
                                            .isGetProvinceArListCircleShown) {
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
                                        int index = mainController
                                            .countriesEnList
                                            .indexOf(mainController
                                                .selectedCountryEnItem);
                                        ////////////////////////////
                                        StoreGeoModel addressData =
                                            StoreGeoModel(
                                          country: mainController
                                              .selectedCountryEnItem,
                                          countryIso: mainController
                                              .countriesIsoList[index],
                                          city: mainController
                                              .selectedCitiesEnItem,
                                          province: mainController
                                              .selectedProvinceEnItem,
                                          town: mainController
                                              .selectedTownsEnItem,
                                          street: streetEnKey.text,
                                          building: buildingEnKey.text,
                                          countryAr: mainController
                                              .selectedCountryArItem,
                                          cityAr: mainController
                                              .selectedCitiesArItem,
                                          provinceAr: mainController
                                              .selectedProvinceArItem,
                                          townAr: mainController
                                              .selectedTownsArItem,
                                          streetAr: streetArKey.text,
                                          buildingAr: buildingArKey.text,
                                          isDeliverable:
                                              mainController.isDeliverable,
                                          coordinates: coordinates,
                                        );
                                        ///////////////
                                        await mainController.storeCoordinates(
                                          address: addressData,
                                        );
                                      } else {
                                        int index = mainController
                                            .countriesEnList
                                            .indexOf(mainController
                                                .selectedCountryEnItem);

                                        StoreGeoModel addressData =
                                            StoreGeoModel(
                                          country: mainController
                                              .selectedCountryEnItem,
                                          countryIso: mainController
                                              .countriesIsoList[index],
                                          city: mainController
                                              .selectedCitiesEnItem,
                                          province: mainController
                                              .selectedProvinceEnItem,
                                          town: mainController
                                              .selectedTownsEnItem,
                                          street: streetEnKey.text,
                                          building: buildingEnKey.text,
                                          countryAr: mainController
                                              .selectedCountryArItem,
                                          cityAr: mainController
                                              .selectedCitiesArItem,
                                          provinceAr: mainController
                                              .selectedProvinceArItem,
                                          townAr: mainController
                                              .selectedTownsArItem,
                                          streetAr: streetArKey.text,
                                          buildingAr: buildingArKey.text,
                                          isDeliverable:
                                              mainController.isDeliverable,
                                          coordinates: mainController
                                                  .isFromMapPage
                                              ? mainController.markers
                                                  .map(
                                                    (e) => CoordinateModel(
                                                      latitude:
                                                          e.position.latitude,
                                                      longitude:
                                                          e.position.longitude,
                                                    ),
                                                  )
                                                  .toList()
                                              : [
                                                  CoordinateModel(
                                                    latitude: mainController
                                                        .coordinatesData!
                                                        .latitude,
                                                    longitude: mainController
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
    TextEditingController? isoController,
    required String title,
    required String hintEnText,
    required String hintArText,
    String hintIsoText = '',
    required void Function() onAdd,
  }) {
    final GlobalKey<FormState> formKey1 = GlobalKey();
    return Form(
      key: formKey1,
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
              if (val == null || val.isEmpty) {
                return 'This field is required'.tr;
              }
              if (!RegExp(r'^[a-zA-Z\s]+$').hasMatch(val)) {
                return 'Please enter English characters only'.tr;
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
              if (val == null || val.isEmpty) {
                return 'This field is required'.tr;
              }
              if (!RegExp(r'^[\u0600-\u06FF\s]+$').hasMatch(val)) {
                return 'Please enter Arabic characters only'.tr;
              }

              return null;
            },
          ),
          /////////////////
          SizedBox(
            height: ScreenSizeUtils.getHeightInPercent(context, 3),
          ),
          //////////////////////////
          isoController == null
              ? const SizedBox()
              : CustomTextField(
                  controller: isoController,
                  hintText: hintIsoText,
                  labelText: hintIsoText,
                  validator: (val) {
                    if (val == null || val.isEmpty) {
                      return 'This field is required'.tr;
                    }
                    if (!RegExp(r'^[A-Z\s]+$').hasMatch(val)) {
                      return 'Please enter English characters with upper case only'
                          .tr;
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
              if (formKey1.currentState!.validate()) {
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
