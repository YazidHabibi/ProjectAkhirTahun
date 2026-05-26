import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

class TasbihPage extends StatefulWidget {
  const TasbihPage({super.key});

  @override
  State<TasbihPage> createState() => _TasbihPage();
}

class _TasbihPage extends State<TasbihPage> {
  // Controller untuk mengatur geseran halaman
  final PageController _pageController = PageController();
  int _currentPageIndex = 0;

  // Data zikir: Nama, Teks Arab, dan jumlah counternya masing-masing
  final List<Map<String, dynamic>> _listZikir = [
    {
      "nama": "Tasbih",
      "arab": "سُبْحَانَ ٱللَّٰهِ",
      "arti": "Maha Suci Allah",
      "counter": 0,
      "target": 33
    },
    {
      "nama": "Tahmid",
      "arab": "ٱلْحَمْدُ لِلَّٰهِ",
      "arti": "Segala Puji Bagi Allah",
      "counter": 0,
      "target": 33
    },
    {
      "nama": "Takbir",
      "arab": "ٱللَّٰهُ أَكْبَرُ",
      "arti": "Allah Maha Besar",
      "counter": 0,
      "target": 33
    },
  ];

  // Fungsi untuk menambah hitungan
  void _incrementCounter(int index) {
    setState(() {
      _listZikir[index]["counter"]++;
      
      // Efek getar ringan (Haptic Feedback) atau suara bisa ditambahkan di sini jika mau
      // Contoh jika target 33 tercapai, bisa beri tanda khusus
    });
  }

  // Fungsi untuk reset hitungan ke 0
  void _resetCounter(int index) {
    setState(() {
      _listZikir[index]["counter"] = 0;
    });
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC), // Latar belakang abu muda yang bersih
      appBar: AppBar(
        title: const Text(
          'Digital Tasbih',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: Color(0xFF1E293B)),
        ),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 0,
        scrolledUnderElevation: 0,
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(2),
          child: Container(color: const Color(0xFFE2E8F0), height: 1),
        ),
      ),
      body: Column(
        children: [
          const SizedBox(height: 20),
          
          // --- INDIKATOR TITIK (DOTS INDICATOR) ---
          // Menunjukkan posisi halaman zikir saat ini
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(_listZikir.length, (index) {
              return AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                margin: const EdgeInsets.symmetric(horizontal: 4),
                height: 8,
                width: _currentPageIndex == index ? 24 : 8,
                decoration: BoxDecoration(
                  color: _currentPageIndex == index ? const Color(0xFF0D47A1) : Colors.grey.shade300,
                  borderRadius: BorderRadius.circular(4),
                ),
              );
            }),
          ),

          // --- AREA PAGEVIEW (BISA DIGESERK KANAN KIRI) ---
          Expanded(
            child: PageView.builder(
              controller: _pageController,
              itemCount: _listZikir.length,
              onPageChanged: (index) {
                setState(() {
                  _currentPageIndex = index;
                });
              },
              itemBuilder: (context, index) {
                final zikir = _listZikir[index];
                
                // GestureDetector agar seluruh area kartu bisa diketuk untuk berhitung
                return GestureDetector(
                  onTap: () => _incrementCounter(index),
                  behavior: HitTestBehavior.opaque,
                  child: Container(
                    margin: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(32),
                      boxShadow: [
                        BoxShadow(
                          color: const Color(0xFF0D47A1).withOpacity(0.05),
                          blurRadius: 20,
                          offset: const Offset(0, 10),
                        ),
                      ],
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        // Bagian Atas: Nama Zikir & Teks Arab
                        Padding(
                          padding: const EdgeInsets.only(top: 40, left: 24, right: 24),
                          child: Column(
                            children: [
                              Text(
                                zikir["nama"].toUpperCase(),
                                style: const TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.bold,
                                  letterSpacing: 2,
                                  color: Color(0xFF0D47A1),
                                ),
                              ),
                              const SizedBox(height: 24),
                              Text(
                                zikir["arab"],
                                textDirection: TextDirection.rtl,
                                style: const TextStyle(
                                  fontFamily: 'Amiri',
                                  fontSize: 32,
                                  fontWeight: FontWeight.w500,
                                  color: Color(0xFF1E293B),
                                ),
                              ),
                              const SizedBox(height: 8),
                              Text(
                                zikir["arti"],
                                style: TextStyle(
                                  fontSize: 14,
                                  color: Colors.grey.shade500,
                                  fontStyle: FontStyle.italic,
                                ),
                              ),
                            ],
                          ),
                        ),

                        // Bagian Tengah: Lingkaran Angka Counter Utama
                        Container(
                          width: 180,
                          height: 180,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: const Color(0xFFF8FAFC),
                            border: Border.all(color: const Color(0xFFE2E8F0), width: 2),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.02),
                                blurRadius: 10,
                                offset: const Offset(0, 4),
                              )
                            ]
                          ),
                          alignment: Alignment.center,
                          child: Text(
                            "${zikir["counter"]}",
                            style: const TextStyle(
                              fontSize: 56,
                              fontWeight: FontWeight.w900,
                              color: Color(0xFF0D47A1),
                            ),
                          ).animate(target: zikir["counter"].toDouble()).scale(
                            duration: const Duration(milliseconds: 100),
                            curve: Curves.easeOut,
                          ),
                        ),

                        // Bagian Bawah: Tombol Reset & Keterangan Geser
                        Padding(
                          padding: const EdgeInsets.only(bottom: 24),
                          child: Column(
                            children: [
                              // Tombol Reset Kecil & Elegan
                              IconButton(
                                onPressed: () => _resetCounter(index),
                                icon: const Icon(Icons.refresh_rounded),
                                color: Colors.grey.shade400,
                                iconSize: 28,
                                tooltip: 'Reset hitungan',
                              ),
                              const SizedBox(height: 12),
                              
                              // Petunjuk Navigasi Footer
                              Padding(
                                padding: const EdgeInsets.only(bottom: 24),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Icon(Icons.keyboard_arrow_left_rounded, color: Colors.grey.shade400, size: 18),
                                    Text(
                                      " Geser untuk zikir lain ",
                                      style: TextStyle(color: Colors.grey.shade400, fontSize: 11),
                                    ),
                                    Icon(Icons.keyboard_arrow_right_rounded, color: Colors.grey.shade400, size: 18),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        )
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}