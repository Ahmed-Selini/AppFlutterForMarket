import 'package:flutter/material.dart';
import 'package:greed_riverpod_app/models/product.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  _CartScreenState createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  List<Map<String, dynamic>> cartItems = [
    {
      'product': const Product(
        id: '1',
        title: 'MacBook Air M1 13.3" - 8 Go  256 Go SSD',
        descreption: 'Ecran 13.3" QHD+ LED Retina IPS...',
        oldPrice: 3579000,
        price: 3089000,
        imageURL: [
          'assets/product_images/macbook-air-m11.png',
          'assets/product_images/macbook-air-m12.png',
        ],
        category: Category.computer,
      ),
      'quantity': 1,
    },
    {
      'product': const Product(
        id: '2',
        title: 'iPhone 16 - 256 Go 5G',
        descreption: 'Double SIM (Nano-SIM, eSIM)...',
        oldPrice: 5599000,
        price: 5599000,
        imageURL: [
          'assets/product_images/iphone-16-1.png',
          'assets/product_images/iphone-16-2.png',
        ],
        category: Category.smartPhone,
      ),
      'quantity': 2,
    },
  ];

  double get totalPrice {
    return cartItems.fold(0.0, (sum, item) {
      final product = item['product'] as Product;
      final quantity = item['quantity'] as int;
      return sum + (product.price * quantity);
    });
  }

  void updateQuantity(int index, int delta) {
    setState(() {
      cartItems[index]['quantity'] += delta;
      if (cartItems[index]['quantity'] < 1) {
        cartItems[index]['quantity'] = 1;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Cart'),
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back), // Flèche de retour
          onPressed: () {
            // Remplacer la page actuelle par HomeScreen
            Navigator.pushReplacementNamed(
                context, '/home'); // /home est l'URL de votre page d'accueil
          },
        ),
      ),
      body: ListView.builder(
        itemCount: cartItems.length,
        itemBuilder: (context, index) {
          final product = cartItems[index]['product'] as Product;
          final quantity = cartItems[index]['quantity'] as int;

          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            child: ListTile(
              leading: product.imageURL.isNotEmpty
                  ? Image.asset(
                      product.imageURL.first,
                      fit: BoxFit.cover,
                      width: 50,
                      height: 50,
                    )
                  : const Icon(Icons.image_not_supported),
              title: Text(product.title),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'USD ${product.price.toStringAsFixed(2)}',
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.green,
                    ),
                  ),
                  if (product.oldPrice > product.price)
                    Text(
                      'USD ${product.oldPrice.toStringAsFixed(2)}',
                      style: const TextStyle(
                        decoration: TextDecoration.lineThrough,
                        color: Colors.red,
                      ),
                    ),
                ],
              ),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(
                    icon: const Icon(Icons.remove),
                    onPressed: () => updateQuantity(index, -1),
                  ),
                  Text(quantity.toString()),
                  IconButton(
                    icon: const Icon(Icons.add),
                    onPressed: () => updateQuantity(index, 1),
                  ),
                ],
              ),
            ),
          );
        },
      ),
      bottomNavigationBar: Container(
        padding: const EdgeInsets.all(10),
        color: Colors.white,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Total: USD ${totalPrice.toStringAsFixed(2)}',
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 18,
              ),
            ),
            ElevatedButton(
              onPressed: () {
                // Ajouter ici la fonctionnalité de checkout
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.orange,
              ),
              child: const Text('Checkout'),
            ),
          ],
        ),
      ),
    );
  }
}
