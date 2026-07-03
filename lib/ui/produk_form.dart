import 'package:flutter/material.dart';
import 'package:kampus/ui/produk_detail.dart';

class ProdukForm extends StatefulWidget {
  const ProdukForm({super.key});

  @override
  _Produkformstate createState() => _Produkformstate();
}

class _Produkformstate extends State<ProdukForm> {
  final _formKey = GlobalKey<FormState>();
  final _kodeProdukTextboxController = TextEditingController();
  final _namaProdukTextboxController = TextEditingController();
  final _hargaProdukTextboxController = TextEditingController();

  @override
  void dispose() {
    _kodeProdukTextboxController.dispose();
    _namaProdukTextboxController.dispose();
    _hargaProdukTextboxController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF071B2A),
      appBar: AppBar(
        title: const Text("Form Produk"),
        backgroundColor: const Color(0xFF0C4B5D),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              _textboxkodeProduk(),
              const SizedBox(height: 12),
              _textboxnamaProduk(),
              const SizedBox(height: 12),
              _textboxhargaProduk(),
              const SizedBox(height: 18),
              _tombolSimpan(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _textboxkodeProduk() {
    return TextFormField(
      controller: _kodeProdukTextboxController,
      style: const TextStyle(color: Colors.white),
      decoration: InputDecoration(
        labelText: "Kode Produk",
        labelStyle: const TextStyle(color: Colors.white70),
        filled: true,
        fillColor: Colors.white10,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
      ),
      validator: (value) {
        if (value == null || value.trim().isEmpty) {
          return 'Kode produk tidak boleh kosong';
        }
        return null;
      },
    );
  }

  Widget _textboxnamaProduk() {
    return TextFormField(
      controller: _namaProdukTextboxController,
      style: const TextStyle(color: Colors.white),
      decoration: InputDecoration(
        labelText: "Nama Produk",
        labelStyle: const TextStyle(color: Colors.white70),
        filled: true,
        fillColor: Colors.white10,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
      ),
      validator: (value) {
        if (value == null || value.trim().isEmpty) {
          return 'Nama produk tidak boleh kosong';
        }
        return null;
      },
    );
  }

  Widget _textboxhargaProduk() {
    return TextFormField(
      controller: _hargaProdukTextboxController,
      keyboardType: TextInputType.number,
      style: const TextStyle(color: Colors.white),
      decoration: InputDecoration(
        labelText: "Harga Produk",
        labelStyle: const TextStyle(color: Colors.white70),
        filled: true,
        fillColor: Colors.white10,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
      ),
      validator: (value) {
        if (value == null || value.trim().isEmpty) {
          return 'Harga tidak boleh kosong';
        }
        if (int.tryParse(value.replaceAll(',', '')) == null) {
          return 'Harga harus berupa angka';
        }
        return null;
      },
    );
  }

  Widget _tombolSimpan() {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton.icon(
        icon: const Icon(Icons.save),
        label: const Padding(
          padding: EdgeInsets.symmetric(vertical: 14),
          child: Text('Simpan', style: TextStyle(fontSize: 16)),
        ),
        style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
        onPressed: () {
          if (!_formKey.currentState!.validate()) return;

          final kodeProduk = _kodeProdukTextboxController.text.trim();
          final namaProduk = _namaProdukTextboxController.text.trim();
          final harga = int.parse(
            _hargaProdukTextboxController.text.replaceAll(',', ''),
          );

          Navigator.of(context).push(
            MaterialPageRoute(
              builder: (context) => ProdukDetail(
                kodeProduk: kodeProduk,
                namaProduk: namaProduk,
                hargaProduk: harga,
              ),
            ),
          );
        },
      ),
    );
  }
}
