import 'package:flutter/material.dart';
import '../models/food_list.dart';

class DetailScreen extends StatefulWidget {
  const DetailScreen({super.key});

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  final TextEditingController _checkoutController = TextEditingController();
  int _totalHarga = 0;

  @override
  void dispose() {
    _checkoutController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // --- PERBAIKAN ANTI-ERROR ---
    // Mengambil argumen secara aman agar tidak menyebabkan layar merah saat null
    final args = ModalRoute.of(context)!.settings.arguments;

    if (args == null || args is! Food) {
      return const Scaffold(
        body: Center(
          child: Text(
            "Data makanan tidak ditemukan atau aplikasi ter-refresh.",
          ),
        ),
      );
    }

    // Jika data aman, baru masukkan ke variabel food
    final food = args as Food;
    // ----------------------------

    return Scaffold(
      appBar: AppBar(
        title: const Text("Detail Page"),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.network(
              food.image,
              width: double.infinity,
              height: 300,
              fit: BoxFit.cover,
            ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          food.name,
                          style: const TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      Text(
                        food.category,
                        style: const TextStyle(
                          fontSize: 16,
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    "Harga: Rp ${food.price}",
                    style: const TextStyle(
                      fontSize: 18,
                      color: Colors.green,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    "Kalori: ${food.calories} kkal",
                    style: const TextStyle(fontSize: 18),
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    "Deskripsi:",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                  Text(food.description),
                  const SizedBox(height: 16),
                  const Text(
                    "Komposisi:",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                  Text(food.ingredients.join(", ")),
                  const SizedBox(height: 30),

                  // Input Jumlah & Harga Total
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: _checkoutController,
                          keyboardType: TextInputType.number,
                          decoration: const InputDecoration(
                            labelText: 'Jumlah Pesan',
                            border: OutlineInputBorder(),
                            hintText: '0',
                          ),
                        ),
                      ),
                      const SizedBox(width: 20),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          const Text(
                            "Harga Total:",
                            style: TextStyle(fontSize: 14),
                          ),
                          Text(
                            "Rp $_totalHarga",
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),

                  // Tombol Checkout
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton(
                      onPressed: () {
                        int jumlah =
                            int.tryParse(_checkoutController.text) ?? 0;

                        setState(() {
                          _totalHarga = jumlah * food.price;
                        });

                        if (jumlah > 0) {
                          showDialog(
                            context: context,
                            builder: (context) => AlertDialog(
                              title: const Text("Konfirmasi Pesanan"),
                              content: Text(
                                "Anda memesan $jumlah ${food.name}.\nTotal yang harus dibayar: Rp $_totalHarga",
                              ),
                              actions: [
                                TextButton(
                                  onPressed: () {
                                    Navigator.pop(context); // Tutup dialog

                                    // OPSIONAL: Tambah ke list global cartItems jika mau
                                    cartItems.add({
                                      'food': food,
                                      'jumlah': jumlah,
                                      'total': _totalHarga,
                                    });

                                    ScaffoldMessenger.of(context).showSnackBar(
                                      const SnackBar(
                                        content: Text(
                                          "Pesanan anda sudah masuk!",
                                        ),
                                      ),
                                    );
                                  },
                                  child: const Text("OK"),
                                ),
                              ],
                            ),
                          );
                        } else {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text("Masukkan jumlah pesanan!"),
                            ),
                          );
                        }
                      },
                      child: const Text('Checkout'),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
