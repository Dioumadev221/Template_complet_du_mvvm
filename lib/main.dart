import 'package:flutter/material.dart';
import 'package:mvvm_complet/core/app_state/app_state.dart';
import 'package:mvvm_complet/core/constant/app_constants.dart';
import 'package:mvvm_complet/repository/api_user_repository.dart';
import 'package:mvvm_complet/repository/user_reposiroty.dart';
import 'package:mvvm_complet/view_models/user_view_model.dart';
import 'package:mvvm_complet/views/page_route_inconnue.dart';
import 'package:provider/provider.dart';

import 'config/routeur.dart';
import 'core/theme/theme_perso.dart';
void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  AppState appState = AppState();
  await appState.initialiser();

  ApiUserRepository apiUserRepository = ApiUserRepository();

  runApp(
    MultiProvider(providers: [
      ChangeNotifierProvider <AppState>.value(value: appState,),
      ChangeNotifierProvider <UserViewModel>(
        create: (context) => UserViewModel(apiUserRepository),
      ),
    ],
      builder: (context,child) {
        return const MonAppli();
      },
    )
  );
}

class MonAppli extends StatelessWidget {
  const MonAppli({super.key});

  @override
  Widget build(BuildContext context) {
    final appState = context.watch<AppState>();
    return MaterialApp(
      title: AppConstants.titreApplication,
      debugShowCheckedModeBanner: false,
      initialRoute: Routeur.routeInitial,
      onGenerateRoute: Routeur.lesRoutesGenerees,
      onUnknownRoute: (settings) => MaterialPageRoute(
        builder: (context) => PageRouteInconnue(message: "Page introuvable"),
      ),
      theme: ThemePerso.modeClaire,
      darkTheme: ThemePerso.modeSombre,
      themeMode: appState.themeMode,
    );
  }
}