import 'package:flutter/material.dart';

class ProduitPage extends StatefulWidget {
  final String titre;
  final num prix;
  final String image;
  final int stock;
  final num rating;

  const ProduitPage({
    super.key,
    required this.titre,
    required this.prix,
    required this.image,
    required this.stock,
    this.rating = 0,
  });

  @override
  State<ProduitPage> createState() => _ProduitPageState();
}

class _ProduitPageState extends State<ProduitPage> {
  int quantite = 1;

  void diminuer() {
    if (quantite > 1) {
      setState(() => quantite--);
    }
  }

  void augmenter() {
    if (quantite < widget.stock) {
      setState(() => quantite++);
    }
  }

  @override
  Widget build(BuildContext context) {
    final total = quantite * widget.prix;

    return Scaffold(
      appBar: AppBar(title: const Text('Produit')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 500),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Container(
                  height: 230,
                  alignment: Alignment.center,
                  color: Colors.grey.shade100,
                  child: Image.network(
                    widget.image,
                    height: 210,
                    fit: BoxFit.contain,
                    webHtmlElementStrategy: WebHtmlElementStrategy.fallback,
                  ),
                ),
                const SizedBox(height: 20),
                Text(
                  widget.titre,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  '${widget.prix.toStringAsFixed(2)} USD',
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 8),
                Text(
                  'Stock : ${widget.stock}',
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.star, color: Colors.amber),
                    const SizedBox(width: 4),
                    Text(widget.rating.toStringAsFixed(1)),
                  ],
                ),
                const SizedBox(height: 24),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    IconButton.filled(
                      onPressed: quantite > 1 ? diminuer : null,
                      icon: const Icon(Icons.remove),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 24),
                      child: Text(
                        '$quantite',
                        style: const TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    IconButton.filled(
                      onPressed: quantite < widget.stock ? augmenter : null,
                      icon: const Icon(Icons.add),
                    ),
                  ],
                ),
                const SizedBox(height: 24),
                Text(
                  'Total : ${total.toStringAsFixed(2)} USD',
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 16),
                FilledButton(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          '$quantite × ${widget.titre} ajouté(s) au panier',
                        ),
                      ),
                    );
                  },
                  child: const Text('Ajouter au panier'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
