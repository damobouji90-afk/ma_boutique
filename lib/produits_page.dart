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
    setState(() {
      futursProduits = chargerProduits();
      categorie = 'Tous';
    });
    await futursProduits;
  }

  Future<void> rechercher() async {
    final controller = TextEditingController();
    final texte = await showDialog<String>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Rechercher un produit'),
        content: TextField(
          controller: controller,
          autofocus: true,
          decoration: const InputDecoration(
            hintText: 'Exemple : phone',
          ),
          onSubmitted: (value) => Navigator.pop(context, value),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Annuler'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, controller.text),
            child: const Text('Rechercher'),
          ),
        ],
      ),
    );

    controller.dispose();
    if (!mounted || texte == null || texte.trim().isEmpty) return;

    setState(() {
      categorie = 'Recherche';
      futursProduits = rechercherProduits(texte.trim());
    });
  }

  void choisirCategorie(String value) {
    setState(() {
      categorie = value;
      futursProduits =
          value == 'Tous' ? chargerProduits() : chargerProduitsCategorie(value);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(categorie == 'Tous' ? 'Produits' : 'Produits - $categorie'),
        actions: [
          IconButton(
            tooltip: 'Rechercher',
            icon: const Icon(Icons.search),
            onPressed: rechercher,
          ),
          PopupMenuButton<String>(
            tooltip: 'Catégorie',
            icon: const Icon(Icons.filter_list),
            onSelected: choisirCategorie,
            itemBuilder: (context) => categories
                .map(
                  (nom) => PopupMenuItem(
                    value: nom,
                    child: Text(nom),
                  ),
                )
                .toList(),
          ),
        ],
      ),
      body: RefreshIndicator(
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
                    webHtmlElementStrategy: WebHtmlElementStrategy.fallback,
                  ),
                  title: Text(produit['title'] as String),
                  subtitle: Text('${prix.toStringAsFixed(2)} USD'),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.star, color: Colors.amber, size: 18),
                      const SizedBox(width: 4),
                      Text(rating.toStringAsFixed(1)),
                      const SizedBox(width: 8),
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
    );
  }
}
