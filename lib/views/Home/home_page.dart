import 'package:flutter/material.dart';
import 'package:geo_address_app/controllers/Main/main_controller.dart';
import 'package:geo_address_app/routes/routes.dart';
import 'package:geo_address_app/shared/constants/color_constants.dart';
import 'package:geo_address_app/shared/constants/rendering_ids.dart';
import 'package:geo_address_app/shared/helpers/screen_size_utils.dart';
import 'package:geo_address_app/shared/widgets/custom_drawer.dart';
import 'package:geo_address_app/shared/widgets/text_widget.dart';
import 'package:get/get.dart';
import '../../shared/widgets/app_buttons.dart';
import '../../shared/widgets/app_dialogs.dart';

class HomePage extends StatelessWidget {
  final MainController mainController = Get.find<MainController>();
  HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: buildAppBar(),
        drawer: CustomDrawer(),
        body: Padding(
          padding: EdgeInsets.symmetric(
              vertical: 10,
              horizontal: ScreenSizeUtils.getWidthInPercent(context, 20)),
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                GetBuilder<MainController>(
                  id: RenderingIds.getCurrentCoordinatesId,
                  builder: (_) {
                    return mainController.isGetCurrentCoordinatesCircleShown
                        ? const Center(child: CircularProgressIndicator())
                        : AppButton.normalButton(
                            backgroundColor: AppColors.primaryDark,
                            title: 'Get Coordinates'.tr,
                            height: 60,
                            width:
                                ScreenSizeUtils.getWidthInPercent(context, 70),
                            onPress: () async {
                              // await mainController.getCurrentCoordinates();
                              Get.toNamed(Routes.addAddressPage);
                            },
                          );
                  },
                ),
                /////////////////
                SizedBox(
                  height: ScreenSizeUtils.getHeightInPercent(context, 5),
                ),
                /////////////////
                GetBuilder<MainController>(
                  id: RenderingIds.getMultiCoordinatesId,
                  builder: (_) {
                    return mainController.isGetMultiCoordinatesCircleShown
                        ? AppButton.normalButton(
                            backgroundColor: AppColors.grey,
                            title: 'Stop'.tr,
                            height: 60,
                            width:
                                ScreenSizeUtils.getWidthInPercent(context, 70),
                            onPress: () {
                              mainController.stopGetMultiCoordinates();
                            },
                          )
                        : AppButton.normalButton(
                            backgroundColor: AppColors.blackDark,
                            title: 'Get Multiple Coordinates'.tr,
                            width:
                                ScreenSizeUtils.getWidthInPercent(context, 70),
                            height: 60,
                            onPress: () async {
                              if (mainController
                                  .multiCoordinatesData.isNotEmpty) {
                                AppDialogs.showConfirmationDialog(
                                  context: context,
                                  title:
                                      'There are previous coordinates, do you want to add to them ?'
                                          .tr,
                                  backText: 'Reject',
                                  onConfirm: () async {
                                    Get.back();
                                    /////////////////
                                    await mainController.getMultiCoordinates(
                                      seconds: 3,
                                    );
                                  },
                                  onBackActions: () async {
                                    mainController.multiCoordinatesData.clear();
                                    ////////////////////////////
                                    await mainController.getMultiCoordinates(
                                      seconds: 3,
                                    );
                                  },
                                );
                              } else {
                                await mainController.getMultiCoordinates(
                                  seconds: 3,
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
    );
  }

  AppBar buildAppBar() {
    return AppBar(
      title: TextWidget(
        text: 'Get Coordinates'.tr,
        color: AppColors.blackDark,
        fontSize: 18,
        fontWeight: FontWeight.bold,
        textAlign: TextAlign.start,
      ),
      elevation: 6,
      actions: [
        GetBuilder<MainController>(
          id: RenderingIds.getMultiCoordinatesId,
          builder: (_) {
            return mainController.isGetMultiCoordinatesCircleShown
                ? const Center(
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: 8),
                      child: SizedBox(
                          width: 30,
                          height: 30,
                          child: CircularProgressIndicator()),
                    ),
                  )
                : Container();
          },
        ),
      ],
    );
  }
}
