import 'package:flutter/material.dart';

class Pertemuan9Page extends StatelessWidget {
  const Pertemuan9Page({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Date & Time Picker',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF6C63FF),
          brightness: Brightness.light,
        ), // ColorScheme.fromSeed
        useMaterial3: true,
      ), // ThemeData
      home: const DateTimePickerForm(),
    ); // MaterialApp
  }
}

class DateTimePickerForm extends StatefulWidget {
  const DateTimePickerForm({super.key});

  @override
  State<DateTimePickerForm> createState() => _DateTimePickerFormState();
}

class _DateTimePickerFormState extends State<DateTimePickerForm> {
  final _formKey = GlobalKey<FormState>();

  DateTime? _selectedDate;
  TimeOfDay? _selectedTime;

  // Controllers for product form
  final TextEditingController _kodeController = TextEditingController();
  final TextEditingController _namaController = TextEditingController();
  final TextEditingController _jumlahController = TextEditingController();
  final TextEditingController _dateController = TextEditingController();
  final TextEditingController _timeController = TextEditingController();

  String? _selectedLocation;
  String? _selectedCondition;

  final List<String> _locations = ['Gudang A', 'Gudang B', 'Rak 1', 'Rak 2'];
  final List<String> _conditions = ['Baru', 'Refurbished', 'Bekas', 'Rusak'];

  @override
  void dispose() {
    _kodeController.dispose();
    _namaController.dispose();
    _jumlahController.dispose();
    _dateController.dispose();
    _timeController.dispose();
    super.dispose();
  }

  // — Format helpers (tanpa package intl / locale) —————————————————
  static const _namaBulan = [
    'Januari',
    'Februari',
    'Maret',
    'April',
    'Mei',
    'Juni',
    'Juli',
    'Agustus',
    'September',
    'Oktober',
    'November',
    'Desember',
  ];

  String _fmtDate(DateTime d) =>
      '${d.day.toString().padLeft(2, '0')} ${_namaBulan[d.month - 1]} ${d.year}';

  String _fmtDateShort(DateTime d) =>
      '${d.day.toString().padLeft(2, '0')} '
      '${_namaBulan[d.month - 1].substring(0, 3)} '
      '${d.year}';

  String _fmtTime(TimeOfDay t) =>
      '${t.hour.toString().padLeft(2, '0')}:'
      '${t.minute.toString().padLeft(2, '0')}';

