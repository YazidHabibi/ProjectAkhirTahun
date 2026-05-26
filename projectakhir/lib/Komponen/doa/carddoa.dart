import 'package:flutter/material.dart';
import '../../data/datadoa.dart';

class SwipeableCardDoa extends StatelessWidget {
  final DoaModel data;
  final int index;
  final int totalLength;

  const SwipeableCardDoa({
    super.key,
    required this.data,
    required this.index,
    required this.totalLength,
  });

  @override
  Widget build(BuildContext context) {
    final parts = data.isiDoa.split('\n\nArtinya:\n');
    final teksArab = parts[0].trim();
    final teksArtinya = parts.length > 1 ? parts[1].trim() : '';

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 30),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(30),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF0D47A1).withOpacity(0.1),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // --- HEADER KARTU (Warna Biru) ---
          Container(
            padding: const EdgeInsets.all(24),
            decoration: const BoxDecoration(
              color: Color(0xFF0D47A1),
              borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
            ),
            child: Column(
              children: [
                Text(
                  "${index + 1} / $totalLength",
                  style: const TextStyle(color: Colors.white70, fontSize: 12, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 12),
                const Icon(Icons.menu_book_rounded, color: Colors.white, size: 45),
                const SizedBox(height: 16),
                Text(
                  data.judul,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 22,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  data.subtitle,
                  textAlign: TextAlign.center,
                  style: const TextStyle(color: Colors.white70, fontSize: 14),
                ),
              ],
            ),
          ),

          // --- BODY KARTU (Isi Doa) ---
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: const Color(0xFFF8FAFC),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: const Color(0xFFE2E8F0)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // --- TEKS ARAB (Ukuran Dipaskan & Ganti Font) ---
                    Text(
                      teksArab,
                      textDirection: TextDirection.rtl,
                      textAlign: TextAlign.right,
                      style: const TextStyle(
                        fontFamily: 'Amiri', // Menggunakan font Arab yang indah seperti mushaf
                        fontSize: 22, // Diturunkan agar tidak kebesaran
                        color: Color(0xFF1E293B),
                        height: 1.9, // Jarak baris dipaskan agar tidak terlalu renggang tapi harakat tetap aman
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    
                    if (teksArtinya.isNotEmpty) ...[
                      const SizedBox(height: 16),
                      const Divider(color: Color(0xFFE2E8F0), thickness: 1),
                      const SizedBox(height: 16),
                      Text(
                        "Artinya:\n$teksArtinya",
                        textAlign: TextAlign.justify,
                        style: const TextStyle(
                          fontSize: 14,
                          color: Color(0xFF4A5568),
                          height: 1.6,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ),

          // --- FOOTER KARTU (Petunjuk Geser) ---
          const Padding(
            padding: EdgeInsets.only(bottom: 20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.keyboard_arrow_left, color: Colors.grey, size: 20),
                Text(
                  " Geser untuk doa lain ",
                  style: TextStyle(color: Colors.grey, fontSize: 12),
                ),
                Icon(Icons.keyboard_arrow_right, color: Colors.grey, size: 20),
              ],
            ),
          )
        ],
      ),
    );
  }
}