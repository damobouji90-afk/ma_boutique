import 'package:flutter/material.dart';

import 'api.dart';
import 'produit_page.dart';

class ProduitsPage extends StatefulWidget {
  const ProduitsPage({super.key});

  @override
  State<ProduitsPage> createState() => _ProduitsPageState();
}

class _ProduitsPageState extends State<ProduitsPage> {
  late Future<List<dynamic>> futursProduits;
  final rechercheController = TextEditingController();
  String categorie = 'Tous';

  static const categories = [
    'Tous',
    'smartphones',
    'laptops',
    'beauty',
    'fragrances',
    'groceries',
  ];

  @override
  void initState() {
    super.initState();
    futursProduits = chargerProduits();
  }

  Future<void> recharger() async {
    final texte = rechercheController.text.trim();
    setState(() {
      if (texte.isNotEmpty) {
        futursProduits = rechercherProduits(texte);
      } else if (categorie != 'Tous') {
        futursProduits = chargerProduitsCategorie(categorie);
      } else {
        futursProduits = chargerProduits();
      }
    });
    await futursProduits;
  }

  void chargerListe() {
    final texte = rechercheController.text.trim();
    setState(() {
      if (texte.isNotEmpty) {
        futursProduits = rechercherProduits(texte);
      } else if (categorie != 'Tous') {
        futursProduits = chargerProduitsCategorie(categorie);
      } else {
        futursProduits = chargerProduits();
      }
    });
  }

  @override
  void dispose() {
    rechercheController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Produits')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 12, 12, 4),
            child: TextField(
              controller: rechercheController,
              decoration: InputDecoration(
                labelText: 'Rechercher un produit',
                border: const OutlineInputBorder(),
                prefixIcon: const Icon(Icons.search),
                suffixIcon: IconButton(
                  icon: const Icon(Icons.clear),
                  onPressed: () {
                    rechercheController.clear();
                    categorie = 'Tous';
                    chargerListe();
                  },
                ),
              ),
              onSubmitted: (_) => chargerListe(),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: DropdownButtonFormField<String>(
              initialValue: categorie,
              decoration: const InputDecoration(
                labelText: 'Catégorie',
                border: OutlineInputBorder(),
              ),
              items: categories
                  .map(
                    (nom) => DropdownMenuItem(
                      value: nom,
                      child: Text(nom),
                    ),
                  )
                  .toList(),
              onChanged: (value) {
                if (value == null) return;
                rechercheController.clear();
                categorie = value;
                chargerListe();
              },
            ),
          ),
          Expanded(
            child: RefreshIndicator(
              onRefresh: recharger,
              child: FutureBuilder<List<dynamic>>(
                future: futursProduits,
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(child: CircularProgressIndicator());
                  }

                  if (snapshot.hasError) {
                    return ListView(
                      children: [
                        const SizedBox(height: 180),
                        Center(
                          child: Text(
                            'Erreur : ${snapshot.error}',
                            textAlign: TextAlign.center,
                          ),
                        ),
                      ],
                    );
                  }

                  final produits = snapshot.data ?? [];
                  if (produits.isEmpty) {
                    return ListView(
                      children: const [
                        SizedBox(height: 180),
                        Center(child: Text('Aucun produit disponible')),
                      ],
                    );
                  }

                  return ListView.builder(
                    itemCount: produits.length,
                    itemBuilder: (context, index) {
                      final produit = produits[index] as Map<String, dynamic>;
                      final num prix = produit['price'] as num;
                      final num stock = produit['stock'] as num;
                      final num rating = (produit['rating'] as num?) ?? 0;

                      return ListTile(
                        leading: Image.network(
                          produit['thumbnail'] as String,
                          width: 56,
                          height: 56,
                          fit: BoxFit.contain,
                          webHtmlElementStrategy:
                              WebHtmlElementStrategy.fallback,
                        ),
                        title: Text(produit['title'] as String),
                        subtitle: Text('${prix.toStringAsFixed(2)} USD'),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(Icons.star, color: Colors.amber),
                            const SizedBox(width: 4),
                            Text(rating.toStringAsFixed(1)),
                            const SizedBox(width: 4),
                            const Icon(Icons.chevron_right),
                          ],
                        ),
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => ProduitPage(
                                titre: produit['title'] as String,
                                prix: prix,
                                image: produit['thumbnail'] as String,
                                stock: stock.toInt(),
                                rating: rating,
                              ),
                            ),
                          );
                        },
                      );
                    },
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
