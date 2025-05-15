import 'package:flutter/material.dart';
import 'package:geo_address_app/routes/routes.dart';
import 'package:geo_address_app/shared/helpers/screen_size_utils.dart';
import 'package:geo_address_app/shared/widgets/text_widget.dart';
import 'package:get/get.dart';
import '../../controllers/Main/main_controller.dart';
import '../constants/color_constants.dart';
import '../constants/settings_constants.dart';
import '../global_functions/prefs.dart';

class CustomDrawer extends StatelessWidget {
  final MainController mainController = Get.find<MainController>();
  CustomDrawer({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Container(
        color: AppColors.white,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Align(
                alignment: AlignmentDirectional.topEnd,
                child: GestureDetector(
                  onLongPress: () async {
                    await PrefsFunctions.reloadPrefs();
                    ///////////////////////////////////////
                    Get.toNamed(Routes.infoForDeveloper);
                  },
                  onTap: () => Navigator.of(context).pop(),
                  child: Container(
                    decoration: const BoxDecoration(
                      color: AppColors.blackDark,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.close,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ),
            SizedBox(
              height: ScreenSizeUtils.getHeightInPercent(context, 5),
            ),
            Container(
              width: double.infinity,
              height: 2,
              color: AppColors.lightGray,
            ),
            // Drawer Items
            DrawerItem(
              icon: Icons.location_on,
              title: 'Current Location'.tr,
              onTap: () {
                Get.offNamed(
                  Routes.homePage,
                );
              },
            ),
            DrawerItem(
              icon: Icons.map_outlined,
              title: 'Map'.tr,
              onTap: () {
                mainController.isMultiCoordinates = false;
                Get.toNamed(Routes.chooseCountryBoundaryPage);
              },
            ),
            DrawerItem(
              icon: Icons.radio_button_unchecked_sharp,
              title: 'Add Boundary'.tr,
              onTap: () {
                Get.toNamed(
                  Routes.mapPageForBoundaryPage,
                );
              },
            ),
            DrawerItem(
              icon: Icons.edit,
              title: 'Edit Address'.tr,
              onTap: () {
                Get.toNamed(
                  Routes.searchForEditAddressPage,
                );
              },
            ),
            DrawerItem(
              icon: Icons.language,
              title: 'Language'.tr,
              onTap: () {
                _showLangModal(mainController: mainController);
              },
            ),
          ],
        ),
      ),
    );
  }
}

class DrawerItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final VoidCallback onTap;

  const DrawerItem({
    super.key,
    required this.icon,
    required this.title,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Column(
        children: [
          ListTile(
            leading: Icon(
              icon,
              color: AppColors.blackDark,
            ),
            title: Text(
              title,
              style: const TextStyle(
                color: AppColors.primaryDark,
                fontSize: 18,
                fontFamily: 'Tajawal',
              ),
            ),
            trailing: const Icon(
              Icons.arrow_forward_ios,
              color: AppColors.primaryDark,
              size: 18,
            ),
            onTap: onTap,
          ),
          ///////////////
          Container(
            width: double.infinity,
            height: 2,
            color: AppColors.lightGray,
          )
        ],
      ),
    );
  }
}

//////////
_showLangModal({required MainController mainController}) {
  Get.bottomSheet(
    Container(
      padding: const EdgeInsets.all(16),
      height: 220,
      decoration: BoxDecoration(
          color: Get.isDarkMode ? Colors.grey.shade900 : Colors.grey.shade200,
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(16),
            topRight: Radius.circular(16),
          )),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextWidget(
                text: 'Select a Language'.tr,
                color: AppColors.primaryDark,
                fontSize: 14,
                fontWeight: FontWeight.normal,
                textAlign: TextAlign.start,
                maxline: 1),
            const SizedBox(height: 32),
            ListTile(
              leading: Image.asset(
                'assets/pictures/uk.png',
                fit: BoxFit.cover,
              ),
              title: TextWidget(
                  text: "English".tr,
                  color: Get.isDarkMode ? AppColors.grey : AppColors.darkGrey,
                  fontSize: 13,
                  fontWeight: FontWeight.bold,
                  textAlign: TextAlign.start,
                  maxline: 1),
              onTap: () async {
                await mainController.changeLanguage(SettingsConstants.ene);
                Get.back();
                Get.back();
              },
              trailing: PrefsFunctions.getLanLocal() == SettingsConstants.ene
                  ? const Icon(
                      Icons.check_box,
                      color: AppColors.darkGrey,
                    )
                  : Container(
                      width: 0,
                    ),
            ),
            const SizedBox(height: 16),
            ListTile(
              leading: Image.asset(
                'assets/pictures/sy.png',
                fit: BoxFit.cover,
              ),
              title: TextWidget(
                  text: "Arabic".tr,
                  color: Get.isDarkMode ? AppColors.grey : AppColors.darkGrey,
                  fontSize: 13,
                  fontWeight: FontWeight.bold,
                  textAlign: TextAlign.start,
                  maxline: 1),
              onTap: () async {
                await mainController.changeLanguage(SettingsConstants.ara);
                Get.back();
                Get.back();
              },
              trailing: PrefsFunctions.getLanLocal() == SettingsConstants.ara
                  ? Icon(
                      Icons.check_box,
                      color:
                          Get.isDarkMode ? AppColors.grey : AppColors.darkGrey,
                    )
                  : Container(
                      width: 0,
                    ),
            ),
          ],
        ),
      ),
    ),
  );
}
