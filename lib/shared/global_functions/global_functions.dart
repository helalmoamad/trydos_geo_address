import 'package:geolocator/geolocator.dart';
import 'package:permission_handler/permission_handler.dart';

class GlobalFunctions {
  static Future<void> requestLocationPermission() async {
    await Permission.location.isDenied.then((value) async {
      if (value) {
        await Permission.location.request();
      }

      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        await Geolocator.openLocationSettings();
      }
    });
  }
}
