import 'package:flutter/material.dart';
import 'screen/login_screen.dart';
import 'screen/home_screen.dart';
import 'screen/detail_screen.dart';
import 'screen/cart_screen.dart'; // Import file baru untuk keranjang

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Kuis Mobile',
      // initialRoute menentukan halaman mana yang pertama kali muncul
      initialRoute: '/',
      routes: {
        '/': (context) => const LoginScreen(),
        '/homeScreen': (context) => const HomeScreen(),
        '/FoodDetail': (context) => const DetailScreen(),
        '/cart': (context) =>
            const CartScreen(), // Rute tambahan untuk keranjang
      },
    );
  }
}
