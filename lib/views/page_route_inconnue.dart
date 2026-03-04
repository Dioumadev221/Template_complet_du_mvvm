import 'package:flutter/material.dart';

class PageRouteInconnue extends StatelessWidget {
  final String message;

  const PageRouteInconnue({super.key, required this.message});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Erreur")),
      body: Center(
        child: Text(message),
      ),
    );
  }
}