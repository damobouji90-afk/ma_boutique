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

  @override
  void initState() {
    super.initState();
    futursProduits = chargerProduits();
  }

  Future<void> recharger() async {
    setState(() {
      futursProduits = chargerProduits();
    });
    await futursProduits;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Produits')),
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
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => ProduitPage(
                          titre: produit['title'] as String,
                          prix: prix,
                          image: produit['thumbnail'] as String,
                          stock: stock.toInt(),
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
