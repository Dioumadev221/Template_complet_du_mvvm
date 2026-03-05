import 'package:flutter/material.dart';
import 'package:mvvm_complet/config/app_logger.dart';
import 'package:mvvm_complet/models/user_model.dart';
import '../repository/user_reposiroty.dart';

class UserViewModel extends ChangeNotifier{
  static const String _prefixlog = "[UserViewModel]";
  final UserRepository _userRepository;
  UserViewModel(this._userRepository);
  List<UserModel> _tousLesUtilisateurs = [];
  bool _estEnChargement = false;
  String?_erreurMessage;
  bool get isLoading=>_estEnChargement;
  String? get errorMessage=>_erreurMessage;
  List<UserModel> get tousLesUtilisateur => List.unmodifiable(_tousLesUtilisateurs);

  Future<void> chargerUtilisateur () async {
    AppLogger.info("$_prefixlog = debut de chargement");
    _estEnChargement=true;
    _erreurMessage = null;
    notifyListeners();
    try{
      _tousLesUtilisateurs.clear();
      _tousLesUtilisateurs = await _userRepository.fetchAllUsers();
    }
    catch(e,stackTrace) {
      AppLogger.erreur("$_prefixlog erreur lords du chargement:${e.toString()} => ${stackTrace.toString()}");
      _erreurMessage="erreur lors des chargement des utilisateur";
    } finally {
      _estEnChargement=false;
      notifyListeners();
    }
  }
}