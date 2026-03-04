import 'package:flutter/material.dart';
import 'package:mvvm_complet/models/user_model.dart';

class PageProfil extends StatefulWidget {
  const PageProfil({super.key,required this.user});
  final UserModel user;

  @override
  State<PageProfil> createState() => _PageProfilState();
}

class _PageProfilState extends State<PageProfil> {
  @override
  Widget build(BuildContext context) {
    return Scaffold();
  }
}
