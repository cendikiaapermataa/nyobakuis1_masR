import 'package:flutter/material.dart';
import '../models/food_list.dart';
import 'cart_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    // Mengambil nama user yang dikirim dari LoginScreen
    final String namaUser =
        ModalRoute.of(context)?.settings.arguments as String? ?? "User";

    return Scaffold(
      appBar: AppBar(
        title: const Text('Food Shop'),
        actions: [
          // 1. Tombol Ikon Keranjang
          IconButton(
            icon: const Icon(Icons.shopping_cart),
            tooltip: 'Keranjang',
            onPressed: () {
              Navigator.pushNamed(context, '/cart');
            },
          ),
          // 2. Tombol Ikon Logout
          IconButton(
            icon: const Icon(Icons.logout),
            tooltip: 'Logout',
            onPressed: () {
              Navigator.pushReplacementNamed(context, '/');
            },
          ),
        ],
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header Sapaan sesuai mockup
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Text(
              'Selamat datang $namaUser',
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
          ),

          // Daftar Makanan menggunakan ListView
          Expanded(
            child: ListView.builder(
              itemCount: dummyFoods.length,
              itemBuilder: (context, index) {
                final dataFood = dummyFoods[index];
                return Card(
                  margin: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 8,
                  ),
                  elevation: 2,
                  child: ListTile(
                    leading: ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: Image.network(
                        dataFood.image,
                        width: 60,
                        height: 60,
                        fit: BoxFit.cover,
                      ),
                    ),
                    title: Text(
                      dataFood.name,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(dataFood.category),
                        Text(
                          "Rp ${dataFood.price}",
                          style: const TextStyle(
                            color: Colors.green,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                    // PERBAIKAN: Tombol Pesan sekarang aktif (biru) dan bisa diklik
                    trailing: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blue, // Warna biru
                        foregroundColor: Colors.white, // Teks putih
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      onPressed: () {
                        // Navigasi ke Halaman Detail saat tombol diklik
                        Navigator.pushNamed(
                          context,
                          '/FoodDetail',
                          arguments: dataFood,
                        );
                      },
                      child: const Text("Pesan"),
                    ),
                    onTap: () {
                      // Navigasi juga aktif jika area ListTile diklik
                      Navigator.pushNamed(
                        context,
                        '/FoodDetail',
                        arguments: dataFood,
                      );
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
