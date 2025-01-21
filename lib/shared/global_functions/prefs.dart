import 'dart:convert';

import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../models/json_serializable.dart';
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

  static Future<void> setLocalStorageData<T extends JsonSerializable>({
    required T infoData,
    required T Function(Map<String, dynamic>)? fromJson,
    required String key,
    int maxNumberOfData = 40,
  }) async {
    List<T> data = getLocalStorageData(fromJson: fromJson!, key: key);

    if (data.length >= maxNumberOfData) {
      data.removeAt(data.length - 1);
      data.insert(0, infoData);
    } else {
      data.insert(0, infoData);
    }

    var infoListToJson = data.map((e) => e.toJson()).toList();

    String encodedData = json.encode(infoListToJson);

    await prefs.setString(key, encodedData);
  }

  static List<T> getLocalStorageData<T extends JsonSerializable>({
    required T Function(Map<String, dynamic>)? fromJson,
    required String key,
  }) {
    final data = prefs.getString(key);

    if (data != null) {
      final decodedData = json.decode(data);
      List<T> infoListFromJson =
          List<T>.from(decodedData.map((e) => fromJson!(e)));

      return infoListFromJson;
    } else {
      return [];
    }
  }

  static Future<void> deleteLocalStorageData<T extends JsonSerializable>({
    required int index,
    required T Function(Map<String, dynamic>) fromJson,
    required String key,
  }) async {
    List<T> data = getLocalStorageData(fromJson: fromJson, key: key);

    data.removeAt(index);

    var infoListToJson = data.map((e) => e.toJson()).toList();

    String encodedData = json.encode(infoListToJson);

    await prefs.setString(key, encodedData);
  }

  static Future<void> deleteAllLocalStorageData({
    required String key,
  }) async {
    await prefs.remove(key);
  }

  static Future<void> deleteAllLocalStorageDataWithId({
    required String key,
    required int id,
  }) async {
    await prefs.remove(key);
  }
}
