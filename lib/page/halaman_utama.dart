import 'package:flutter/material.dart';
import 'package:kampus/page/pertemuan%206/dashboard_page.dart';
import 'package:kampus/page/profile_page.dart';
import 'package:salomon_bottom_bar/salomon_bottom_bar.dart';

class HalamanUtama extends StatefulWidget {
  const HalamanUtama({super.key});

  @override
  State<HalamanUtama> createState() => _MyAppState();
}

class _MyAppState extends State<HalamanUtama> {
  final List<Widget> _page = [DashboardPage(), ProfilePage()];

  int currentPage = 0;
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.green,
        scaffoldBackgroundColor: const Color(0xFF071B2A),
        bottomNavigationBarTheme: const BottomNavigationBarThemeData(
          backgroundColor: Color(0xFF0A2A36),
          selectedItemColor: Colors.greenAccent,
          unselectedItemColor: Colors.white70,
          showUnselectedLabels: true,
          type: BottomNavigationBarType.fixed,
        ),
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      home: Scaffold(
        extendBody: true,
        body: _page[currentPage],
        bottomNavigationBar: Padding(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
          child: Container(
            decoration: BoxDecoration(
              color: const Color(0xFF0A2A36),
              borderRadius: BorderRadius.circular(28),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.25),
                  blurRadius: 12,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: SalomonBottomBar(
              currentIndex: currentPage,
              onTap: (i) => setState(() => currentPage = i),
              items: [
                SalomonBottomBarItem(
                  icon: const Icon(Icons.inventory_2),
                  title: const Text("Menu Utama"),
                  selectedColor: Colors.greenAccent,
                ),
                SalomonBottomBarItem(
                  icon: const Icon(Icons.person),
                  title: const Text("Profil"),
                  selectedColor: Colors.greenAccent,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
