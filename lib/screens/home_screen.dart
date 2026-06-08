import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:greed_riverpod_app/provider/product_provider.dart';
import 'package:greed_riverpod_app/screens/ProductDetailPage.dart';

// ignore: camel_case_types
class Home_screen extends ConsumerWidget {
  const Home_screen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final allProduct = ref.watch(productProvider);
    return Scaffold(
        appBar: AppBar(
          title: const Text('Luxe Shope'),
        ),
        body: Padding(
            padding: const EdgeInsets.all(10),
            child: GridView.builder(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 10,
                crossAxisSpacing: 10,
                childAspectRatio: 0.9,
              ),
              itemCount: allProduct.length,
              itemBuilder: (context, index) {
                return GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>
                            ProductDetailPage(product: allProduct[index]),
                      ),
                    );
                  },
                  child: Container(
                    color: Colors.white,
                    child: Column(
                      children: [
                        Image.asset(
                          allProduct[index].imageURL[0],
                          width: 100,
                          height: 100,
                        ),
                        Center(child: Text(allProduct[index].title)),
                        Center(
                            child: Text('Prix : ${allProduct[index].price}')),
                        Expanded(
                          child: TextButton(
                            onPressed: () {
                              // Logique pour ajouter au panier
                            },
                            child: const Text(
                              'Ajouter au carte',
                              style: TextStyle(
                                color: Colors.teal,
                                decoration:
                                    TextDecoration.underline, // Effet de lien
                                fontSize: 16,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            )));
  }
}
