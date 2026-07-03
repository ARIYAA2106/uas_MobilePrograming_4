import 'package:flutter/material.dart';
import 'package:kampus/main.dart';
import 'package:kampus/page/list_page/pertemuan_page.dart';
import 'package:kampus/page/profile_page.dart';

class ListPage extends StatefulWidget {
  const ListPage({super.key});

  @override
  State<ListPage> createState() => _ListPageState();
}

class _ListPageState extends State<ListPage> {
  // List<Widget> _page = [ProfilePage(), ListPage()];
  // int currentPage = 0;

  List<Pertemuan> pertemuan = [
    Pertemuan(
      title: 'Pertemuan 1',
      subtitle: 'Informasi singkat aplikasi inventory gudang',
    ),
    Pertemuan(title: 'Pertemuan 2', subtitle: 'Widget & Button'),
    Pertemuan(title: 'Pertemuan 3', subtitle: 'Activity & Intent'),
    Pertemuan(title: 'Pertemuan 4', subtitle: 'Toast & AlertDialog'),
    Pertemuan(title: 'Pertemuan 5', subtitle: 'List View'),
    Pertemuan(title: 'Pertemuan 6', subtitle: 'Checkbox'),
    Pertemuan(title: 'Pertemuan 7', subtitle: 'Radio Button'),
    Pertemuan(title: 'Pertemuan 8', subtitle: 'Auto Complete'),
    Pertemuan(title: 'Pertemuan 9', subtitle: 'Date & Time Picker'),
  ];

  final TextEditingController _searchController = TextEditingController();
  late List<Pertemuan> _filtered;

  @override
  void initState() {
    super.initState();
    _filtered = List.from(pertemuan);
    _searchController.addListener(() {
      final q = _searchController.text.toLowerCase();
      setState(() {
        _filtered = pertemuan
            .where(
              (p) =>
                  p.title.toLowerCase().contains(q) ||
                  p.subtitle.toLowerCase().contains(q),
            )
            .toList();
      });
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final itemColors = [
      Colors.teal,
      Colors.tealAccent,
      Colors.green,
      Colors.blue,
      Colors.indigo,
      Colors.amber,
      Colors.orange,
      Colors.purple,
      Colors.deepPurple,
    ];

    return Scaffold(
      backgroundColor: const Color(0xFF071B2A),
      appBar: AppBar(
        title: const Text('Daftar Pertemuan'),
        backgroundColor: const Color(0xFF0C4B5D),
      ),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            TextField(
              controller: _searchController,
              style: const TextStyle(color: Colors.white),
              decoration: InputDecoration(
                hintText: 'Cari pertemuan...',
                hintStyle: const TextStyle(color: Colors.white54),
                prefixIcon: const Icon(Icons.search, color: Colors.white70),
                filled: true,
                fillColor: Colors.white10,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
            const SizedBox(height: 12),
            Expanded(
              child: _filtered.isEmpty
                  ? Center(
                      child: Text(
                        'Tidak ada hasil',
                        style: TextStyle(color: Colors.white70),
                      ),
                    )
                  : ListView.separated(
                      itemCount: _filtered.length,
                      separatorBuilder: (_, __) => const SizedBox(height: 8),
                      itemBuilder: (context, index) {
                        final item = _filtered[index];
                        final bool isPertemuan2 = item.title == 'Pertemuan 2';
                        final color = itemColors[index % itemColors.length];

                        return Card(
                          color: isPertemuan2
                              ? Colors.blueGrey[800]
                              : Colors.white.withOpacity(0.03),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          elevation: 2,
                          child: ListTile(
                            contentPadding: const EdgeInsets.symmetric(
                              horizontal: 14,
                              vertical: 8,
                            ),
                            leading: Container(
                              width: 46,
                              height: 46,
                              decoration: BoxDecoration(
                                color: color.withOpacity(0.18),
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Icon(
                                Icons.menu_book,
                                color: isPertemuan2 ? Colors.white : color,
                              ),
                            ),
                            title: Text(
                              item.title,
                              style: TextStyle(
                                color: isPertemuan2
                                    ? Colors.white
                                    : Colors.white,
                              ),
                            ),
                            subtitle: Text(
                              item.subtitle,
                              style: TextStyle(
                                color: isPertemuan2
                                    ? Colors.white70
                                    : Colors.white70,
                              ),
                            ),
                            trailing: Icon(
                              Icons.chevron_right,
                              color: Colors.white70,
                            ),
                            onTap: () {
                              Navigator.of(context).push(
                                MaterialPageRoute(
                                  builder: (context) =>
                                      PertemuanPage(pertemuan: item),
                                ),
                              );
                            },
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}

class Pertemuan {
  final String title;
  final String subtitle;

  Pertemuan({required this.title, required this.subtitle});
}
