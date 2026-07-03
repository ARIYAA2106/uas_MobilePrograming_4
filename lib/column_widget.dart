import 'package:flutter/material.dart';
import 'package:kampus/inventory/pages/home_page.dart';

class ColumnWidget extends StatelessWidget {
  const ColumnWidget({super.key});

  Widget _feature(IconData icon, String title) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        CircleAvatar(
          backgroundColor: Colors.white12,
          child: Icon(icon, color: Colors.white),
        ),
        const SizedBox(height: 8),
        Text(
          title,
          style: const TextStyle(color: Colors.white70, fontSize: 12),
        ),
      ],
    );
  }

  Widget _bullet(String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.only(top: 2, right: 8),
            child: Icon(
              Icons.check_circle,
              color: Colors.greenAccent,
              size: 18,
            ),
          ),
          Expanded(
            child: Text(text, style: const TextStyle(color: Colors.white70)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF072A3C),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0B3F57),
        title: const Text('Informasi Inventory Gudang'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Card(
              color: const Color(0xFF08344B),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text(
                      'Apa itu aplikasi ini?',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(
                      'Aplikasi Inventory Gudang adalah alat sederhana untuk mencatat, memantau, dan mengelola stok barang secara efisien. Dibuat untuk membantu operasional gudang kecil hingga menengah.',
                      style: TextStyle(color: Colors.white70, height: 1.5),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 14),
            const Text(
              'Fitur Unggulan',
              style: TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _feature(Icons.add_box, 'Tambah Barang'),
                _feature(Icons.swap_horiz, 'Stok Masuk/Keluar'),
                _feature(Icons.search, 'Cari Cepat'),
              ],
            ),
            const SizedBox(height: 18),
            const Text(
              'Manfaat Untuk Pengguna',
              style: TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            _bullet('Mengurangi kesalahan manual pada pencatatan stok.'),
            _bullet('Mempercepat proses pengecekan dan audit inventaris.'),
            _bullet('Memberikan ringkasan stok dan peringatan ketersediaan.'),
            const SizedBox(height: 12),
            const Text(
              'Teknologi & Struktur',
              style: TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              children: const [
                Chip(
                  label: Text('Flutter', style: TextStyle(color: Colors.black)),
                ),
                Chip(
                  label: Text('Dart', style: TextStyle(color: Colors.black)),
                ),
                Chip(label: Text('Local Storage / API')),
              ],
            ),
            const SizedBox(height: 18),
            Card(
              color: const Color(0xFF08344B),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Coba Sekarang',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Buka modul Inventory Gudang untuk melihat daftar produk dan mengelola stok.',
                      style: TextStyle(color: Colors.white70),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        ElevatedButton.icon(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => const HomePage2(),
                              ),
                            );
                          },
                          icon: const Icon(Icons.inventory_2),
                          label: const Text('Buka Inventory'),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.greenAccent,
                          ),
                        ),
                        const SizedBox(width: 12),
                        OutlinedButton.icon(
                          onPressed: () {},
                          icon: const Icon(Icons.info_outline),
                          label: const Text(
                            'Panduan Singkat',
                            style: TextStyle(color: Colors.white70),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 18),
            const Text(
              'Tips Singkat',
              style: TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              '- Perbarui stok setiap kali ada penerimaan atau pengeluaran barang.',
              style: TextStyle(color: Colors.white70),
            ),
            const SizedBox(height: 6),
            const Text(
              '- Gunakan pencarian untuk menemukan produk lebih cepat.',
              style: TextStyle(color: Colors.white70),
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}
