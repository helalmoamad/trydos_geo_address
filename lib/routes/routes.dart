import 'package:geo_address_app/controllers/Main/main_binding.dart';
import 'package:geo_address_app/views/EditAddress/edit_address_page.dart';
import 'package:geo_address_app/views/EditAddress/search_for_edit_address_page.dart';
import 'package:geo_address_app/views/Map/map_Page.dart';
import 'package:geo_address_app/views/Map/map_page_For_Edit_address.dart';
import 'package:get/get.dart';
import '../views/AddAddress/add_address_page.dart';
import '../views/AddAddress/add_boundary_page.dart';
import '../views/DeveloperInfo/info_for_developer/info_for_developer_page.dart';
import '../views/DeveloperInfo/info_for_developer/more_info_page.dart';
import '../views/Home/home_page.dart';
import '../views/Map/choose_country_boundary_page.dart';
import '../views/Map/map_page_for_boundary.dart';

class Routes {
  static const homePage = '/home_page';
  static const mapPage = '/map_page';
  static const addAddressPage = '/add_address_page';
  static const infoForDeveloper = '/infoForDeveloper';
  static const moreInfoPage = '/moreInfoPage';
  static const mapPageForEditAddress = '/map_page_for_edit_address';
  static const editAddressPage = '/edit_address_page';
  static const searchForEditAddressPage = '/search_for_edit_address_page';
  static const mapPageForBoundaryPage = '/map_page_for_boundary_page';
  static const addBoundaryPage = '/add_boundary_page';
  static const chooseCountryBoundaryPage = '/choose_country_boundary_page';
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
    ///////////
    GetPage(
      name: Routes.infoForDeveloper,
      page: () => InfoForDeveloperPage(),
      transition: Transition.cupertino,
    ),

    GetPage(
      name: Routes.moreInfoPage,
      page: () => MoreInfoPage(),
      transition: Transition.cupertino,
    ),

    GetPage(
      name: Routes.searchForEditAddressPage,
      page: () => const SearchForEditAddressPage(),
      transition: Transition.cupertino,
    ),

    GetPage(
      name: Routes.editAddressPage,
      page: () => const EditAddressPage(),
      transition: Transition.cupertino,
    ),
    GetPage(
      name: Routes.mapPageForEditAddress,
      page: () => const MapPageForEditAddress(),
      transition: Transition.cupertino,
    ),
    GetPage(
      name: Routes.mapPageForBoundaryPage,
      page: () => const MapPageForBoundary(),
      transition: Transition.cupertino,
    ),
    GetPage(
      name: Routes.addBoundaryPage,
      page: () => AddBoundaryPage(),
      transition: Transition.cupertino,
    ),

    GetPage(
      name: Routes.chooseCountryBoundaryPage,
      page: () => const ChooseCountryBoundaryPage(),
      transition: Transition.cupertino,
    ),
  ];
}
