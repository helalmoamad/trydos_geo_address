import 'package:flutter/material.dart';
import 'package:geo_address_app/models/update_address_model.dart';
import 'package:geo_address_app/routes/routes.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import '../../controllers/Client/client_service.dart';
import '../../controllers/Client/timer_service.dart';
import '../../controllers/Main/main_controller.dart';
import '../../shared/constants/color_constants.dart';
import '../../shared/constants/rendering_ids.dart';
import '../../shared/helpers/responsive.dart';
import '../../shared/helpers/screen_size_utils.dart';
import '../../shared/widgets/text_widget.dart';

class SearchForEditAddressPage extends StatefulWidget {
  const SearchForEditAddressPage({super.key});
  @override
  State<SearchForEditAddressPage> createState() =>
      _SearchForEditAddressPageState();
}

class _SearchForEditAddressPageState extends State<SearchForEditAddressPage> {
  final MainController mainController = Get.find<MainController>();

  final HttpClientService httpClientController = Get.find<HttpClientService>();
  final TimerService timerService = Get.find<TimerService>();

  final GlobalKey<FormState> formKey = GlobalKey();
  final ScrollController scrollController = ScrollController();
  final TextEditingController searchController = TextEditingController();

  @override
  void initState() {
    mainController.searchAddressResult = [];
    scrollController.addListener(() {
      if (scrollController.offset >=
              (scrollController.position.maxScrollExtent * 0.6) &&
          mainController.isSearchAddressCircleShown == false &&
          mainController.isSearchWithPaginationAddressCircleShown == false) {
        mainController.getAddressByText(
            isEn: false, query: searchController.text, forPagination: true);
      }
    });
    super.initState();
    ////////////////////////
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
              id: RenderingIds.searchAddressId,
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

                      searchTextFormField(),
                      (mainController.isSearchAddressCircleShown)
                          ? const Center(child: CircularProgressIndicator())
                          : searchResults()

                      /////////////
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

  AppBar buildAppBar() {
    return AppBar(
      title: Center(
        child: TextWidget(
          text: 'Edit Address Info'.tr,
          color: AppColors.blackDark,
          fontSize: 18,
          fontWeight: FontWeight.bold,
          textAlign: TextAlign.center,
        ),
      ),
      elevation: 6,
    );
  }

  Widget searchTextFormField() {
    return Container(
        padding: const EdgeInsets.symmetric(horizontal: 10),
        margin: const EdgeInsets.symmetric(horizontal: 15),
        height: 80,
        width: ScreenSizeUtils.getWidthInPercent(context, 80),
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(15),
            color: const Color(0xffF8F8F8)),
        child: TextFormField(
          onChanged: (value) {
            if (value.length > 2) {
              httpClientController.closeSecondaryClient();
              timerService.stopTimer(isGlobalTimer: false);
              /////////////////////////////////////////////////////
              mainController.getAddressByText(
                  isEn: false, query: value, forPagination: false);
            } else {
              mainController.resetSearchAddressResult();
            }
          },
          style: const TextStyle(fontSize: 20, color: Color(0xff1D1D1D)),
          controller: searchController,
          decoration: InputDecoration(
              hintText: "Search".tr,
              contentPadding: const EdgeInsets.all(10),
              hintStyle: const TextStyle(fontSize: 24),
              prefixIcon: const Icon(Icons.search),
              border:
                  OutlineInputBorder(borderRadius: BorderRadius.circular(15))),
        ));
  }

