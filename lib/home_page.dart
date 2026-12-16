import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'login_page.dart';
import 'my_drawer.dart';
import 'produits_page.dart';

class HomePage extends StatelessWidget {
  final String nom;

  const HomePage({super.key, required this.nom});

  Future<void> seDeconnecter(BuildContext context) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('connecte');
    await prefs.remove('nom');

    if (!context.mounted) return;
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(builder: (_) => const LoginPage()),
      (_) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Ma Boutique')),
      drawer: MyDrawer(nom: nom, onDeconnexion: () => seDeconnecter(context)),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 120,
                height: 120,
                decoration: BoxDecoration(
                  color: const Color(0xFFEAF4DA),
                  borderRadius: BorderRadius.circular(60),
                ),
                child: const Icon(
                  Icons.shopping_bag_outlined,
                  size: 64,
                  color: Color(0xFF83B547),
                ),
              ),
              const SizedBox(height: 24),
              Text(
                'Bonjour, $nom !',
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              const SizedBox(height: 8),
              const Text('Découvrez nos produits'),
              const SizedBox(height: 24),
              FilledButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const ProduitsPage()),
                  );
                },
                style: FilledButton.styleFrom(
                  backgroundColor: const Color(0xFF83B547),
                ),
                child: const Text('Voir les produits'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
