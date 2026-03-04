import 'package:flutter/material.dart';
import 'package:mvvm_complet/core/constant/app_constants.dart';

import '../preferences/app_preferences.dart';

class AppState extends ChangeNotifier{
  static final AppState _instance = AppState._internal();
  AppState._internal();
  factory AppState() => _instance;
  bool _estEnModeSombre = false;
  bool get estEnModeSombre => _estEnModeSombre;
  ThemeMode? themeMode;
  void update(VoidCallback callback) {
    callback();
    notifyListeners();
  }

  Future <void> initialiser () async {
    await AppPreferences.init();
    notifyListeners();
  }
  void basculerModeSomber() {
    _estEnModeSombre = !_estEnModeSombre;
    String themePref = _estEnModeSombre?AppConstants.themeSombre:AppConstants.themeClaire;
    AppPreferences.prefs.setString(AppConstants.cleTheme, themePref);
    themeMode=themeChoisi();
    notifyListeners();
  }
  ThemeMode themeChoisi() {
    String? themePref = AppPreferences.getString(AppConstants.cleTheme);
    if(themePref == AppConstants.themeSombre) {
      return ThemeMode.dark;
    }
    else if(themePref == AppConstants.themeClaire) {
      return ThemeMode.light;
    }else {
      return ThemeMode.system;
    }
  }
}