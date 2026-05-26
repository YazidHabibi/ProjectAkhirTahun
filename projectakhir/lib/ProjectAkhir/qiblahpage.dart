import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'dart:math' as math;
import 'package:smooth_compass_new/utils/src/compass_ui.dart';

class Qiblahpage extends StatefulWidget {
  const Qiblahpage({super.key});

  @override
  State<Qiblahpage> createState() => _QiblahpageState();
}

class _QiblahpageState extends State<Qiblahpage> {
  bool _hasPermission = false;
  bool _isLoading = true;

  // Warna Tema Premium
  static const Color colorNavyDeep = Color(0xFF0A192F);
  static const Color colorNavyLight = Color(0xFF112240);
  static const Color colorGold = Color(0xFFC5A059);
  static const Color colorGoldBright = Color(0xFFFFD700);

  @override
  void initState() {
    super.initState();
    _checkPermission();
  }

  Future<void> _checkPermission() async {
    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }
    setState(() {
      _hasPermission =
          (permission == LocationPermission.always ||
          permission == LocationPermission.whileInUse);
      _isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [colorNavyDeep, colorNavyLight],
          ),
        ),
        child: SafeArea(
          child: _isLoading
              ? const Center(child: CircularProgressIndicator(color: colorGold))
              : _buildContent(),
        ),
      ),
    );
  }

  Widget _buildContent() {
    return Column(
      children: [
        // --- TOMBOL KEMBALI & HEADER PREMIUM ---
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 10.0),
          child: Row(
            children: [
              // Tombol Kembali Custom
              IconButton(
                icon: const Icon(
                  Icons.arrow_back_ios_new_rounded,
                  color: colorGold,
                ),
                onPressed: () {
                  Navigator.pop(
                    context,
                  ); // <--- Ini perintah untuk kembali ke halaman sebelumnya
                },
              ),
              const Spacer(),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  const Text(
                    "ARAH KIBLAT",
                    style: TextStyle(
                      color: colorGold,
                      fontSize: 18, // Ukuran disesuaikan agar pas dalam Row
                      fontWeight: FontWeight.bold,
                      letterSpacing: 2,
                    ),
                  ),
                  const Text(
                    "Qibla Direction",
                    style: TextStyle(color: Colors.white54, fontSize: 10),
                  ),
                ],
              ),
              const SizedBox(width: 8), // Jarak pemanis di kanan
            ],
          ),
        ),

        Expanded(
          child: Center(
            child: !_hasPermission ? _buildPermissionDenied() : _buildCompass(),
          ),
        ),

        _buildFooter(),
        const SizedBox(height: 20),
      ],
    );
  }

  Widget _buildCompass() {
    return SmoothCompass(
      isQiblahCompass: true,
      compassBuilder: (context, snapshot, child) {
        final double turns = snapshot?.data?.turns ?? 0.0;
        // Deteksi jika hampir tepat 0 derajat (menghadap Ka'bah)
        final bool isAligned =
            (turns.abs() % 1.0 < 0.01) || (turns.abs() % 1.0 > 0.99);

        return Stack(
          alignment: Alignment.center,
          children: [
            // 1. Efek Cahaya di Belakang (Glow)
            AnimatedContainer(
              duration: const Duration(milliseconds: 500),
              width: 300,
              height: 300,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: isAligned
                        ? colorGold.withOpacity(0.3)
                        : Colors.transparent,
                    blurRadius: 50,
                    spreadRadius: 10,
                  ),
                ],
              ),
            ),

            // 2. Piringan Derajat (Static Background)
            _buildCompassFace(),

            // 3. Jarum Kompas Berputar
            AnimatedRotation(
              turns: turns,
              duration: const Duration(milliseconds: 400),
              curve: Curves.easeOutCubic,
              child: _buildPremiumNeedle(isAligned),
            ),
          ],
        );
      },
    );
  }

  // Desain Piringan Kompas dengan Garis Derajat
  Widget _buildCompassFace() {
    return Container(
      width: 280,
      height: 280,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: colorGold.withOpacity(0.2), width: 2),
        gradient: RadialGradient(
          colors: [Colors.white.withOpacity(0.05), Colors.transparent],
        ),
      ),
      child: Stack(
        children: List.generate(36, (index) {
          return Transform.rotate(
            angle: (index * 10) * (math.pi / 180),
            child: Align(
              alignment: Alignment.topCenter,
              child: Container(
                margin: const EdgeInsets.only(top: 10),
                width: index % 9 == 0 ? 3 : 1,
                height: index % 9 == 0 ? 15 : 8,
                color: index % 9 == 0 ? colorGold : Colors.white24,
              ),
            ),
          );
        }),
      ),
    );
  }

  // Desain Jarum Emas Premium
  Widget _buildPremiumNeedle(bool isAligned) {
    return SizedBox(
      width: 280,
      height: 280,
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Badan Jarum
          Column(
            children: [
              const SizedBox(height: 30),
              Icon(
                Icons.location_on,
                size: 60,
                color: isAligned ? colorGoldBright : colorGold,
              ),
              const Spacer(),
            ],
          ),
          // Titik Tengah (Pivot)
          Container(
            width: 12,
            height: 12,
            decoration: const BoxDecoration(
              color: colorGold,
              shape: BoxShape.circle,
              boxShadow: [BoxShadow(color: Colors.black54, blurRadius: 4)],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFooter() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 30),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.05),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white10),
      ),
      child: const Row(
        children: [
          Icon(Icons.info_outline, color: colorGold, size: 20),
          SizedBox(width: 15),
          Expanded(
            child: Text(
              "Pastikan HP berada di posisi datar untuk hasil yang paling akurat.",
              style: TextStyle(color: Colors.white70, fontSize: 11),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPermissionDenied() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Icon(Icons.location_off, color: Colors.redAccent, size: 50),
        const SizedBox(height: 20),
        const Text(
          "Izin Lokasi Dibutuhkan",
          style: TextStyle(color: Colors.white),
        ),
      ],
    );
  }
}
