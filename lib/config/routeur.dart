import 'package:flutter/material.dart';
import '../models/user_model.dart';
import '../views/page_accueil.dart';
import '../views/page_profil.dart';
import '../views/page_route_inconnue.dart';

abstract class Routeur {
  static const String routeInitial = "/";
  static const String routeProfil = "/page-profil";
  static const String routeParametre = "page-parametre";
  static const String routeInconnue = "page-inconnue";

  static Route<dynamic> lesRoutesGenerees(RouteSettings settings) {
    switch (settings.name) {
      case routeInitial:
        return MaterialPageRoute(builder: (context) => const PageAccueil());
      case routeProfil:
        return MaterialPageRoute(
          builder: (context) {
            if (settings.arguments != null && settings.arguments is UserModel) {
              return PageProfil(user: settings.arguments as UserModel);
            } else {
              return PageRouteInconnue(message: "Parametre introuvable");
            }
          },
        );
      default:
        return MaterialPageRoute(
          builder: (context) => PageRouteInconnue(message: "Page introuvable"),
        );
    }
  }
}