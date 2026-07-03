import 'package:flutter/material.dart';
import 'package:kampus/column_widget.dart';
import 'package:kampus/inventory/model/Product.dart';
import 'package:kampus/inventory/pages/home_page.dart';
import 'package:kampus/inventory/service/api_service.dart';
import 'package:kampus/page/beranda_page.dart';
import 'package:kampus/page/list_page/list_page.dart';
import 'package:kampus/page/pertemuan 6/pertemuan6.dart';
import 'package:kampus/page/pertemuan%2010/home_page.dart';
import 'package:kampus/page/pertemuan%207/pertemuan7.dart';
import 'package:kampus/page/pertemuan%208/auto_complete.dart';
import 'package:kampus/page/pertemuan%209/pertemuan9.dart';
import 'package:kampus/pertemuan%2013/map_page.dart';
import 'package:kampus/row_widget.dart';
import 'package:kampus/ui/produk_form.dart';
import 'package:intl/intl.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  final List<Map<String, dynamic>> menuItems = [
    {
      "title": "Pertemuan 1",
      "subtitle": "Pengenalan Android",
      "icon": Icons.auto_stories,
      "color": Colors.teal,
      "page": const ColumnWidget(),
    },
    {
      "title": "Pertemuan 2",
      "subtitle": "Widget & Button",
      "icon": Icons.widgets,
      "color": Colors.tealAccent,
      "page": const RowWidget(),
    },
    {
      "title": "Pertemuan 3",
      "subtitle": "Activity & Intent",
      "icon": Icons.device_hub,
      "color": Colors.green,
      "page": const ProdukForm(),
    },
    {
      "title": "Pertemuan 4",
      "subtitle": "Toast & AlertDialog",
      "icon": Icons.notification_important,
      "color": Colors.blue,
      "page": BerandaPage(),
    },
    {
      "title": "Pertemuan 5",
      "subtitle": "List View",
      "icon": Icons.view_list,
      "color": Colors.indigo,
      "page": ListPage(),
    },
    {
      "title": "Pertemuan 6",
      "subtitle": "Checkbox",
      "icon": Icons.check_box,
      "color": Colors.amber,
      "page": CheckboxPage(),
    },
    {
      "title": "Pertemuan 7",
      "subtitle": "Radio Button",
      "icon": Icons.radio_button_checked,
      "color": Colors.orange,
      "page": RadiobuttonPage(),
    },
    {
      "title": "Pertemuan 8",
      "subtitle": "Auto Complete",
      "icon": Icons.search,
      "color": Colors.purple,
      "page": AutocompletespinPage(),
    },
    {
      "title": "Pertemuan 9",
      "subtitle": "Date & Time Picker",
      "icon": Icons.format_list_bulleted,
      "color": Colors.deepPurple,
      "page": Pertemuan9Page(),
    },
    {
      "title": "Pertemuan 10",
      "subtitle": "Navigasi & Auth",
      "icon": Icons.home_repair_service,
      "color": Colors.lightBlue,
      "page": HomePage(),
    },
    {
      "title": "Pertemuan 11",
      "subtitle": "Inventory Gudang",
      "icon": Icons.inventory_2,
      "color": Colors.green,
      "page": const HomePage2(),
    },
    {
      "title": "Pertemuan 12",
      "subtitle": "Fitur Stok",
      "icon": Icons.category,
      "color": Colors.cyan,
      "page": const GenericPage(
        title: 'Pertemuan 12',
        message: 'Konten Pertemuan 12 belum tersedia.',
      ),
    },
    {
      "title": "Pertemuan 13",
      "subtitle": "Peta & Lokasi",
      "icon": Icons.map,
      "color": Colors.tealAccent,
      "page": MapDirectionScreen(),
    },
  ];

  List<InventoryItem> _products = [];
  bool _isLoading = true;
  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    _fetchProducts();
  }

  Future<void> _fetchProducts() async {
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });
    try {
      final products = await ApiService.getProducts();
      setState(() {
        _products = products;
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _errorMessage = e.toString();
        _isLoading = false;
      });
    }
  }

  int get totalProducts => _products.length;
  int get totalStock =>
      _products.fold(0, (sum, product) => sum + product.stock);
  int get highStockProducts =>
      _products.where((product) => product.stock >= 10).length;
  int get lowStockProducts => _products
      .where((product) => product.stock > 0 && product.stock < 10)
      .length;
  int get outOfStockProducts =>
      _products.where((product) => product.stock <= 0).length;

  String _formatCurrency(int amount) {
    return NumberFormat.currency(
      locale: 'id_ID',
      symbol: 'Rp ',
      decimalDigits: 0,
    ).format(amount);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF071B2A),
      drawer: Drawer(
        backgroundColor: const Color(0xFF0B2430),
        child: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 24,
                ),
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Color(0xFF0C4B5D), Color(0xFF0A2A36)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    CircleAvatar(
                      radius: 28,
                      backgroundColor: Colors.white24,
                      child: Icon(Icons.menu, size: 32, color: Colors.white),
                    ),
                    SizedBox(height: 16),
                    Text(
                      'Menu Dashboard',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 6),
                    Text(
                      'Buka daftar fitur pertemuan di sini.',
                      style: TextStyle(color: Colors.white70, fontSize: 14),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: ListView.separated(
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  itemCount: menuItems.length,
                  separatorBuilder: (context, index) =>
                      const Divider(color: Colors.white12, height: 1),
                  itemBuilder: (context, index) {
                    final item = menuItems[index];
                    return ListTile(
                      leading: Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          color: item['color'].withOpacity(0.18),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Icon(item['icon'], color: item['color']),
                      ),
                      title: Text(
                        item['title'],
                        style: const TextStyle(color: Colors.white),
                      ),
                      subtitle: Text(
                        item['subtitle'],
                        style: const TextStyle(
                          color: Colors.white70,
                          fontSize: 12,
                        ),
                      ),
                      trailing: const Icon(
                        Icons.chevron_right,
                        color: Colors.white70,
                      ),
                      onTap: () {
                        Navigator.pop(context);
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => item['page']),
                        );
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
      appBar: AppBar(
        elevation: 0,
        backgroundColor: const Color(0xFF0C4B5D),
        title: const Text('Menu Utama'),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: _fetchProducts,
          ),
        ],
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF09212A), Color(0xFF0D3D4E)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: _buildBody(),
      ),
    );
  }

  Widget _buildBody() {
    if (_isLoading) {
      return const Center(
        child: CircularProgressIndicator(color: Colors.greenAccent),
      );
    }

    if (_errorMessage != null) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 28),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(
                Icons.error_outline,
                size: 72,
                color: Colors.redAccent,
              ),
              const SizedBox(height: 18),
              const Text(
                'Gagal memuat data produk',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                _errorMessage!,
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.white.withOpacity(0.8)),
              ),
              const SizedBox(height: 18),
              ElevatedButton.icon(
                onPressed: _fetchProducts,
                icon: const Icon(Icons.refresh),
                label: const Text('Coba lagi'),
                style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
              ),
            ],
          ),
        ),
      );
    }

    return RefreshIndicator(
      onRefresh: _fetchProducts,
      color: Colors.greenAccent,
      backgroundColor: const Color(0xFF071B2A),
      child: ListView(
        padding: const EdgeInsets.only(bottom: 24),
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Produk Terdata',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Daftar produk terdata dan statistik stok I/O barang.',
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.75),
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 20),
                Row(
                  children: [
                    _buildInfoCard(
                      title: 'Total Produk',
                      value: totalProducts.toString(),
                      icon: Icons.inventory_2,
                      color: Colors.greenAccent,
                    ),
                    const SizedBox(width: 12),
                    _buildInfoCard(
                      title: 'Total Stok',
                      value: totalStock.toString(),
                      icon: Icons.storage,
                      color: Colors.lightBlueAccent,
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                Row(
                  children: [
                    _buildInfoCard(
                      title: 'Stok Masuk',
                      value: highStockProducts.toString(),
                      icon: Icons.arrow_downward,
                      color: Colors.green,
                    ),
                    const SizedBox(width: 12),
                    _buildInfoCard(
                      title: 'Stok Keluar',
                      value: lowStockProducts.toString(),
                      icon: Icons.arrow_upward,
                      color: Colors.orangeAccent,
                    ),
                  ],
                ),
                const SizedBox(height: 18),
                _buildStockDataButton(),
                const SizedBox(height: 18),
                _buildStockChart(),
                const SizedBox(height: 24),
                const Text(
                  'Daftar Produk',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
          if (_products.isEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.08),
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Column(
                  children: [
                    Icon(
                      Icons.inventory_2_outlined,
                      size: 72,
                      color: Colors.white.withOpacity(0.6),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'Belum ada produk terdata',
                      style: TextStyle(
                        color: Colors.white.withOpacity(0.85),
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Tambah produk baru melalui fitur Inventory Gudang.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Colors.white.withOpacity(0.72),
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
              ),
            )
          else
            ..._products.map(_buildProductCard).toList(),
        ],
      ),
    );
  }

  Widget _buildInfoCard({
    required String title,
    required String value,
    required IconData icon,
    required Color color,
  }) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.08),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.white12),
        ),
        child: Row(
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: color.withOpacity(0.2),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Icon(icon, color: color, size: 24),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    value,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    title,
                    style: TextStyle(
                      color: Colors.white.withOpacity(0.8),
                      fontSize: 12,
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

  Widget _buildStockDataButton() {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const HomePage2()),
        );
      },
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 18),
        margin: const EdgeInsets.symmetric(horizontal: 0),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.08),
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: Colors.white12),
        ),
        child: Row(
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: Colors.greenAccent.withOpacity(0.2),
                borderRadius: BorderRadius.circular(14),
              ),
              child: const Icon(
                Icons.inventory_2,
                color: Colors.white,
                size: 28,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text(
                    'Lihat Data Stok Barang',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    'Buka detail stok barang yang sudah terdata.',
                    style: TextStyle(color: Colors.white70, fontSize: 13),
                  ),
                ],
              ),
            ),
            const Icon(
              Icons.arrow_forward_ios,
              color: Colors.white70,
              size: 18,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStockChart() {
    final bars = [
      {
        'label': 'Masuk',
        'value': highStockProducts,
        'color': Colors.greenAccent,
      },
      {
        'label': 'Keluar',
        'value': lowStockProducts,
        'color': Colors.orangeAccent,
      },
      {
        'label': 'Habis',
        'value': outOfStockProducts,
        'color': Colors.redAccent,
      },
    ];

    final maxValue = bars
        .map((bar) => bar['value'] as int)
        .fold<int>(0, (prev, next) => next > prev ? next : prev);
    final chartHeight = 110.0;

    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.08),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: Colors.white12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Visualisasi Stok I/O',
            style: TextStyle(
              color: Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 14),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: bars.map((bar) {
              final value = bar['value'] as int;
              final barHeight = maxValue > 0
                  ? (value / maxValue) * chartHeight
                  : 12.0;
              return Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Text(
                      value.toString(),
                      style: const TextStyle(
                        color: Colors.white70,
                        fontSize: 12,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Container(
                      height: barHeight < 16 ? 16 : barHeight,
                      decoration: BoxDecoration(
                        color: bar['color'] as Color,
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      bar['label'] as String,
                      style: TextStyle(
                        color: Colors.white.withOpacity(0.8),
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildProductCard(InventoryItem product) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.08),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: Colors.white12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 52,
                  height: 52,
                  decoration: BoxDecoration(
                    color: Colors.greenAccent.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: const Icon(
                    Icons.inventory_2,
                    color: Colors.white,
                    size: 28,
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        product.name,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        product.description,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          color: Colors.white.withOpacity(0.72),
                          fontSize: 13,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                _buildProductDetailChip(
                  label: 'Harga',
                  value: _formatCurrency(product.price),
                  color: Colors.blueAccent,
                ),
                const SizedBox(width: 10),
                _buildProductDetailChip(
                  label: 'Stok',
                  value: product.stock.toString(),
                  color: product.stock <= 0
                      ? Colors.redAccent
                      : product.stock < 10
                      ? Colors.orangeAccent
                      : Colors.greenAccent,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProductDetailChip({
    required String label,
    required String value,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
      decoration: BoxDecoration(
        color: color.withOpacity(0.22),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Text(
            '$label: ',
            style: TextStyle(
              color: Colors.white.withOpacity(0.85),
              fontSize: 12,
            ),
          ),
          Text(
            value,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 12,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}

class GenericPage extends StatelessWidget {
  final String title;
  final String message;

  const GenericPage({super.key, required this.title, required this.message});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(title),
        backgroundColor: const Color(0xFF0C4B5D),
      ),
      body: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(24),
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF09212A), Color(0xFF0D3D4E)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const Icon(Icons.inventory_2, size: 80, color: Colors.white70),
            const SizedBox(height: 24),
            Text(
              message,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: Colors.white70,
                fontSize: 18,
                height: 1.5,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
