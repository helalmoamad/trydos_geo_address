import 'package:flutter/material.dart';
import 'package:geo_address_app/controllers/Main/main_controller.dart';
import 'package:geo_address_app/routes/routes.dart' show Routes;
import 'package:get/get.dart';
import '../../shared/constants/color_constants.dart';
import '../../shared/constants/rendering_ids.dart';
import '../../shared/helpers/screen_size_utils.dart';
import '../../shared/widgets/app_buttons.dart';
import '../../shared/widgets/custom_dropdown_button.dart';
import '../../shared/widgets/text_widget.dart';

class ChooseCountryBoundaryPage extends StatefulWidget {
  const ChooseCountryBoundaryPage({super.key});

  @override
  State<ChooseCountryBoundaryPage> createState() =>
      _ChooseCountryBoundaryPageState();
}

class _ChooseCountryBoundaryPageState extends State<ChooseCountryBoundaryPage> {
  final MainController mainController = Get.find<MainController>();

  final TextEditingController countryBoundaryKey = TextEditingController();
  final GlobalKey<FormState> formKey = GlobalKey();

  @override
  void initState() {
    getData();
    ///////////////
    super.initState();
  }

  void getData() async {
    await mainController.getlistCountriesFromBoundaries();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: buildAppBar(),
        body: GetBuilder<MainController>(
          id: RenderingIds.getCountryBoundaryByIsoId,
          builder: (_) {
            return (mainController.islistCountriesFromBoundariesCircleShown)
                ? const Center(child: CircularProgressIndicator())
                : Padding(
                    padding: const EdgeInsets.symmetric(
                      vertical: 20,
                      horizontal: 20,
                    ),
                    child: Form(
                      key: formKey,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          CustomDropDownButton(
                            validator: (value) {
                              if (value!.isEmpty) {
                                return 'This field is required'.tr;
                              }
                              return null;
                            },
                            lable: 'Country Boundary'.tr,
                            onChanged: (val) {
                              mainController.selectedCountryBoundaryItem =
                                  val ?? '';
                            },
                            suffixIcon: Icons.arrow_drop_down,
                            items: mainController.listCountriesFromBoundaries ==
                                    null
                                ? []
                                : mainController
                                    .listCountriesFromBoundaries!.countries!
                                    .map(
                                      (e) => e.countryNameEn ?? '',
                                    )
                                    .toList(),
                            selectedItem:
                                mainController.selectedCountryBoundaryItem,
                          ),
                          /////////////////
                          SizedBox(
                            height:
                                ScreenSizeUtils.getHeightInPercent(context, 7),
                          ),
                          /////////////////
                          AppButton.normalButton(
                            backgroundColor: AppColors.primaryDark,
                            title: 'Choose Country'.tr,
                            height: 60,
                            onPress: () async {
                              if (formKey.currentState!.validate()) {
                                String iso = mainController
                                        .listCountriesFromBoundaries!.countries!
                                        .firstWhere(
                                          (element) =>
                                              element.countryNameEn ==
                                              mainController
                                                  .selectedCountryBoundaryItem,
                                        )
                                        .countryIso ??
                                    '';
                                //////////////////
                                mainController.selectedCountryBoundaryItemIso =
                                    iso;
                                Get.toNamed(Routes.mapPage);
                              }
                            },
                          ),
                        ],
                      ),
                    ),
                  );
          },
        ),
      ),
    );
  }

  AppBar buildAppBar() {
    return AppBar(
      title: TextWidget(
        text: 'Choose Country Boundary'.tr,
        color: AppColors.blackDark,
        fontSize: 18,
        fontWeight: FontWeight.bold,
        textAlign: TextAlign.start,
      ),
      elevation: 6,
    );
  }
}
