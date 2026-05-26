import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

class TimeRemainingContainer extends StatelessWidget {
  final Duration remaining;
  final String nextPrayerName;

  const TimeRemainingContainer({
    Key? key,
    required this.remaining,
    required this.nextPrayerName,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Memecah durasi untuk dimasukkan ke masing-masing block
    final String hours = remaining.inHours.toString().padLeft(2, '0');
    final String minutes = remaining.inMinutes.remainder(60).toString().padLeft(2, '0');
    final String seconds = remaining.inSeconds.remainder(60).toString().padLeft(2, '0');

    return Container(
      width: double.infinity,
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: const Color(0xFF32456D), 
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF00428B).withOpacity(0.3),
            blurRadius: 7,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start, // Mengubah total menjadi rata kiri
        children: [
          // --- BARIS ATAS: INFORMASI SHOLAT ---
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "S E L A N J U T N Y A",
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w600,
                      color: Colors.white.withOpacity(0.5),
                      letterSpacing: 2,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    nextPrayerName,
                    style: const TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.w800,
                      color: Colors.white,
                      letterSpacing: 0.5,
                    ),
                  ),
                ],
              ),
              // Indikator aktif/kedip yang minimalis
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 6,
                      height: 6,
                      decoration: const BoxDecoration(
                        color: Color(0xFF00FFB2), // Titik hijau neon sebagai penanda aktif
                        shape: BoxShape.circle,
                      ),
                    )
                        .animate(onPlay: (controller) => controller.repeat())
                        .fade(duration: 800.ms, begin: 0.3, end: 1.0)
                        .then()
                        .fade(duration: 800.ms, begin: 1.0, end: 0.3),
                    const SizedBox(width: 6),
                    const Text(
                      "COUNTDOWN",
                      style: TextStyle(
                        fontSize: 9,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                        letterSpacing: 1,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: 28),
          
          // Garis pemisah tipis yang elegan
          Container(
            height: 1,
            width: double.infinity,
            color: Colors.white.withOpacity(0.1),
          ),

          const SizedBox(height: 24),

          // --- BARIS UTAMA: TIME SEGMENT BLOCKS ---
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _buildTimeBlock(hours, "JAM"),
              _buildDivider(),
              _buildTimeBlock(minutes, "MENIT"),
              _buildDivider(),
              _buildTimeBlock(seconds, "DETIK"),
            ],
          ),
        ],
      ),
    );
  }

  // Widget Builder untuk Kotak Waktu (Time Block)
  Widget _buildTimeBlock(String value, String label) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 14),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.07), // Efek frosted glass halus
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: Colors.white.withOpacity(0.05),
            width: 1,
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              value,
              style: const TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.w800,
                color: Colors.white,
                height: 1,
                fontFeatures: [FontFeature.tabularFigures()], // Mencegah angka goyang
              ),
            ),
            const SizedBox(height: 6),
            Text(
              label,
              style: TextStyle(
                fontSize: 9,
                fontWeight: FontWeight.w700,
                color: Colors.white.withOpacity(0.4),
                letterSpacing: 1,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Pemisah antar kotak titik dua (:) yang elegan
  Widget _buildDivider() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: Text(
        ":",
        style: TextStyle(
          fontSize: 24,
          fontWeight: FontWeight.w300,
          color: Colors.white.withOpacity(0.3),
        ),
      ),
    );
  }
}