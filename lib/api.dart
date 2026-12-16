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
