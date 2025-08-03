import 'package:get/get.dart';

class AppTranslations extends Translations {
  @override
  Map<String, Map<String, String>> get keys => {
    'ar': {
      'settings': 'الإعدادات',
      'language': 'اللغة',
      'logout': 'تسجيل الخروج',
      'select_language': 'اختيار اللغة',
      'light': 'فاتح',
      'dark': 'داكن',
      'display_options': 'خيارات العرض',
      'profile': 'الملف الشخصي',
      // أضف بقية الترجمات هنا
    },
    'en': {
      'settings': 'Settings',
      'dark_mode': 'Dark Mode',
      'language': 'Language',
      'logout': 'Logout',
      'select_language': 'Select Language',
      'light': 'Light',
      'dark': 'Dark',
      'display_options': 'Display Options',
      'profile': 'Profile',
      // أضف بقية الترجمات هنا
    },
  };
}
