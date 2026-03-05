import 'package:mvvm_complet/config/app_logger.dart';
import 'package:mvvm_complet/models/user_model.dart';
import 'package:mvvm_complet/repository/user_reposiroty.dart';

import '../core/services/api_service.dart';
import '../dtos/user_dto.dart';

class ApiUserRepository extends UserRepository {
  static const String _prefixlog = "[ApiUserRepository]";

  @override
  Future<int> deleteUser(int id) {
    // TODO: implement deleteUser
    throw UnimplementedError();
  }

  @override
  Future<List<UserModel>> fetchAllUsers() async {
    try {
      // 1. Récupérer les données brutes
      final List<dynamic> data = await ApiServices.getUsers();

      // 2. Convertir en List<UserDto> (Correction : data au lieu de resultat)
      final List<UserDto> userDtos = data
          .map((e) => UserDto.fromJson(e))
          .toList();

      // 3. Convertir la liste de Dto en liste de Model
      final List<UserModel> users = userDtos.map((e) {
        return UserModel(
          identifiant: e.id,
          domicile: e.adresse,
          fullname: e.nomComplet,
          dateInscription: e.dateInscription,
          numberPhone: e.numeroTelephone,
        );
      }).toList();

      // Correction : _prefixlog (minuscule)
      AppLogger.info("$_prefixlog => Utilisateur recuperer avec succees ");

      return users;
    } catch (e, stacktrace) {
      AppLogger.erreur(
          "$_prefixlog => probleme de recuperation des utilisateurs : ${e.toString()} && ${stacktrace.toString()}");
      rethrow;
    }
  }

  @override
  Future<UserModel> fetchUserById(int id) {
    // TODO: implement fetchUserById
    throw UnimplementedError();
  }

  @override
  Future<int> updateUser(UserModel user) {
    // TODO: implement updateUser
    throw UnimplementedError();
  }
}
