import 'package:get/get.dart';

class AppTranslation extends Translations {
  @override
  Map<String, Map<String, String>> get keys => {
    'en_US': {
      'settings': 'Settings',
      'language': 'Language',
      'orders': 'orders',
      'Offers': 'Offers',
      'dark_mode': 'Dark Mode',
      'logout': 'Logout',
      'home': 'Home',
      'View_Details': 'View Details',

    },
    'ar_SA': {
      'View_Details': 'عرض التفاصيل',
      'settings': 'الإعدادات',
      'language': 'اللغة',
      'dark_mode': 'الوضع الداكن',
      'logout': 'تسجيل الخروج',
      'home': 'الرئيسية',
      'Offers': 'العروض',
      'orders': 'الطلبات',
    },
  };
}
