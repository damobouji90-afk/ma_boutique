import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'home_page.dart';
import 'login_page.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final prefs = await SharedPreferences.getInstance();
  final connecte = prefs.getBool('connecte') ?? false;
  final nom = prefs.getString('nom') ?? '';

  runApp(MaBoutiqueApp(connecte: connecte, nom: nom));
}

class MaBoutiqueApp extends StatelessWidget {
  final bool connecte;
  final String nom;

  const MaBoutiqueApp({
    super.key,
    required this.connecte,
    required this.nom,
  });

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Ma Boutique',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF83B547)),
        useMaterial3: true,
      ),
      home: connecte ? HomePage(nom: nom) : const LoginPage(),
    );
  }
}