  Widget searchResults() {
    return SizedBox(
      height: ScreenSizeUtils.getHeightInPercent(context, 60),
      width: ScreenSizeUtils.getWidthInPercent(context, 95),
      child: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(
              height: ScreenSizeUtils.getHeightInPercent(context, 50),
              width: ScreenSizeUtils.getWidthInPercent(context, 95),
              child: ListView.separated(
                  controller: scrollController,
                  itemBuilder: (context, index) => InkWell(
                      child: Container(
                          alignment: Alignment.center,
                          padding: const EdgeInsets.all(10),
                          decoration: const BoxDecoration(
                              color: Color.fromARGB(255, 233, 228, 228),
                              borderRadius:
                                  BorderRadius.all(Radius.circular(15))),
                          height: 60,
                          child: InkWell(
                            onLongPress: () {
                              List<UpdateCoordinates> deleteAddressBody = [];
                              for (var element in mainController
                                      .searchAddressResult?[index]
                                      .coordinates ??
                                  []) {
                                deleteAddressBody.add(UpdateCoordinates(
                                    latitude: element.lat,
                                    longitude: element.lon));
                              }

                              showDialog(
                                context: context,
                                builder: (context) => AlertDialog(
                                    actionsAlignment:
                                        MainAxisAlignment.spaceAround,
                                    title: Text(
                                        "Do you Sure To Delete Address".tr),
                                    actions: [
                                      MaterialButton(
                                        onPressed: () {
                                          Get.back();
                                          String query =
                                              '${mainController.searchAddressResult?[index].townAr ?? ""} ${mainController.searchAddressResult?[index].street ?? ""} ${mainController.searchAddressResult?[index].building ?? ""}';
                                          Future.delayed(
                                            const Duration(milliseconds: 600),
                                            () async {
                                              await mainController
                                                  .getAddressByText(
                                                      isEn: false,
                                                      query: query,
                                                      forPagination: false);

                                              mainController
                                                  .deleteAddressWithCoordinate(
                                                      isEn: false,
                                                      index: 0,
                                                      deleteAddressBody:
                                                          deleteAddressBody);
                                            },
                                          );
                                        },
                                        child: Text("Delete".tr),
                                      ),
                                      const SizedBox(
                                        width: 20,
                                      ),
                                      MaterialButton(
                                        onPressed: () {
                                          Get.back();
                                        },
                                        child: Text("Close".tr),
                                      )
                                    ]),
                              );
                            },
                            onTap: () async {
                              mainController.mapCurrentLat = mainController
                                      .searchAddressResult?[index]
                                      .coordinates?[0]
                                      .lat ??
                                  0;
                              mainController.mapCurrentLong = mainController
                                      .searchAddressResult?[index]
                                      .coordinates?[0]
                                      .lon ??
                                  0;
                              mainController.resetMapVars();
                              String query =
                                  '${mainController.searchAddressResult?[index].townAr ?? ""} ${mainController.searchAddressResult?[index].street ?? ""} ${mainController.searchAddressResult?[index].building ?? ""}';
                              await mainController.getAddressByText(
                                  isEn: false,
                                  query: query,
                                  forPagination: false);

                              mainController.searchAddressResult?[0].coordinates
                                  ?.forEach(
                                (element) {
                                  mainController.addNewMarker(
                                      position: LatLng(
                                          element.lat ?? 0, element.lon ?? 0),
                                      isAddNewpolyline: true);
                                },
                              );
                              mainController.saveOldMarkerToUpdateAddress();

                              Get.toNamed(Routes.mapPageForEditAddress,
                                  arguments:
                                      mainController.searchAddressResult?[0]);
                            },
                            child: ListView(
                              padding: const EdgeInsets.only(top: 5),
                              scrollDirection: Axis.horizontal,
                              children: [
                                Text(
                                  mainController.searchAddressResult?[index]
                                              .countryAr ==
                                          null
                                      ? ""
                                      : "${mainController.searchAddressResult?[index].countryAr},",
                                  style: const TextStyle(
                                    color: Colors.black,
                                    fontSize: 18,
                                  ),
                                ),
                                Text(
                                  mainController.searchAddressResult?[index]
                                              .provinceAr ==
                                          null
                                      ? ""
                                      : "${mainController.searchAddressResult?[index].provinceAr},",
                                  style: const TextStyle(
                                    color: Colors.black,
                                    fontSize: 18,
                                  ),
                                ),
                                Text(
                                  mainController.searchAddressResult?[index]
                                              .cityAr ==
                                          null
                                      ? ""
                                      : "${mainController.searchAddressResult?[index].cityAr},",
                                  style: const TextStyle(
                                    color: Colors.black,
                                    fontSize: 18,
                                  ),
                                ),
                                Text(
                                  mainController.searchAddressResult?[index]
                                              .townAr ==
                                          null
                                      ? ""
                                      : "${mainController.searchAddressResult?[index].townAr},",
                                  style: const TextStyle(
                                    color: Colors.black,
                                    fontSize: 18,
                                  ),
                                ),
                                Text(
                                  mainController.searchAddressResult?[index]
                                              .streetAr ==
                                          null
                                      ? ""
                                      : "${mainController.searchAddressResult?[index].streetAr},",
                                  style: const TextStyle(
                                    color: Colors.black,
                                    fontSize: 18,
                                  ),
                                ),
                                Text(
                                  mainController.searchAddressResult?[index]
                                              .buildingAr ==
                                          null
                                      ? ""
                                      : "${mainController.searchAddressResult?[index].buildingAr},",
                                  style: const TextStyle(
                                    color: Colors.black,
                                    fontSize: 18,
                                  ),
                                ),
                              ],
                            ),
                          ))),
                  separatorBuilder: (context, index) =>
                      const SizedBox(height: 10),
                  itemCount: mainController.searchAddressResult?.length ?? 0),
            ),
            Center(
                child: SizedBox(
              width: 40,
              height: 40,
              child: !mainController.isSearchWithPaginationAddressCircleShown
                  ? const SizedBox.shrink()
                  : const CircularProgressIndicator(),
            ))
          ],
        ),
      ),
    );
  }
}
//