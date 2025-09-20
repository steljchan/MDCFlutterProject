import 'package:flutter/material.dart';
import 'package:shrine/app.dart';

void main() {
  runApp(const ShrineApp());
}

class HomePage extends StatelessWidget {
  const HomePage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Supaya UI tidak ketiban keyboard
      resizeToAvoidBottomInset: false,

      // Background body pakai oat milk
      backgroundColor: const Color(0xFFF2E0D2),

      appBar: AppBar(
        // Header pakai rose quartz
        backgroundColor: const Color(0xFFF9CBD6),
        title: const Text(
          'I:dol Ecommerce',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.black, // biar kontras di rose quartz
          ),
        ),
        centerTitle: true,

        // Tambahkan ikon-ikon untuk navigasi cepat
        actions: [
          IconButton(
            icon: const Icon(Icons.search, color: Colors.black),
            onPressed: () {
              // TODO: Arahkan ke halaman pencarian produk
            },
          ),
          IconButton(
            icon: const Icon(Icons.shopping_cart, color: Colors.black),
            onPressed: () {
              // TODO: Arahkan ke halaman keranjang
            },
          ),
        ],
        elevation: 0, // flat modern look
      ),

      // Untuk sekarang, isi masih placeholder
      body: const Center(
        child: Text(
          'You did it!',
          style: TextStyle(fontSize: 18),
        ),
      ),
    );
  }
}
