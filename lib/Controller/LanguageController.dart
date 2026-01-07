import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'dart:ui';

class LanguageController extends GetxController {
  final box = GetStorage();

  void changeLanguage(String langCode, String countryCode) {
    Locale locale = Locale(langCode, countryCode);
    Get.updateLocale(locale);

    // حفظ اللغة
    box.write('lang', langCode);
    box.write('country', countryCode);
  }
}
