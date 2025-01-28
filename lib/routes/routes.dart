import 'package:geo_address_app/controllers/Main/main_binding.dart';
import 'package:geo_address_app/views/Map/map_Page.dart';
import 'package:get/get.dart';
import '../views/AddAddress/add_address_page.dart';
import '../views/Home/home_page.dart';

class Routes {
  static const homePage = '/home_page';
  static const mapPage = '/map_page';
  static const addAddressPage = '/add_address_page';
}

class AppRoutes {
  static final routes = [
    GetPage(
      name: Routes.homePage,
      page: () => HomePage(),
      binding: MainBinding(),
      transition: Transition.cupertino,
    ),
    //////////////
    GetPage(
      name: Routes.mapPage,
      page: () => const MapPage(),
      transition: Transition.cupertino,
    ),
    //////////////
    GetPage(
      name: Routes.addAddressPage,
      page: () => const AddAddressPage(),
      binding: MainBinding(),
      transition: Transition.cupertino,
    ),
  ];
}
