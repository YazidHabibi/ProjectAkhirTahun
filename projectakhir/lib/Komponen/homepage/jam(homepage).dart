import 'dart:async';
import 'package:flutter/material.dart';
import '../../models/prayermodel.dart';
import '../../service/prayerservice.dart';

class Jam extends StatefulWidget {
  const Jam({super.key});

  @override
  State<Jam> createState() => _JamState();
}

class _JamState extends State<Jam> {
  String _currentJamMenit = "00:00";
  String _currentDetik = "00";
  String _nextPrayerTitle = "...";
  int _countdownSeconds = 0;
  Timer? _timer;
  List<PrayerModel> _listPrayerLocal = [];

  @override
  void initState() {
    super.initState();
    _ambilDataJadwalSholat();
    
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      _updateClockAndTimer();
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  Future<void> _ambilDataJadwalSholat() async {
    try {
      final data = await PrayerService.getPrayerTimesByCity(city: 'Jakarta');
      if (mounted) {
        setState(() {
          _listPrayerLocal = data;
        });
      }
    } catch (e) {
      print("Gagal memuat jadwal sholat di widget jam: $e");
    }
  }

  void _updateClockAndTimer() {
    final now = DateTime.now();
    
    if (mounted) {
      setState(() {
        _currentJamMenit = "${now.hour.toString().padLeft(2, '0')}:${now.minute.toString().padLeft(2, '0')}";
        _currentDetik = now.second.toString().padLeft(2, '0');

        if (_listPrayerLocal.isNotEmpty) {
          _countdownSeconds = PrayerService.getSecondsRemainingToNextPrayer(_listPrayerLocal);
          _nextPrayerTitle = PrayerService.getNextPrayerTitle(_listPrayerLocal);
        }
      });
    }
  }

  IconData _getDynamicIcon(String title) {
    final name = title.toLowerCase();
    if (name.contains('fajr') || name.contains('subuh')) return Icons.wb_twilight_rounded;
    if (name.contains('dhuhr') || name.contains('dzuhur')) return Icons.wb_sunny_rounded;
    if (name.contains('asr') || name.contains('ashar')) return Icons.wb_cloudy_rounded;
    if (name.contains('maghrib')) return Icons.dark_mode_rounded;
    if (name.contains('isha') || name.contains('isya')) return Icons.bedtime_rounded;
    return Icons.access_time_filled_rounded;
  }

  // --- MERAPIKAN FORMAT HITUNG MUNDUR ---
  String _formatCountdown(int totalSeconds) {
    if (totalSeconds <= 0) return "00:00:00";
    int hours = totalSeconds ~/ 3600;
    int minutes = (totalSeconds % 3600) ~/ 60;
    int seconds = totalSeconds % 60;

    // Menghilangkan spasi liar pada separator ":" agar teks angka tidak bergeser-geser (jumping)
    return "${hours.toString().padLeft(2, '0')}:${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}";
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        // --- 1. NAMA SHOLAT & IKON ---
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              _nextPrayerTitle,
              style: const TextStyle(
                color: Colors.white, 
                fontSize: 28, 
                fontWeight: FontWeight.bold,
                letterSpacing: 0.5,
              ),
            ),
            const SizedBox(width: 8),
            Icon(
              _getDynamicIcon(_nextPrayerTitle), 
              color: Colors.white, 
              size: 26,
            ),
          ],
        ),

        const SizedBox(height: 2),

        // --- 2. DISPLAY JAM DIGITAL UTAMA ---
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.baseline,
          textBaseline: TextBaseline.alphabetic,
          children: [
            Text(
              _currentJamMenit,
              style: const TextStyle(
                color: Colors.white, 
                fontSize: 76, // Sedikit dinaikkan ukurannya agar lebih dominan sebagai hero elemen
                fontWeight: FontWeight.bold, 
                height: 1.1,
                letterSpacing: -1,
              ),
            ),
            const SizedBox(width: 6),
            Text(
              _currentDetik,
              style: TextStyle(
                color: Colors.white.withOpacity(0.55), // Kontras diturunkan tipis agar fokus mata tetap ke Jam Utama
                fontSize: 20, 
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),

        const SizedBox(height: 16),

        // --- 3. CAPSULE CHIP SISA WAKTU (NASIONALISASI BAHASA) ---
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.12), // Efek glassmorphism transparan yang elegan
            borderRadius: BorderRadius.circular(30),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // Angka Countdown
              Text(
                _formatCountdown(_countdownSeconds),
                style: const TextStyle(
                  color: Colors.white, 
                  fontSize: 13, 
                  fontWeight: FontWeight.bold,
                  letterSpacing: 0.5,
                ),
              ),
              
              const SizedBox(width: 10),
              
              // Garis Pembatas Tipis Vertikal
              Container(
                width: 1, 
                height: 12, 
                color: Colors.white.withOpacity(0.25),
              ),
              
              const SizedBox(width: 10),
              
              // Teks Bahasa Indonesia (Menggantikan Teks Arab Sebelumnya)
              const Text(
                "Sholat Berikutnya",
                style: TextStyle(
                  color: Colors.white70, 
                  fontSize: 12, 
                  fontWeight: FontWeight.w500,
                  letterSpacing: 0.2,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}