import 'package:flutter/material.dart';
import 'package:projectakhir/ProjectAkhir/waktuholatpage.dart';
import 'homepage.dart';
import 'doapage.dart';

class MainNavigation extends StatefulWidget {
  const MainNavigation({super.key});

  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  // Angka 0 berarti saat aplikasi dibuka, halaman pertama yang aktif adalah indeks 0 (Homepage)
  int _selectedIndex = 0;

  // Daftar 3 halaman yang akan dipanggil
  final List<Widget> _pages = [const Homepage(), WaktuSholatpage() ,HalamanDoa()];

  // Fungsi untuk mengganti halaman saat icon ditekan
  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
    
      body: IndexedStack(index: _selectedIndex, children: _pages),

      // DESAIN BOTTOM NAVIGATION BAR
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 20,
              offset: const Offset(0, -5),
            ),
          ],
        ),
        child: BottomNavigationBar(
          backgroundColor: Colors.white,
          elevation: 0,
          type: BottomNavigationBarType.fixed,
          currentIndex: _selectedIndex,
          onTap: _onItemTapped,
          selectedItemColor: const Color(0xFF0D47A1), // Warna biru saat aktif
          unselectedItemColor:
              Colors.grey.shade400, // Warna abu-abu saat tidak aktif
          selectedLabelStyle: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 12,
          ),
          unselectedLabelStyle: const TextStyle(
            fontWeight: FontWeight.normal,
            fontSize: 12,
          ),
          items: const [
            BottomNavigationBarItem(
              icon: Padding(
                padding: EdgeInsets.only(bottom: 4),
                child: Icon(Icons.home_rounded),
              ),
              label: 'Beranda',
            ),
            BottomNavigationBarItem(
              icon: Padding(
                padding: EdgeInsets.only(bottom: 4),
                child: Icon(Icons.mosque_sharp),
              ),
              label: 'Sholat',
            ),
            BottomNavigationBarItem(
              icon: Padding(
                padding: EdgeInsets.only(bottom: 4),
                child: Icon(Icons.menu_book_rounded),
              ),
              label: 'Doa',
            ),
          ],
        ),
      ),
    );
  }
}
