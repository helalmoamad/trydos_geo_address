import 'package:get/get.dart';

class MainBinding implements Bindings {
  @override
  void dependencies() {
    ///////////Auth///////////////////////////////////////////////////////////////
    // Get.lazyPut<AuthApiService>(
    //   () => AuthApiServiceImpWithHttp(
    //     clientController: Get.find(),
    //     timerService: Get.find(),
    //   ),
    // );

    // Get.lazyPut<AuthRepository>(
    //   () => AuthRepository(
    //     networkInfo: Get.find(),
    //     authApiService: Get.find(),
    //   ),
    // );
    // Get.lazyPut<LoginProvider>(() => LoginProvider(Get.find()));
    // Get.lazyPut<RegisterProvider>(() => RegisterProvider(Get.find()));
    // ///////////Settings///////////////////////////////////////////////////////////////
    // Get.lazyPut<SettingsApiService>(
    //   () => SettingsApiServiceImpWithHttp(
    //     clientController: Get.find(),
    //     timerService: Get.find(),
    //   ),
    // );

    // Get.lazyPut<SettingsRepository>(
    //   () => SettingsRepository(
    //     networkInfo: Get.find(),
    //     settingsApiService: Get.find(),
    //   ),
    // );

    // Get.lazyPut<GetConfigProvider>(() => GetConfigProvider(Get.find()));
  }
}