  // — Picker: Date ————————————————————————————————————————————————
  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
      builder: _pickerTheme,
    );
    if (picked != null) {
      setState(() {
        _selectedDate = picked;
        _dateController.text = _fmtDate(picked);
      });
    }
  }

  // — Picker: Time ————————————————————————————————————————————————
  Future<void> _pickTime() async {
    final picked = await showTimePicker(
      context: context,
      initialTime: _selectedTime ?? TimeOfDay.now(),
      builder: _pickerTheme,
    );
    if (picked != null) {
      setState(() {
        _selectedTime = picked;
        _timeController.text = _fmtTime(picked);
      });
    }
  }

  // — Picker: Date Range ——————————————————————————————————————————
  // (Keperluan: tanggal masuk dan waktu penerimaan)

  // — Tema picker ——————————————————————————————————————————————
  Widget _pickerTheme(BuildContext context, Widget? child) {
    return Theme(
      data: Theme.of(context).copyWith(
        colorScheme: const ColorScheme.light(
          primary: Color(0xFF6C63FF),
          onPrimary: Colors.white,
          surface: Colors.white,
          onSurface: Color(0xFF1A1A2E),
        ), // ColorScheme.light
        dialogTheme: DialogThemeData(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
        ), // DialogThemeData
      ),
      child: child!,
    ); // Theme
  }

  void _submit() {
    if (_formKey.currentState!.validate()) {
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: Row(
            children: const [
              Icon(Icons.check_circle, color: Colors.green),
              SizedBox(width: 8),
              Text('Produk tersimpan'),
            ],
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildDetailRow(Icons.code, 'Kode', _kodeController.text),
              const SizedBox(height: 8),
              _buildDetailRow(Icons.label, 'Nama', _namaController.text),
              const SizedBox(height: 8),
              _buildDetailRow(
                Icons.confirmation_number,
                'Jumlah',
                '${_jumlahController.text}',
              ),
              const SizedBox(height: 8),
              _buildDetailRow(
                Icons.calendar_today,
                'Tanggal Masuk',
                _dateController.text,
              ),
              const SizedBox(height: 8),
              _buildDetailRow(
                Icons.access_time,
                'Waktu Terima',
                _timeController.text,
              ),
              const SizedBox(height: 8),
              _buildDetailRow(
                Icons.location_on,
                'Lokasi',
                _selectedLocation ?? '-',
              ),
              const SizedBox(height: 8),
              _buildDetailRow(
                Icons.miscellaneous_services,
                'Kondisi',
                _selectedCondition ?? '-',
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                _reset();
              },
              child: const Text('OK'),
            ),
          ],
        ),
      );
    }
  }

  void _reset() {
    _formKey.currentState?.reset();
    setState(() {
      _selectedDate = null;
      _selectedTime = null;
      _kodeController.clear();
      _namaController.clear();
      _jumlahController.clear();
      _dateController.clear();
      _timeController.clear();
      _selectedLocation = null;
      _selectedCondition = null;
    });
  }

  bool get _hasAnyValue =>
      _kodeController.text.isNotEmpty ||
      _namaController.text.isNotEmpty ||
      _jumlahController.text.isNotEmpty ||
      _dateController.text.isNotEmpty ||
      _timeController.text.isNotEmpty ||
      (_selectedLocation != null) ||
      (_selectedCondition != null);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F4FF),
      appBar: AppBar(
        backgroundColor: const Color(0xFF6C63FF),
        foregroundColor: Colors.white,
        title: const Text(
          'Form Produk Inventori',
          style: TextStyle(fontWeight: FontWeight.w600, letterSpacing: 0.5),
        ),
        centerTitle: true,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _SectionCard(
                icon: Icons.inventory_2_rounded,
                title: 'Data Produk',
                child: Column(
                  children: [
                    _buildTextField(
                      controller: _kodeController,
                      label: 'Kode Produk',
                      hint: 'Contoh: PDK-001',
                      icon: Icons.qr_code,
                      validator: (v) =>
                          v!.isEmpty ? 'Kode tidak boleh kosong' : null,
                    ),
                    const SizedBox(height: 12),
                    _buildTextField(
                      controller: _namaController,
                      label: 'Nama Produk',
                      hint: 'Masukkan nama produk',
                      icon: Icons.label,
                      validator: (v) =>
                          v!.isEmpty ? 'Nama tidak boleh kosong' : null,
                    ),
                    const SizedBox(height: 12),
                    _buildTextField(
                      controller: _jumlahController,
                      label: 'Jumlah',
                      hint: 'Masukkan jumlah stok',
                      icon: Icons.confirmation_number,
                      validator: (v) =>
                          v!.isEmpty ? 'Jumlah tidak boleh kosong' : null,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              _SectionCard(
                icon: Icons.calendar_today_rounded,
                title: 'Pilih Tanggal',
                child: _buildPickerField(
                  controller: _dateController,
                  label: 'Tanggal',
                  hint: 'Ketuk untuk memilih tanggal',
                  icon: Icons.calendar_today_rounded,
                  onTap: _pickDate,
                  validator: (v) => v!.isEmpty ? 'Tanggal wajib dipilih' : null,
                ),
              ), // _SectionCard
              const SizedBox(height: 16),
              _SectionCard(
                icon: Icons.access_time_rounded,
                title: 'Pilih Waktu',
                child: _buildPickerField(
                  controller: _timeController,
                  label: 'Waktu',
                  hint: 'Ketuk untuk memilih waktu',
                  icon: Icons.access_time_rounded,
                  onTap: _pickTime,
                  validator: (v) => v!.isEmpty ? 'Waktu wajib dipilih' : null,
                ),
              ), // _SectionCard
              const SizedBox(height: 16),
              _SectionCard(
                icon: Icons.calendar_today_rounded,
                title: 'Tanggal Masuk',
                child: _buildPickerField(
                  controller: _dateController,
                  label: 'Tanggal Masuk',
                  hint: 'Ketuk untuk memilih tanggal masuk',
                  icon: Icons.calendar_today_rounded,
                  onTap: _pickDate,
                  validator: (v) =>
                      v!.isEmpty ? 'Tanggal masuk wajib dipilih' : null,
                ),
              ),
              const SizedBox(height: 16),
              _SectionCard(
                icon: Icons.access_time_rounded,
                title: 'Waktu Penerimaan',
                child: _buildPickerField(
                  controller: _timeController,
                  label: 'Waktu',
                  hint: 'Ketuk untuk memilih waktu penerimaan',
                  icon: Icons.access_time_rounded,
                  onTap: _pickTime,
                  validator: (v) => v!.isEmpty ? 'Waktu wajib dipilih' : null,
                ),
              ),
              const SizedBox(height: 16),
              _SectionCard(
                icon: Icons.location_on_rounded,
                title: 'Lokasi Penyimpanan',
                child: _buildDropdownField(
                  label: 'Lokasi',
                  value: _selectedLocation,
                  items: _locations,
                  hint: 'Pilih lokasi penyimpanan',
                  icon: Icons.location_on,
                  onChanged: (value) =>
                      setState(() => _selectedLocation = value),
                ),
              ),
              const SizedBox(height: 16),
              _SectionCard(
                icon: Icons.miscellaneous_services_rounded,
                title: 'Kondisi Barang',
                child: _buildDropdownField(
                  label: 'Kondisi',
                  value: _selectedCondition,
                  items: _conditions,
                  hint: 'Pilih kondisi barang',
                  icon: Icons.miscellaneous_services,
                  onChanged: (value) =>
                      setState(() => _selectedCondition = value),
                ),
              ),
              const SizedBox(height: 28),
              FilledButton.icon(
                onPressed: _submit,
                style: FilledButton.styleFrom(
                  backgroundColor: const Color(0xFF6C63FF),
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ), // RoundedRectangleBorder
                  textStyle: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ), // TextStyle
                ),
                icon: const Icon(Icons.save_rounded),
                label: const Text('Simpan'),
              ), // FilledButton.icon
              const SizedBox(height: 12),
              OutlinedButton.icon(
                onPressed: _reset,
                style: OutlinedButton.styleFrom(
                  foregroundColor: const Color(0xFF6C63FF),
                  side: const BorderSide(color: Color(0xFF6C63FF)),
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ), // RoundedRectangleBorder
                ),
                icon: const Icon(Icons.refresh_rounded),
                label: const Text('Reset Form'),
              ), // OutlinedButton.icon
              const SizedBox(height: 24),
              if (_hasAnyValue) _buildPreviewCard(),
              const SizedBox(height: 12),
            ],
          ), // Column
        ), // Form
      ), // SingleChildScrollView
    ); // Scaffold
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required String hint,
    required IconData icon,
    String? Function(String?)? validator,
  }) {
    return TextFormField(
      controller: controller,
      validator: validator,
      decoration: _deco(label: label, hint: hint, icon: icon),
    );
  }

  Widget _buildPickerField({
    required TextEditingController controller,
    required String label,
    required String hint,
    required IconData icon,
    required VoidCallback onTap,
    String? Function(String?)? validator,
  }) {
    return TextFormField(
      controller: controller,
      readOnly: true,
      onTap: onTap,
      validator: validator,
      decoration: _deco(
        label: label,
        hint: hint,
        icon: icon,
        suffix: const Icon(
          Icons.chevron_right_rounded,
          color: Color(0xFF6C63FF),
          size: 20,
        ), // Icon
      ),
    ); // TextFormField
  }

  InputDecoration _deco({
    required String label,
    required String hint,
    required IconData icon,
    Widget? suffix,
  }) {
    return InputDecoration(
      labelText: label,
      hintText: hint,
      prefixIcon: Icon(icon, color: const Color(0xFF6C63FF), size: 20),
      suffixIcon: suffix,
      filled: true,
      fillColor: Colors.white,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide.none,
      ), // OutlineInputBorder
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: Colors.grey.withOpacity(0.2), width: 1),
      ), // OutlineInputBorder
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Color(0xFF6C63FF), width: 1.5),
      ), // OutlineInputBorder
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Colors.redAccent, width: 1),
      ), // OutlineInputBorder
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Colors.redAccent, width: 1.5),
      ), // OutlineInputBorder
      labelStyle: const TextStyle(color: Color(0xFF6B7280)),
      hintStyle: const TextStyle(color: Color(0xFFB0B7C3), fontSize: 14),
    ); // InputDecoration
  }

  Widget _buildPreviewCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF6C63FF).withOpacity(0.08),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: const Color(0xFF6C63FF).withOpacity(0.2),
          width: 1,
        ), // Border.all
      ), // BoxDecoration
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(Icons.preview_rounded, color: Color(0xFF6C63FF), size: 18),
              SizedBox(width: 6),
              Text(
                'Preview Data',
                style: TextStyle(
                  color: Color(0xFF6C63FF),
                  fontWeight: FontWeight.w600,
                  fontSize: 14,
                ),
              ), // TextStyle // Text
            ],
          ), // Row
          const Divider(height: 16),
          if (_kodeController.text.isNotEmpty)
            _previewRow(Icons.code, 'Kode', _kodeController.text),
          if (_namaController.text.isNotEmpty)
            _previewRow(Icons.label, 'Nama', _namaController.text),
          if (_jumlahController.text.isNotEmpty)
            _previewRow(
              Icons.confirmation_number,
              'Jumlah',
              _jumlahController.text,
            ),
          if (_dateController.text.isNotEmpty)
            _previewRow(
              Icons.calendar_today_rounded,
              'Tanggal Masuk',
              _dateController.text,
            ),
          if (_timeController.text.isNotEmpty)
            _previewRow(
              Icons.access_time_rounded,
              'Waktu Terima',
              _timeController.text,
            ),
          if (_selectedLocation != null)
            _previewRow(Icons.location_on, 'Lokasi', _selectedLocation!),
          if (_selectedCondition != null)
            _previewRow(
              Icons.miscellaneous_services,
              'Kondisi',
              _selectedCondition!,
            ),
        ],
      ), // Column
    ); // Container
  }

  Widget _buildDetailRow(IconData icon, String label, String value) {
    return Row(
      children: [
        Icon(icon, size: 16, color: const Color(0xFF6C63FF)),
        const SizedBox(width: 8),
        Text(
          '$label: ',
          style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13),
        ),
        Expanded(
          child: Text(
            value,
            style: const TextStyle(fontSize: 13),
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }

  Widget _buildDropdownField({
    required String label,
    required String? value,
    required List<String> items,
    required String hint,
    required IconData icon,
    required Function(String?) onChanged,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(icon, size: 18, color: const Color(0xFF6C63FF)),
            const SizedBox(width: 8),
            Text(
              label,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: Color(0xFF1A1A2E),
              ),
            ),
            const Text(' *', style: TextStyle(color: Colors.red, fontSize: 14)),
          ],
        ),
        const SizedBox(height: 8),
        DropdownButtonFormField<String>(
          value: value,
          hint: Text(hint, style: TextStyle(color: Colors.grey[600])),
          decoration: _deco(label: label, hint: hint, icon: icon),
          items: items
              .map((e) => DropdownMenuItem(value: e, child: Text(e)))
              .toList(),
          onChanged: onChanged,
          validator: (v) =>
              v == null || v.isEmpty ? 'Silakan pilih $label' : null,
        ),
      ],
    );
  }

  Widget _previewRow(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Icon(icon, size: 15, color: const Color(0xFF6C63FF)),
          const SizedBox(width: 6),
          Text(
            '$label: ',
            style: const TextStyle(
              fontWeight: FontWeight.w500,
              fontSize: 13,
              color: Color(0xFF4B5563),
            ),
          ), // TextStyle // Text
          Expanded(
            child: Text(
              value,
              style: const TextStyle(fontSize: 13, color: Color(0xFF1A1A2E)),
              overflow: TextOverflow.ellipsis,
            ),
          ), // Text // Expanded
        ],
      ), // Row
    ); // Padding
  }
}

// — Reusable Section Card ——————————————————————————————————————
class _SectionCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final Widget child;

  const _SectionCard({
    required this.icon,
    required this.title,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF6C63FF).withOpacity(0.06),
            blurRadius: 16,
            offset: const Offset(0, 4),
          ), // BoxShadow
        ],
      ), // BoxDecoration
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  color: const Color(0xFF6C63FF).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ), // BoxDecoration
                child: Icon(icon, color: const Color(0xFF6C63FF), size: 18),
              ), // Container
              const SizedBox(width: 10),
              Text(
                title,
                style: const TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 14,
                  color: Color(0xFF1A1A2E),
                ),
              ), // TextStyle // Text
            ],
          ), // Row
          const SizedBox(height: 14),
          child,
        ],
      ), // Column
    ); // Container
  }
}
