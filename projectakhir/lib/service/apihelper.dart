import 'dart:convert';

import '../models/prayermodel.dart';
import 'package:http/http.dart' as http;

class ApiHelper {
  /// =========================================
  /// GET PRAYER BY CITY
  /// =========================================
  ///
  /// Mengambil jadwal solat berdasarkan kota
  ///
  static Future<List<PrayerModel>> getPrayerTimes({
    required String city,
    String country = 'Indonesia',
  }) async {
    final url =
        'https://api.aladhan.com/v1/timingsByCity?city=$city&country=$country&method=11';

    final response = await http.get(Uri.parse(url));

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);

      final timings = data['data']['timings'];

      return generatePrayerList(timings);
    } else {
      throw Exception('Gagal mengambil jadwal solat');
    }
  }

  /// =========================================
  /// GET PRAYER BY GPS
  /// =========================================
  ///
  /// Mengambil jadwal solat
  /// berdasarkan latitude longitude
  ///
  static Future<List<PrayerModel>> getPrayerByCoordinate({
    required double latitude,
    required double longitude,
  }) async {
    /// URL API COORDINATE
    final url =
        'https://api.aladhan.com/v1/timings?latitude=$latitude&longitude=$longitude&method=11';

    /// REQUEST API
    final response = await http.get(Uri.parse(url));

    /// JIKA BERHASIL
    if (response.statusCode == 200) {
      /// JSON DECODE
      final data = jsonDecode(response.body);

      /// AMBIL TIMINGS
      final timings = data['data']['timings'];

      /// RETURN LIST
      return generatePrayerList(timings);
    } else {
      throw Exception('Gagal mengambil prayer GPS');
    }
  }

  /// =========================================
  /// GENERATE LIST PRAYER
  /// =========================================
  ///
  /// Digunakan agar code tidak duplicate
  ///
  static List<PrayerModel> generatePrayerList(dynamic timings) {
    return [
      PrayerModel(title: 'Subuh', time: timings['Fajr'], isActive: false),

      PrayerModel(title: 'Terbit', time: timings['Sunrise'], isActive: false),

      PrayerModel(title: 'Dzuhur', time: timings['Dhuhr'], isActive: true),

      PrayerModel(title: 'Ashar', time: timings['Asr'], isActive: false),

      PrayerModel(title: 'Maghrib', time: timings['Maghrib'], isActive: false),

      PrayerModel(title: 'Isya', time: timings['Isha'], isActive: false),
    ];
  }
}