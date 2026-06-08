import 'package:flutter/material.dart';
import 'package:greed_riverpod_app/Screens/explore_screen.dart';
import 'package:greed_riverpod_app/Screens/home_screen.dart';
import 'package:greed_riverpod_app/screens/cart_screen.dart';

import 'package:greed_riverpod_app/screens/profil_screen.dart';

class Tabes extends StatefulWidget {
  const Tabes({super.key, required String title});

  @override
  State<Tabes> createState() => _TabesState();
}

class _TabesState extends State<Tabes> {
  int indexSelected = 0;
  List<Widget> listWidget = [
    const Home_screen(),
    const Explore_screen(),
    const CartScreen(),
    const Profile_screen()
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: indexSelected,
        onTap: (value) {
          setState(() {
            indexSelected = value;
          });
        },
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.black,
        backgroundColor: Colors.white,
        unselectedItemColor: Colors.black54,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.explore), label: 'Explore'),
          BottomNavigationBarItem(
              icon: Icon(Icons.card_giftcard), label: 'Card'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile')
        ],
      ),
      body: listWidget.elementAt(indexSelected),
    );
  }
}
