import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xffffffff),
      bottomNavigationBar: BottomNavigationBar(
          items: [
            BottomNavigationBarItem(icon: Icon(Icons.home,), label: "Home"),
            BottomNavigationBarItem(icon: Icon(Icons.card_travel), label: "Cart"),
            BottomNavigationBarItem(icon: Icon(Icons.favorite),label: "Favorite"),
            BottomNavigationBarItem(icon: Icon(Icons.person),label: "Account")
          ],
          selectedItemColor: Color(0xffFF3951),
          unselectedItemColor: Color(0xff8A8A8A),
          unselectedLabelStyle: TextStyle(color: Color(0xff8A8A8A)),
          showUnselectedLabels: true
      ),
    );
  }
}
