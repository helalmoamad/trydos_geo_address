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
    await prefs.setString(PrefsKeys.langKey, lanLocal);
  }

  static String getLanLocal() {
    String lanLocal =
        prefs.getString(PrefsKeys.langKey) ?? SettingsConstants.ara;

    return lanLocal;
  }

  static Future<void> setCountryEnLocal({required String countryEn}) async {
    await prefs.setString(PrefsKeys.countryEnKey, countryEn);
  }

  static String? getCountryEnLocal() {
    String? countryEn = prefs.getString(PrefsKeys.countryEnKey);

    return countryEn;
  }

  static Future<void> setCountryArLocal({required String countryAr}) async {
    await prefs.setString(PrefsKeys.countryArKey, countryAr);
  }

  static String? getCountryArLocal() {
    String? countryAr = prefs.getString(PrefsKeys.countryArKey);

    return countryAr;
  }

  static Future<void> setProvinceEnLocal({required String provinceEn}) async {
    await prefs.setString(PrefsKeys.provinceEnKey, provinceEn);
  }

  static String? getProvinceEnLocal() {
    String? provinceEn = prefs.getString(PrefsKeys.provinceEnKey);

    return provinceEn;
  }

  static Future<void> setProvinceArLocal({required String provinceAr}) async {
    await prefs.setString(PrefsKeys.provinceArKey, provinceAr);
  }

  static String? getProvinceArLocal() {
    String? provinceAr = prefs.getString(PrefsKeys.provinceArKey);

    return provinceAr;
  }

  static Future<void> setCitiesEnLocal({required String citiesEn}) async {
    await prefs.setString(PrefsKeys.citiesEnKey, citiesEn);
  }

  static String? getCitiesEnLocal() {
    String? citiesEn = prefs.getString(PrefsKeys.citiesEnKey);

    return citiesEn;
  }

  static Future<void> setCitiesArLocal({required String citiesAr}) async {
    await prefs.setString(PrefsKeys.citiesArKey, citiesAr);
  }

  static String? getCitiesArLocal() {
    String? citiesAr = prefs.getString(PrefsKeys.citiesArKey);

    return citiesAr;
  }

  static Future<void> setTownsEnLocal({required String townsEn}) async {
    await prefs.setString(PrefsKeys.townsEnKey, townsEn);
  }

  static String? getTownsEnLocal() {
    String? townsEn = prefs.getString(PrefsKeys.townsEnKey);

    return townsEn;
  }

  static Future<void> setTownsArLocal({required String townsAr}) async {
    await prefs.setString(PrefsKeys.townsArKey, townsAr);
  }

  static String? getTownsArLocal() {
    String? townsAr = prefs.getString(PrefsKeys.townsArKey);

    return townsAr;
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

  static Future<void> setLastCoordinate(
      {required List<String> coordinates}) async {
    await prefs.setStringList(PrefsKeys.lastCoordinateKey, coordinates);
  }

  static List<String> getLastCoordinate() {
    List<String>? data = prefs.getStringList(PrefsKeys.lastCoordinateKey);
    return data ?? [];
  }
}
