import 'package:mvvm_complet/config/app_logger.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AppPreferences {
  static late  SharedPreferences prefs;
   static Future <void> init() async {
     AppLogger.info("Initialisatione des preferences de l'application");
    prefs = await SharedPreferences.getInstance();
    AppLogger.info("Initialisation avec succée");
  }
  static String? getString(String key) {
     final result = prefs.getString(key);
     return result;
  }
}