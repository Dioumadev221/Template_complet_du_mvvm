import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:mvvm_complet/config/app_logger.dart';
import 'package:mvvm_complet/core/constant/app_constants.dart';

class ApiServices {
  ApiServices._();
  static const String _prefixlog = "[ApiService]";
 static Future<List<dynamic>> getUsers() async {
   try{
     AppLogger.info("$_prefixlog = debut de recuperation des utilisateur");
     final reponse = await http.get(Uri.parse(AppConstants.baseUrl));
     if(reponse.statusCode==200) {
       AppLogger.info("$_prefixlog = utilisateur recupere avec succee");
       AppLogger.info("$_prefixlog = ${reponse.body}");
       return jsonDecode(reponse.body);
     }else {
       throw Exception("Erreur de recuperation");
     }
   }
   catch(e,stackTrace){
     AppLogger.erreur("$_prefixlog = lors de la recuperation des utilisateurs : ${e.toString()} == ${stackTrace.toString()}");
     rethrow;
   }
 }

}