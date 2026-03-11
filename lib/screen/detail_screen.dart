import 'package:flutter/material.dart';
import '../models/food_list.dart';

class DetailScreen extends StatefulWidget {
  const DetailScreen({super.key});

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  // Controller untuk menangkap jumlah input pesanan [cite: 47]
  final TextEditingController _checkoutController = TextEditingController();
  int _totalHarga = 0; // State untuk menyimpan hasil perhitungan

  @override
  void dispose() {
    _checkoutController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Menangkap data objek Food yang dikirim dari Home Screen [cite: 39]
    final food = ModalRoute.of(context)!.settings.arguments as Food;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Detail Page"), // Sesuai instruksi layout [cite: 52]
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () =>
              Navigator.pop(context), // Tombol kembali ke list [cite: 44]
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Gambar Makanan [cite: 38, 42]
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
                  // Nama dan Kategori [cite: 41]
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

                  // Info Harga dan Kalori [cite: 42]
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
                  // Menampilkan list bahan yang digabung dengan koma [cite: 41, 64]
                  Text(food.ingredients.join(", ")),

                  const SizedBox(height: 30),

                  // Bagian Input Jumlah Pesanan [cite: 47, 66]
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
                      // Teks Harga Total yang akan berubah (Stateful) [cite: 48, 67]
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

                  // Tombol Checkout [cite: 45, 68]
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton(
                      onPressed: () {
                        // Logika hitung total (Konsep Stateful)
                        int jumlah =
                            int.tryParse(_checkoutController.text) ?? 0;

                        setState(() {
                          _totalHarga = jumlah * food.price;
                        });

                        // Pop-up Konfirmasi Pesanan (Tambahan agar lebih profesional)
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
                                  onPressed: () => Navigator.pop(context),
                                  child: const Text("OK"),
                                ),
                              ],
                            ),
                          );
                        } else {
                          // SnackBar jika jumlah belum diisi
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text(
                                "Masukkan jumlah pesanan terlebih dahulu!",
                              ),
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
