import 'dart:async';
import 'package:flutter/material.dart';

class Appbar extends StatefulWidget {
  const Appbar({super.key});

  @override
  State<Appbar> createState() => _AppbarState();
}

class _AppbarState extends State<Appbar> {
  String _currentDateTimeString = "";
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _updateTime();
    _timer = Timer.periodic(
      const Duration(seconds: 1),
      (Timer t) => _updateTime(),
    );
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _updateTime() {
    final DateTime now = DateTime.now();

    const namaHari = [
      'Minggu',
      'Senin',
      'Selasa',
      'Rabu',
      'Kamis',
      'Jumat',
      'Sabtu',
    ];
    const namaBulan = [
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

    final String hari = namaHari[now.weekday % 7];
    final String tanggal = now.day.toString();
    final String bulan = namaBulan[now.month - 1];
    final String tahun = now.year.toString();

    if (mounted) {
      setState(() {
        // Pembersihan format separator agar lebih manis dan standar internasional
        _currentDateTimeString = "$hari, $tanggal $bulan $tahun";
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      // Padding disesuaikan agar memberikan sela napas yang pas dengan lengkungan status bar
      padding: const EdgeInsets.only(left: 20, right: 20, top: 16, bottom: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // --- IKON MENU UTAMA (KIRI) ---
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.white.withOpacity(0.15),
              // Tambahkan border tipis transparan untuk efek premium ring
              border: Border.all(
                color: Colors.white.withOpacity(0.1),
                width: 1,
              ),
            ),
            child: const Icon(
              Icons.notes_rounded,
              color: Colors.white,
              size: 20,
            ),
          ),

          // --- INFORMASI HEADER BERTUMPUK (KANAN) ---
          Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment:
                CrossAxisAlignment.end, // Memaksa teks rata kanan
            children: [
              // 1. Teks Tanggal Masehi Real-time
              Text(
                _currentDateTimeString,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 14,
                  fontWeight:
                      FontWeight.w600, // Sedikit lebih tebal agar terbaca jelas
                  letterSpacing: 0.2,
                ),
              ),
              
            ],
          ),
        ],
      ),
    );
  }
}
