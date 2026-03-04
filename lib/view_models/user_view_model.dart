import 'package:flutter/material.dart';

import '../repository/user_reposiroty.dart';

class UserViewModel extends ChangeNotifier{
  final UserRepository _userRepository;
  UserViewModel(this._userRepository);
}