import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../constants/settings_constants.dart';
import '../constants/prefs_keys.dart';

class PrefsFunctions {
  static SharedPreferences prefs = Get.find<SharedPreferences>();

  static Future<void> reloadPrefs() async {
    await prefs.reload();
  }

  static Future<void> setLanLocal({required String lanLocal}) async {
    await prefs.setString(PrefsKeys.lang, lanLocal);
  }

  static String getLanLocal() {
    String lanLocal = prefs.getString(PrefsKeys.lang) ?? SettingsConstants.ara;

    return lanLocal;
  }
}
