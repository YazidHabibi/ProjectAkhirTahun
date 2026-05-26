import 'package:flutter/material.dart';
import '../models/prayermodel.dart';
import '../service/prayerservice.dart';
import '../Komponen/sholat/waktu.dart';
import '../Komponen/sholat/lokasi.dart';
import '../Komponen/sholat/card.dart';

class WaktuSholatpage extends StatefulWidget {
  final String? initialCity;
  final double? latitude;
  final double? longitude;

  const WaktuSholatpage({
    Key? key,
    this.initialCity,
    this.latitude,
    this.longitude,
  }) : super(key: key);

  @override
  State<WaktuSholatpage> createState() => _WaktuSholatpageState();
}

class _WaktuSholatpageState extends State<WaktuSholatpage> {
  late Future<List<PrayerModel>> _prayerFuture;
  List<PrayerModel> _prayers = [];
  late Duration _timeRemaining;
  late String _currentCity;

  @override
  void initState() {
    super.initState();
    _currentCity = widget.initialCity ?? 'Jakarta';
    _loadPrayerTimes();
    _startTimer();
  }

  void _loadPrayerTimes() {
    // Gunakan GPS jika ada, atau gunakan city
    if (widget.latitude != null && widget.longitude != null) {
      _prayerFuture = PrayerService.getPrayerTimesByCoordinate(
        latitude: widget.latitude!,
        longitude: widget.longitude!,
      );
    } else {
      _prayerFuture = PrayerService.getPrayerTimesByCity(city: _currentCity);
    }

    _prayerFuture.then((prayers) {
      setState(() {
        _prayers = prayers;
        _updateTimeRemaining();
      });
    });
  }

  void _handleSearchCity(String city) {
    setState(() {
      _currentCity = city;
      _loadPrayerTimes();
    });
  }

  void _startTimer() {
    // Update time remaining setiap detik
    Future.delayed(const Duration(seconds: 1), () {
      if (mounted) {
        setState(() {
          _updateTimeRemaining();
        });
        _startTimer();
      }
    });
  }

  void _updateTimeRemaining() {
    final nextPrayer = PrayerService.getNextPrayer(_prayers);
    if (nextPrayer != null) {
      _timeRemaining = PrayerService.calculateTimeRemaining(nextPrayer);
    }
  }

  void _handlePrayerSettings(PrayerModel prayer) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text('Settings untuk ${prayer.title}')));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: FutureBuilder<List<PrayerModel>>(
        future: _prayerFuture,
        builder: (context, snapshot) {
          // Loading State
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Column(
              children: [
                SearchLocationWidget(onSearch: _handleSearchCity),
                const Expanded(
                  child: Center(child: CircularProgressIndicator()),
                ),
              ],
            );
          }

          // Error State
          if (snapshot.hasError) {
            return Column(
              children: [
                SearchLocationWidget(onSearch: _handleSearchCity),
                Expanded(
                  child: Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.error_outline,
                          size: 64,
                          color: Colors.red.shade400,
                        ),
                        const SizedBox(height: 16),
                        Text(
                          'Gagal memuat jadwal sholat',
                          style: TextStyle(
                            fontSize: 16,
                            color: Colors.red.shade400,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 24),
                          child: Text(
                            snapshot.error.toString(),
                            textAlign: TextAlign.center,
                            style: const TextStyle(fontSize: 12),
                          ),
                        ),
                        const SizedBox(height: 24),
                        ElevatedButton(
                          onPressed: () => setState(() => _loadPrayerTimes()),
                          child: const Text('Coba Lagi'),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            );
          }

          // Success State - INI YANG DIUBAH
          final prayers = snapshot.data ?? [];
          final nextPrayer = PrayerService.getNextPrayer(prayers);

          return SingleChildScrollView(
            child: Column(
              children: [
                // 1. Time Remaining (Paling Atas)
                if (nextPrayer != null)
                  TimeRemainingContainer(
                    remaining: _timeRemaining,
                    nextPrayerName: nextPrayer.title,
                  ),


                SearchLocationWidget(onSearch: _handleSearchCity),

               

                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: ListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: prayers.length,
                    itemBuilder: (context, index) {
                      final prayer = prayers[index];
                      return PrayerCard(
                        prayer: prayer,
                        onSettingsTap: () => _handlePrayerSettings(prayer),
                      );
                    },
                  ),
                ),
                const SizedBox(height: 16),
              ],
            ),
          );
        },
      ),
    );
  }
}
