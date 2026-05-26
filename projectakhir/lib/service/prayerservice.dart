import '../models/prayermodel.dart';
import '../service/apihelper.dart';

class PrayerService {
  /// Convert PrayerModel dari API ke Prayer model
  static PrayerModel _convertToPrayer(PrayerModel model) {
    return PrayerModel(
      title: model.title,
      time: model.time,
      isActive: _getPrayerStatus(model.time),
    );
  }

  /// Determine status berdasarkan waktu sekarang
  static bool _getPrayerStatus(String prayerTime) {
    try {
      final parts = prayerTime.split(':');
      final hour = int.parse(parts[0]);
      final minute = int.parse(parts[1]);
      final now = DateTime.now();
      final prayerDateTime = DateTime(
        now.year,
        now.month,
        now.day,
        hour,
        minute,
      );

      if (now.isAfter(prayerDateTime)) {
        return false; // completed
      } else {
        return true; // upcoming
      }
    } catch (e) {
      return true; // default upcoming
    }
  }

  /// Get prayer times by city
  static Future<List<PrayerModel>> getPrayerTimesByCity({
    required String city,
    String country = 'Indonesia',
  }) async {
    try {
      final prayerModels = await ApiHelper.getPrayerTimes(
        city: city,
        country: country,
      );

      return prayerModels
          .map((model) => PrayerModel(
                title: model.title,
                time: model.time,
                isActive: _getPrayerStatus(model.time),
              ))
          .toList();
    } catch (e) {
      throw Exception('Gagal mengambil data solat: ${e.toString()}');
    }
  }

  /// Get prayer times by coordinate (GPS)
  static Future<List<PrayerModel>> getPrayerTimesByCoordinate({
    required double latitude,
    required double longitude,
  }) async {
    try {
      final prayerModels = await ApiHelper.getPrayerByCoordinate(
        latitude: latitude,
        longitude: longitude,
      );

      return prayerModels
          .map((model) => PrayerModel(
                title: model.title,
                time: model.time,
                isActive: _getPrayerStatus(model.time),
              ))
          .toList();
    } catch (e) {
      throw Exception('Gagal mengambil data solat: ${e.toString()}');
    }
  }

  /// Calculate time remaining sampai next prayer
  static Duration calculateTimeRemaining(PrayerModel nextPrayer) {
    try {
      final parts = nextPrayer.time.split(':');
      final hour = int.parse(parts[0]);
      final minute = int.parse(parts[1]);

      final now = DateTime.now();
      var prayerDateTime = DateTime(
        now.year,
        now.month,
        now.day,
        hour,
        minute,
      );

      if (now.isAfter(prayerDateTime)) {
        prayerDateTime = prayerDateTime.add(const Duration(days: 1));
      }

      return prayerDateTime.difference(now);
    } catch (e) {
      return Duration.zero;
    }
  }

  /// Get next prayer dari list (yang belum selesai / isActive = true)
  static PrayerModel? getNextPrayer(List<PrayerModel> prayers) {
    try {
      return prayers.firstWhere(
        (prayer) => prayer.isActive == true,
        orElse: () => prayers.first,
      );
    } catch (e) {
      return prayers.isNotEmpty ? prayers.first : null;
    }
  }

  /// Check apakah prayer sudah lewat
  static bool isPrayerCompleted(String prayerTime) {
    try {
      final parts = prayerTime.split(':');
      final hour = int.parse(parts[0]);
      final minute = int.parse(parts[1]);

      final now = DateTime.now();
      final prayerDateTime = DateTime(
        now.year,
        now.month,
        now.day,
        hour,
        minute,
      );

      return now.isAfter(prayerDateTime);
    } catch (e) {
      return false;
    }
  }

  // =========================================================================
  // TUNAS BARU: 2 FUNGSI BERIKUT YANG DI-PASTE KE FILE ASLI ANDA
  // =========================================================================

  /// Mengambil sisa detik secara real-time untuk komponen jam digital
  static int getSecondsRemainingToNextPrayer(List<PrayerModel> prayers) {
    if (prayers.isEmpty) return 0;

    final now = DateTime.now();
    PrayerModel? nextPrayer;

    for (var prayer in prayers) {
      try {
        final parts = prayer.time.split(':');
        final prayerDateTime = DateTime(
          now.year,
          now.month,
          now.day,
          int.parse(parts[0]),
          int.parse(parts[1]),
        );

        if (prayerDateTime.isAfter(now)) {
          nextPrayer = prayer;
          break; 
        }
      } catch (_) {}
    }

    nextPrayer ??= prayers.first;
    final duration = calculateTimeRemaining(nextPrayer);
    return duration.inSeconds;
  }

  /// Mengambil nama sholat berikutnya secara dinamis untuk judul komponen jam
  static String getNextPrayerTitle(List<PrayerModel> prayers) {
    if (prayers.isEmpty) return "...";
    final now = DateTime.now();
    
    for (var prayer in prayers) {
      try {
        final parts = prayer.time.split(':');
        final prayerDateTime = DateTime(
          now.year, now.month, now.day,
          int.parse(parts[0]), int.parse(parts[1]),
        );
        if (prayerDateTime.isAfter(now)) {
          return prayer.title;
        }
      } catch (_) {}
    }
    return prayers.first.title; 
  }
}