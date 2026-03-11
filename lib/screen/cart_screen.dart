import 'package:flutter/material.dart';
import '../models/food_list.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  @override
  Widget build(BuildContext context) {
    // Menghitung total seluruh belanjaan
    int grandTotal = cartItems.fold(
      0,
      (sum, item) => sum + (item['total'] as int),
    );

    return Scaffold(
      appBar: AppBar(title: const Text("Keranjang Belanja")),
      body: cartItems.isEmpty
          ? const Center(child: Text("Keranjang Kosong"))
          : Column(
              children: [
                Expanded(
                  child: ListView.builder(
                    itemCount: cartItems.length,
                    itemBuilder: (context, index) {
                      final item = cartItems[index];
                      final Food food = item['food'];
                      return ListTile(
                        leading: Image.network(food.image, width: 50),
                        title: Text(food.name),
                        subtitle: Text(
                          "${item['jumlah']} porsi - Rp ${item['total']}",
                        ),
                        trailing: IconButton(
                          icon: const Icon(Icons.delete, color: Colors.red),
                          onPressed: () {
                            setState(() {
                              cartItems.removeAt(index);
                            });
                          },
                        ),
                      );
                    },
                  ),
                ),
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(color: Colors.grey[200]),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            "Total Pembayaran:",
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            "Rp $grandTotal",
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Colors.green,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: () {
                            // Dialog Detail Checkout
                            showDialog(
                              context: context,
                              builder: (context) => AlertDialog(
                                title: const Text("Detail Pesanan"),
                                content: Text(
                                  "Total Item: ${cartItems.length}\nTotal Bayar: Rp $grandTotal",
                                ),
                                actions: [
                                  TextButton(
                                    onPressed: () {
                                      Navigator.pop(context); // Tutup dialog
                                      setState(() {
                                        cartItems
                                            .clear(); // Kosongkan keranjang
                                      });
                                      // Notifikasi Akhir
                                      ScaffoldMessenger.of(
                                        context,
                                      ).showSnackBar(
                                        const SnackBar(
                                          content: Text(
                                            "Pesanan anda sudah masuk, mohon tunggu!",
                                          ),
                                        ),
                                      );
                                    },
                                    child: const Text("OK"),
                                  ),
                                ],
                              ),
                            );
                          },
                          child: const Text("Checkout Sekarang"),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
    );
  }
}
