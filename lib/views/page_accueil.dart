import 'package:flutter/material.dart';
import 'package:mvvm_complet/view_models/user_view_model.dart';
import 'package:provider/provider.dart';

class PageAccueil extends StatefulWidget {
  const PageAccueil({super.key});

  @override
  State<PageAccueil> createState() => _PageAccueilState();
}

class _PageAccueilState extends State<PageAccueil> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<UserViewModel>().chargerUtilisateur();
    });
  }

  @override
  Widget build(BuildContext context) {
    final userViewModel = context.watch<UserViewModel>();
    return Scaffold(
      body: NestedScrollView(
        headerSliverBuilder: (context, value) {
          return [
            SliverAppBar(
              pinned: true,
              floating: true,
              expandedHeight: 200,
              flexibleSpace: const FlexibleSpaceBar(
                title: Text("Page d'accueil"),
                centerTitle: true,
              ),
            ),
          ];
        },
        body: _buildBody(context, userViewModel),
      ),
    );
  }

  Widget _buildBody(BuildContext context, UserViewModel userViewModel) {
    if (userViewModel.isLoading) {
      return const Center(child: CircularProgressIndicator());
    } else if (userViewModel.errorMessage != null) {
      return Center(
        child: Text(userViewModel.errorMessage ?? "Erreur inconnue"),
      );
    } else {
      return ListView.builder(
        itemCount: userViewModel.tousLesUtilisateur.length,
        itemBuilder: (context, index) {
          final user = userViewModel.tousLesUtilisateur[index];
          return Card(
            child: ListTile(
              leading: CircleAvatar(
                backgroundImage: NetworkImage(
                  "https://i.pravatar.cc/150?img=${user.identifiant}",
                ),
              ),
              title: Text(user.fullname),
              subtitle: Text(user.numberPhone),
            ),
          );
        },
      );
    }
  }
}