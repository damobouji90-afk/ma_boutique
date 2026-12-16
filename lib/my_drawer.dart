import 'package:flutter/material.dart';

import 'apropos_page.dart';
import 'produits_page.dart';

class MyDrawer extends StatelessWidget {
  final String nom;
  final VoidCallback onDeconnexion;

  const MyDrawer({
    super.key,
    required this.nom,
    required this.onDeconnexion,
  });

  void fermerPuis(BuildContext context, Widget page) {
    Navigator.pop(context);
    Navigator.push(context, MaterialPageRoute(builder: (_) => page));
  }

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            UserAccountsDrawerHeader(
              accountName: Text(nom),
              accountEmail: null,
              currentAccountPicture: CircleAvatar(
                backgroundColor: Colors.white,
                child: Image.asset('assets/logo.png', width: 52),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.home),
              title: const Text('Accueil'),
              onTap: () => Navigator.pop(context),
            ),
            ListTile(
              leading: const Icon(Icons.shopping_bag),
              title: const Text('Produits'),
              onTap: () => fermerPuis(context, const ProduitsPage()),
            ),
            ListTile(
              leading: const Icon(Icons.info),
              title: const Text('À propos'),
              onTap: () => fermerPuis(context, const AproposPage()),
            ),
            const Spacer(),
            const Divider(),
            ListTile(
              leading: const Icon(Icons.logout),
              title: const Text('Déconnexion'),
              onTap: onDeconnexion,
            ),
          ],
        ),
      ),
    );
  }
}
