import 'package:flutter/material.dart';
import '../models/food_list.dart';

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
          // Tombol Ikon Keranjang
          IconButton(
            icon: const Icon(Icons.shopping_cart),
            tooltip: 'Lihat Keranjang',
            onPressed: () {
              Navigator.pushNamed(context, '/cart');
            },
          ),
          // MODIFIKASI: Tombol Logout dengan Pop-up Konfirmasi
          IconButton(
            icon: const Icon(Icons.logout),
            tooltip: 'Logout',
            onPressed: () {
              showDialog(
                context: context,
                builder: (context) => AlertDialog(
                  title: const Text("Konfirmasi Logout"),
                  content: const Text(
                    "Apakah anda yakin ingin keluar dari aplikasi?",
                  ),
                  actions: [
                    // Tombol Batal
                    TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: const Text("Batal"),
                    ),
                    // Tombol Yakin
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.red,
                      ),
                      onPressed: () {
                        Navigator.pop(context); // Tutup dialog
                        Navigator.pushReplacementNamed(
                          context,
                          '/',
                        ); // Ke Login
                      },
                      child: const Text(
                        "Keluar",
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Text(
              'Selamat datang $namaUser',
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
          ),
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
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon: const Icon(
                            Icons.add_shopping_cart,
                            color: Colors.orange,
                          ),
                          tooltip: 'Tambah ke Keranjang',
                          onPressed: () {
                            final TextEditingController _qtyController =
                                TextEditingController(text: "1");

                            showDialog(
                              context: context,
                              builder: (context) => AlertDialog(
                                title: Text("Jumlah: ${dataFood.name}"),
                                content: TextField(
                                  controller: _qtyController,
                                  autofocus: true,
                                  keyboardType: TextInputType.number,
                                  decoration: const InputDecoration(
                                    labelText: "Mau pesan berapa porsi?",
                                    border: OutlineInputBorder(),
                                  ),
                                ),
                                actions: [
                                  TextButton(
                                    onPressed: () => Navigator.pop(context),
                                    child: const Text("Batal"),
                                  ),
                                  ElevatedButton(
                                    onPressed: () {
                                      int qty =
                                          int.tryParse(_qtyController.text) ??
                                          1;
                                      if (qty > 0) {
                                        setState(() {
                                          cartItems.add({
                                            'food': dataFood,
                                            'jumlah': qty,
                                            'total': dataFood.price * qty,
                                          });
                                        });
                                        Navigator.pop(context);
                                        ScaffoldMessenger.of(
                                          context,
                                        ).showSnackBar(
                                          SnackBar(
                                            content: Text(
                                              "$qty ${dataFood.name} masuk keranjang",
                                            ),
                                            duration: const Duration(
                                              seconds: 1,
                                            ),
                                          ),
                                        );
                                      }
                                    },
                                    child: const Text("Tambah"),
                                  ),
                                ],
                              ),
                            );
                          },
                        ),
                        ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.blue,
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(horizontal: 12),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                          onPressed: () {
                            Navigator.pushNamed(
                              context,
                              '/FoodDetail',
                              arguments: dataFood,
                            );
                          },
                          child: const Text("Pesan"),
                        ),
                      ],
                    ),
                    onTap: () {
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
