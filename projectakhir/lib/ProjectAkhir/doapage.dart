import 'package:flutter/material.dart';
import 'package:projectakhir/Komponen/doa/carddoa.dart';
import '../data/datadoa.dart';

// Ubah menjadi StatefulWidget agar kita bisa mengelola List of PageControllers untuk setiap Tab
class HalamanDoa extends StatefulWidget {
  const HalamanDoa({super.key});

  @override
  State<HalamanDoa> createState() => _HalamanDoaState();
}

class _HalamanDoaState extends State<HalamanDoa> {
  final List<String> listKategori = kategoriDoa.keys.toList();

  // Kita buat list controller agar setiap Tab memiliki controllernya masing-masing
  // dan tidak saling bentrok/mengganggu tab lain.
  late List<PageController> _pageControllers;

  @override
  void initState() {
    super.initState();
    _pageControllers = List.generate(
      listKategori.length,
      (index) => PageController(
        viewportFraction: 0.95,
      ), // viewport agak lebar agar lapang
    );
  }

  @override
  void dispose() {
    // Hapus semua controller dari memori saat page ditutup
    for (var controller in _pageControllers) {
      controller.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: listKategori.length,
      child: Scaffold(
        backgroundColor: const Color(0xFFF8F9FA),
        appBar: AppBar(
          title: const Text(
            "Kumpulan Doa",
            style: TextStyle(
              color: Color(0xFF0D47A1),
              fontSize: 20,
              fontWeight: FontWeight.bold,
              letterSpacing: 0.5,
            ),
          ),
          backgroundColor: Colors.white,
          elevation: 0,
          centerTitle: true,
          bottom: TabBar(
            isScrollable: true,
            tabAlignment: TabAlignment.center, 
            indicatorColor: const Color(0xFF0D47A1),
            indicatorWeight: 3,
            labelColor: const Color(0xFF0D47A1),
            unselectedLabelColor: Colors.grey.shade500,
            labelStyle: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 15,
            ),
            tabs: listKategori.map((kategori) => Tab(text: kategori)).toList(),
          ),
        ),
        body: TabBarView(
          physics:
              const NeverScrollableScrollPhysics(), 
          children: List.generate(listKategori.length, (tabIndex) {
            final kategori = listKategori[tabIndex];
            final doaKategoriIni = kategoriDoa[kategori]!;
            final controllerAktif =
                _pageControllers[tabIndex]; 

            return PageView.builder(
              controller:
                  controllerAktif, 
              itemCount: doaKategoriIni.length,
              itemBuilder: (context, index) {
                final data = doaKategoriIni[index];
                return SwipeableCardDoa(
                  data: data,
                  index: index,
                  totalLength: doaKategoriIni.length,
                );
              },
            );
          }),
        ),
      ),
    );
  }
}
