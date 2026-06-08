import 'package:flutter/material.dart';
import 'package:greed_riverpod_app/models/product.dart';

class ProductDetailPage extends StatefulWidget {
  final Product product;

  const ProductDetailPage({super.key, required this.product});

  @override
  _ProductDetailPageState createState() => _ProductDetailPageState();
}

class _ProductDetailPageState extends State<ProductDetailPage> {
  bool _isExpanded =
      false; // Variable pour contrôler l'état d'affichage de la description

  // Fonction pour obtenir le nom lisible de la catégorie
  String _getCategoryName(Category category) {
    switch (category) {
      case Category.smartPhone:
        return 'Smartphone';
      case Category.smartWatch:
        return 'SmartWatch';
      case Category.computer:
        return 'Computer';
      case Category.smartTV:
        return 'Smart TV';
      case Category.accessoire:
        return 'Accessoire';
      default:
        return '';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Détail produit'),
        backgroundColor: Colors.teal,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Affichage de l'image principale avec effet visuel
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.asset(
                widget.product.imageURL.first,
                fit: BoxFit.cover,
                width: double.infinity,
                height: 220,
              ),
            ),
            const SizedBox(height: 20),
            // Titre et description du produit
            Text(
              widget.product.title,
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Colors.teal,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              _isExpanded
                  ? widget.product.descreption
                  : '${widget.product.descreption.substring(0, 100)}...', // Affiche une partie de la description si elle n'est pas étendue
              style: const TextStyle(fontSize: 16, color: Colors.black54),
            ),
            const SizedBox(height: 10),
            GestureDetector(
              onTap: () {
                setState(() {
                  _isExpanded = !_isExpanded; // Toggle l'état d'affichage
                });
              },
              child: Text(
                _isExpanded ? 'Lire moins' : 'Lire plus',
                style: const TextStyle(
                    color: Colors.teal, fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(height: 10),
            // Affichage de la catégorie du produit
            Text(
              'Catégorie : ${_getCategoryName(widget.product.category)}',
              style: const TextStyle(fontSize: 16, color: Colors.teal),
            ),
            const SizedBox(height: 20),
            // Prix
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Prix : ${widget.product.price.toString()} TND',
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.green,
                  ),
                ),
                if (widget.product.oldPrice > widget.product.price)
                  Text(
                    'Ancien prix : ${widget.product.oldPrice.toString()} TND',
                    style: const TextStyle(
                      fontSize: 16,
                      color: Colors.red,
                      decoration: TextDecoration.lineThrough,
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 20),
            // Boutons d'action
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Bouton Ajouter au panier
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.teal,
                      padding: const EdgeInsets.symmetric(
                        vertical: 12,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    icon: const Icon(
                      Icons.shopping_cart, // Icône du panier
                      color: Colors.white,
                    ),
                    label: const Text(
                      'Ajouter au panier',
                      style: TextStyle(fontSize: 16, color: Colors.white),
                    ),
                  ),
                ),
                const SizedBox(width: 10), // Espace entre les boutons
                // Bouton Ajouter aux favoris
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.teal,
                      padding: const EdgeInsets.symmetric(
                        vertical: 12,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    icon: const Icon(
                      Icons.favorite, // Icône du cœur
                      color: Colors.white,
                    ),
                    label: const Text(
                      'Ajouter aux favoris',
                      style: TextStyle(fontSize: 16, color: Colors.white),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
