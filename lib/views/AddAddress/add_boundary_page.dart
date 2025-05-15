import 'package:flutter/material.dart';
import 'package:geo_address_app/models/store_country_boundary_model.dart';
import 'package:get/get.dart';
import '../../controllers/Main/main_controller.dart';
import '../../shared/constants/color_constants.dart';
import '../../shared/constants/rendering_ids.dart';
import '../../shared/helpers/responsive.dart';
import '../../shared/helpers/screen_size_utils.dart';
import '../../shared/widgets/app_buttons.dart';
import '../../shared/widgets/custom_text_field.dart';
import '../../shared/widgets/text_widget.dart';

class AddBoundaryPage extends StatelessWidget {
  AddBoundaryPage({super.key});

  final MainController mainController = Get.find<MainController>();

  final GlobalKey<FormState> formKey = GlobalKey();

  final TextEditingController countryIsoKey = TextEditingController();
  final TextEditingController countryNameEnKey = TextEditingController();
  final TextEditingController countryNameArKey = TextEditingController();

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
                    controller: countryIsoKey,
                    hintText: 'country Iso'.tr,
                    labelText: 'country Iso'.tr,
                    validator: (val) {
                      if (val == null || val.isEmpty) {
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
                    controller: countryNameEnKey,
                    hintText: 'Country In English'.tr,
                    labelText: 'Country In English'.tr,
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
                  /////////////////
                  CustomTextField(
                    controller: countryNameArKey,
                    hintText: 'Country In Arabic'.tr,
                    labelText: 'Country In Arabic'.tr,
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
                    height: ScreenSizeUtils.getHeightInPercent(context, 7),
                  ),
                  /////////////////
                  GetBuilder<MainController>(
                    id: RenderingIds.storeCountryBoundaryId,
                    builder: (_) {
                      return mainController.isStoreCountryBoundaryCircleShown
                          ? const Center(child: CircularProgressIndicator())
                          : AppButton.normalButton(
                              backgroundColor: AppColors.primaryDark,
                              title: 'Send Boundary'.tr,
                              height: 60,
                              onPress: () async {
                                if (formKey.currentState!.validate()) {
                                  List<BoundaryCoordinateModel> markers =
                                      mainController.markers
                                          .map(
                                            (e) => BoundaryCoordinateModel(
                                              latitude: e.position.latitude,
                                              longitude: e.position.longitude,
                                            ),
                                          )
                                          .toList();
                                  markers.insert(markers.length, markers[0]);

                                  ///////////////////
                                  StoreCountryBoundaryModel
                                      storeCountryBoundaryModel =
                                      StoreCountryBoundaryModel(
                                    countryIso: countryIsoKey.text,
                                    countryNameEn: countryNameEnKey.text,
                                    countryNameAr: countryNameArKey.text,
                                    boundary: BoundaryModel(
                                      type: 'Polygon',
                                      coordinates: [markers],
                                    ),
                                  );
                                  /////////////////
                                  await mainController.storeCountryBoundary(
                                    boundaryData: storeCountryBoundaryModel,
                                  );
                                }
                              },
                            );
                    },
                  ),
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
        text: 'Send Boundary Info'.tr,
        color: AppColors.blackDark,
        fontSize: 18,
        fontWeight: FontWeight.bold,
        textAlign: TextAlign.start,
      ),
      elevation: 6,
    );
  }
}
