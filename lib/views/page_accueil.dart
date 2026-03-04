import 'package:flutter/material.dart';

class PageAccueil extends StatefulWidget {
  const PageAccueil({super.key});

  @override
  State<PageAccueil> createState() => _PageAccueilState();
}

class _PageAccueilState extends State<PageAccueil> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: NestedScrollView(headerSliverBuilder: (context,value) {
        return [
          SliverAppBar(
            pinned: true,
            floating: true,
            expandedHeight: 200,
            flexibleSpace: const FlexibleSpaceBar(
              title: Text("Solde : 10000 F"),
            ),
          )
        ];
      },
        body: ListView(children: [Text("Contenu de la page")],),
      ),

    );
  }
}
