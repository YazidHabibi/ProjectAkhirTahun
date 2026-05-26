// lib/models/prayermodel.dart

enum PrayerStatus {
  completed,  // Waktu sudah lewat
  upcoming,   // Waktu belum tiba
}

class PrayerModel {
  final String title;
  final String time;
  final bool isActive;

  PrayerModel({
    required this.title,
    required this.time,
    required this.isActive,
  });
}