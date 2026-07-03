import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';

class CheckboxPage extends StatefulWidget {
  const CheckboxPage({super.key});

  @override
  _FormCheckboxExampleState createState() => _FormCheckboxExampleState();
}

class _FormCheckboxExampleState extends State<CheckboxPage> {
  // Form controllers (inventory)
  final TextEditingController _kodeController = TextEditingController();
  final TextEditingController _namaController = TextEditingController();
  final TextEditingController _jumlahController = TextEditingController();

  // Checkbox states
  bool _isCheckedSyarat = false;
  String _errorText = '';

  // Product attribute checkboxes
  final Map<String, bool> _attributes = {
    'Fragile': false,
    'Perishable': false,
    'Heavy': false,
    'Flammable': false,
  };

  // Form validation errors
  String _kodeError = '';
  String _namaError = '';
  String _jumlahError = '';
  String _attributeError = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF071B2A),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0C4B5D),
        title: const Text(
          'Form dengan Checkbox',
          style: TextStyle(fontWeight: FontWeight.bold, letterSpacing: 1),
        ),
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(bottom: Radius.circular(24)),
        ),
        elevation: 0,
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Container(
          padding: EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Form Section
              Card(
                color: Colors.white.withOpacity(0.04),
                elevation: 2,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Container(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Section Title
                      Row(
                        children: [
                          Container(
                            width: 4,
                            height: 24,
                            decoration: BoxDecoration(
                              color: Colors.blueAccent,
                              borderRadius: BorderRadius.circular(2),
                            ),
                          ),
                          const SizedBox(width: 12),
                          const Text(
                            'Data Produk',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 20),

                      // Field Kode Produk
                      Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                          color: Colors.white10,
                        ),
                        child: TextField(
                          controller: _kodeController,
                          style: const TextStyle(color: Colors.white),
                          decoration: InputDecoration(
                            labelText: 'Kode Produk',
                            hintText: 'Contoh: PDK-001',
                            hintStyle: const TextStyle(color: Colors.white54),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: BorderSide.none,
                            ),
                            filled: true,
                            fillColor: Colors.white10,
                            errorText: _kodeError.isNotEmpty
                                ? _kodeError
                                : null,
                            prefixIcon: const Icon(
                              Icons.code,
                              color: Colors.greenAccent,
                            ),
                            labelStyle: const TextStyle(color: Colors.white70),
                          ),
                        ),
                      ),

                      const SizedBox(height: 16),

                      // Field Nama Produk
                      Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                          color: Colors.white10,
                        ),
                        child: TextField(
                          controller: _namaController,
                          style: const TextStyle(color: Colors.white),
                          decoration: InputDecoration(
                            labelText: 'Nama Produk',
                            hintText: 'Masukkan nama produk',
                            hintStyle: const TextStyle(color: Colors.white54),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: BorderSide.none,
                            ),
                            filled: true,
                            fillColor: Colors.white10,
                            errorText: _namaError.isNotEmpty
                                ? _namaError
                                : null,
                            prefixIcon: const Icon(
                              Icons.label,
                              color: Colors.greenAccent,
                            ),
                            labelStyle: const TextStyle(color: Colors.white70),
                          ),
                        ),
                      ),

                      const SizedBox(height: 16),

                      // Field Jumlah
                      Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                          color: Colors.white10,
                        ),
                        child: TextField(
                          controller: _jumlahController,
                          style: const TextStyle(color: Colors.white),
                          decoration: InputDecoration(
                            labelText: 'Jumlah',
                            hintText: 'Masukkan jumlah stok',
                            hintStyle: const TextStyle(color: Colors.white54),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: BorderSide.none,
                            ),
                            filled: true,
                            fillColor: Colors.white10,
                            errorText: _jumlahError.isNotEmpty
                                ? _jumlahError
                                : null,
                            prefixIcon: const Icon(
                              Icons.confirmation_number,
                              color: Colors.greenAccent,
                            ),
                            labelStyle: const TextStyle(color: Colors.white70),
                          ),
                          keyboardType: TextInputType.number,
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              SizedBox(height: 20),

              // Kategori Section
              Card(
                color: Colors.white.withOpacity(0.04),
                elevation: 2,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Container(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Container(
                            width: 4,
                            height: 24,
                            decoration: BoxDecoration(
                              color: Colors.orangeAccent,
                              borderRadius: BorderRadius.circular(2),
                            ),
                          ),
                          const SizedBox(width: 12),
                          const Text(
                            'Kategori',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                          const SizedBox(width: 8),
                          Text(
                            '(Pilih minimal 1)',
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.white70,
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 16),

                      Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(16),
                          color: Colors.white10,
                        ),
                        child: GridView.count(
                          shrinkWrap: true,
                          crossAxisCount: 2,
                          physics: const NeverScrollableScrollPhysics(),
                          childAspectRatio: 3,
                          children: _attributes.keys.map((attr) {
                            return CheckboxListTile(
                              title: Text(
                                attr,
                                style: const TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w500,
                                  color: Colors.white,
                                ),
                              ),
                              value: _attributes[attr],
                              onChanged: (bool? value) {
                                setState(() {
                                  _attributes[attr] = value ?? false;
                                  if (_attributes.values.any(
                                    (selected) => selected,
                                  )) {
                                    _attributeError = '';
                                  }
                                });
                              },
                              activeColor: Colors.orangeAccent,
                              checkColor: Colors.black,
                              contentPadding: const EdgeInsets.symmetric(
                                horizontal: 8,
                              ),
                              dense: false,
                              controlAffinity: ListTileControlAffinity.leading,
                            );
                          }).toList(),
                        ),
                      ),

                      if (_attributeError.isNotEmpty)
                        Padding(
                          padding: const EdgeInsets.only(left: 16, top: 8),
                          child: Row(
                            children: [
                              const Icon(
                                Icons.warning,
                                size: 16,
                                color: Colors.red,
                              ),
                              const SizedBox(width: 4),
                              Text(
                                _attributeError,
                                style: const TextStyle(
                                  color: Colors.red,
                                  fontSize: 12,
                                ),
                              ),
                            ],
                          ),
                        ),
                    ],
                  ),
                ),
              ),

              SizedBox(height: 20),

              // Syarat dan Ketentuan
              Card(
                color: Colors.white.withOpacity(0.04),
                elevation: 2,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 8,
                  ),
                  child: Column(
                    children: [
                      CheckboxListTile(
                        title: const Text(
                          'Saya menyetujui syarat dan ketentuan yang berlaku',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                            color: Colors.white,
                          ),
                        ),
                        value: _isCheckedSyarat,
                        onChanged: (bool? value) {
                          setState(() {
                            _isCheckedSyarat = value ?? false;
                            if (_isCheckedSyarat) {
                              _errorText = '';
                            }
                          });
                        },
                        activeColor: Colors.greenAccent,
                        checkColor: Colors.black,
                        controlAffinity: ListTileControlAffinity.leading,
                        contentPadding: EdgeInsets.zero,
                      ),
                      if (_errorText.isNotEmpty)
                        Padding(
                          padding: const EdgeInsets.only(left: 16, bottom: 8),
                          child: Row(
                            children: [
                              const Icon(
                                Icons.warning,
                                size: 16,
                                color: Colors.red,
                              ),
                              const SizedBox(width: 4),
                              Text(
                                _errorText,
                                style: const TextStyle(
                                  color: Colors.red,
                                  fontSize: 12,
                                ),
                              ),
                            ],
                          ),
                        ),
                    ],
                  ),
                ),
              ),

              SizedBox(height: 24),

              // Submit Button
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    _validateAndSubmit(context);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.greenAccent,
                    foregroundColor: Colors.black,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    elevation: 4,
                  ),
                  child: const Padding(
                    padding: EdgeInsets.symmetric(vertical: 14),
                    child: Text(
                      'DAFTAR SEKARANG',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 1.5,
                      ),
                    ),
                  ),
                ),
              ),

              SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }

  void _validateAndSubmit(BuildContext context) {
    setState(() {
      // Reset errors
      _kodeError = '';
      _namaError = '';
      _jumlahError = '';
      _attributeError = '';
      _errorText = '';

      // Validate Kode Produk
      if (_kodeController.text.trim().isEmpty) {
        _kodeError = 'Kode produk tidak boleh kosong';
      }

      // Validate Nama Produk
      if (_namaController.text.trim().isEmpty) {
        _namaError = 'Nama produk tidak boleh kosong';
      }

      // Validate Jumlah
      if (_jumlahController.text.trim().isEmpty) {
        _jumlahError = 'Jumlah tidak boleh kosong';
      } else if (int.tryParse(_jumlahController.text.trim()) == null) {
        _jumlahError = 'Jumlah harus berupa angka';
      }

      // Validate Attributes (minimal 1 dipilih)
      if (!_attributes.values.any((selected) => selected)) {
        _attributeError = 'Pilih minimal 1 kategori produk';
      }

      // Validate Terms
      if (!_isCheckedSyarat) {
        _errorText = 'Anda harus menyetujui syarat dan ketentuan';
      }

      // If all validations pass
      if (_kodeError.isEmpty &&
          _namaError.isEmpty &&
          _jumlahError.isEmpty &&
          _attributeError.isEmpty &&
          _isCheckedSyarat) {
        // Get selected attributes
        List<String> selectedAttributes = _attributes.keys
            .where((attr) => _attributes[attr] == true)
            .toList();

        // Show success dialog
        showDialog(
          context: context,
          builder: (context) => Dialog(
            backgroundColor: const Color(0xFF0B2C35),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            child: Container(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: const BoxDecoration(
                      color: Colors.greenAccent,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.check_circle,
                      size: 64,
                      color: Colors.black,
                    ),
                  ),
                  const SizedBox(height: 20),
                  const Text(
                    'Pendaftaran Berhasil!',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 16),
                  const Divider(color: Colors.white10),
                  const SizedBox(height: 16),
                  Container(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildInfoRow(
                          Icons.code,
                          'Kode Produk',
                          _kodeController.text,
                        ),
                        const SizedBox(height: 12),
                        _buildInfoRow(
                          Icons.label,
                          'Nama Produk',
                          _namaController.text,
                        ),
                        const SizedBox(height: 12),
                        _buildInfoRow(
                          Icons.confirmation_number,
                          'Jumlah',
                          _jumlahController.text,
                        ),
                        const SizedBox(height: 12),
                        _buildInfoRow(
                          Icons.info,
                          'Kategori',
                          selectedAttributes.join(', '),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),
                  ElevatedButton(
                    onPressed: () {
                      Navigator.pop(context);
                      _resetForm();
                      Fluttertoast.showToast(
                        msg: 'Produk berhasil ditambahkan',
                        gravity: ToastGravity.TOP,
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      minimumSize: const Size(double.infinity, 45),
                      backgroundColor: Colors.greenAccent,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    child: const Text(
                      'OK',
                      style: TextStyle(fontSize: 16, color: Colors.black),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      }
    });
  }

  Widget _buildInfoRow(IconData icon, String label, String value) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 20, color: Colors.greenAccent),
        const SizedBox(width: 12),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              style: const TextStyle(fontSize: 12, color: Colors.white70),
            ),
            const SizedBox(height: 2),
            Text(
              value,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: Colors.white,
              ),
            ),
          ],
        ),
      ],
    );
  }

  void _resetForm() {
    setState(() {
      _kodeController.clear();
      _namaController.clear();
      _jumlahController.clear();
      _attributes.updateAll((key, value) => false);
      _isCheckedSyarat = false;
      _kodeError = '';
      _namaError = '';
      _jumlahError = '';
      _attributeError = '';
      _errorText = '';
    });
  }

  @override
  void dispose() {
    _kodeController.dispose();
    _namaController.dispose();
    _jumlahController.dispose();
    super.dispose();
  }
}
