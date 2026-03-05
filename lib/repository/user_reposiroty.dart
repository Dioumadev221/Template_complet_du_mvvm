 import '../models/user_model.dart';

abstract class UserRepository {
   Future<UserModel> fetchUserById(int id);
   Future<List<UserModel>> fetchAllUsers();
   Future<int> updateUser(UserModel user);
   Future<int> deleteUser(int id);
 }