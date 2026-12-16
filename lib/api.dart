import 'dart:convert';

import 'package:http/http.dart' as http;

Future<List<dynamic>> chargerProduits() async {
  final reponse = await http.get(
    Uri.parse('https://dummyjson.com/products?limit=20'),
  );

  if (reponse.statusCode != 200) {
    throw Exception('Impossible de charger les produits');
  }

  final donnees = jsonDecode(reponse.body) as Map<String, dynamic>;
  return donnees['products'] as List<dynamic>;
}

Future<List<dynamic>> rechercherProduits(String recherche) async {
  final reponse = await http.get(
    Uri.parse(
      'https://dummyjson.com/products/search?q=${Uri.encodeQueryComponent(recherche)}',
    ),
  );

  if (reponse.statusCode != 200) {
    throw Exception('Impossible de rechercher les produits');
  }

  final donnees = jsonDecode(reponse.body) as Map<String, dynamic>;
  return donnees['products'] as List<dynamic>;
}

Future<List<dynamic>> chargerProduitsCategorie(String categorie) async {
  final reponse = await http.get(
    Uri.parse(
      'https://dummyjson.com/products/category/${Uri.encodeComponent(categorie)}',
    ),
  );

  if (reponse.statusCode != 200) {
    throw Exception('Impossible de charger cette catégorie');
  }

  final donnees = jsonDecode(reponse.body) as Map<String, dynamic>;
  return donnees['products'] as List<dynamic>;
}
