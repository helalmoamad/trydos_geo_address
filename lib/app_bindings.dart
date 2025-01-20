import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:get/get.dart';
import 'controllers/Main/main_controller.dart';
import 'shared/network_info/network_info.dart';

class AppBinding extends Bindings {
  @override
  void dependencies() async {
    Get.put(Connectivity(), permanent: true);
    Get.put<NetworkInfo>(NetworkInfoImpl(Get.find()), permanent: true);
    /////////////////////////////////////////////////////////////
    Get.put(MainController(), permanent: true);
  }
}
