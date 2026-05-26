import 'package:flutter/material.dart';
import '../../models/prayermodel.dart';
import '../../service/prayerservice.dart';

class PrayerCard extends StatelessWidget {
  final PrayerModel prayer;
  final VoidCallback? onSettingsTap;

  const PrayerCard({Key? key, required this.prayer, this.onSettingsTap})
    : super(key: key);

  // Helper untuk menentukan ikon berdasarkan nama waktu sholat secara dinamis
  IconData _getPrayerIcon(String title) {
    final name = title.toLowerCase();
    if (name.contains('fajr') || name.contains('subuh')) {
      return Icons.wb_twilight_rounded; // Ikon fajar
    } else if (name.contains('dhuhr') || name.contains('dzuhur')) {
      return Icons.wb_sunny_rounded; // Ikon matahari terik
    } else if (name.contains('asr') || name.contains('ashar')) {
      return Icons.wb_cloudy_rounded; // Ikon matahari teduh/berawan
    } else if (name.contains('maghrib')) {
      return Icons.dark_mode_rounded; // Ikon senja/bulan petang
    } else if (name.contains('isha') || name.contains('isya')) {
      return Icons.bedtime_rounded; // Ikon malam bintang/bulan
    }
    return Icons.access_time_filled_rounded; // Ikon default jika tidak cocok
  }

  @override
  Widget build(BuildContext context) {
    final isCompleted = PrayerService.isPrayerCompleted(prayer.time);
    const primaryThemeColor = Color(0xFF32456D);
    const softGreenCompleted = Color(0xFF2E7D32);

    return Container(
      margin: const EdgeInsets.only(bottom: 12, left: 16, right: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
        border: Border.all(
          color: isCompleted
              ? softGreenCompleted.withOpacity(0.08)
              : primaryThemeColor.withOpacity(0.05),
          width: 1,
        ),
      ),
      // Menggunakan ClipRDRect + InkWell agar seluruh area kartu interaktif saat ditekan
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: () {}, // Tambahkan aksi jika seluruh kartu ditekan
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Row(
                children: [
                  // --- KOTAK IKON DINAMIS (TANPA MASJID) ---
                  Container(
                    width: 46,
                    height: 46,
                    decoration: BoxDecoration(
                      color: isCompleted
                          ? softGreenCompleted.withOpacity(0.08)
                          : primaryThemeColor.withOpacity(0.06),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(
                      isCompleted
                          ? Icons
                                .check_circle_rounded // Jika selesai, ikon jadi centang sukses
                          : _getPrayerIcon(
                              prayer.title,
                            ), // Jika belum, ikon alam/waktu dinamis
                      color: isCompleted
                          ? softGreenCompleted
                          : primaryThemeColor,
                      size: 22,
                    ),
                  ),

                  const SizedBox(width: 16),

                  // --- NAMA DAN WAKTU SHOLAT ---
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          prayer.title,
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w700,
                            color: isCompleted
                                ? Colors.black45
                                : Colors.black87,
                            letterSpacing: 0.2,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          prayer.time,
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w500,
                            color: isCompleted
                                ? Colors.grey[400]
                                : Colors.grey[600],
                          ),
                        ),
                      ],
                    ),
                  ),

                  // --- STATUS BADGE (GAYA KAPSUL MINIMALIS) ---
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 5,
                    ),
                    decoration: ShapeDecoration(
                      shape:
                          const StadiumBorder(), // Berbentuk kapsul sempurna yang rapi
                      color: isCompleted
                          ? softGreenCompleted.withOpacity(0.08)
                          : primaryThemeColor.withOpacity(0.08),
                    ),
                    child: Text(
                      isCompleted ? 'Selesai' : 'Akan Datang',
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                        color: isCompleted
                            ? softGreenCompleted
                            : primaryThemeColor,
                      ),
                    ),
                  ),

                  const SizedBox(width: 8),

                  // --- TOMBOL NOTIFIKASI / SETTINGS ---
                  IconButton(
                    icon: Icon(
                      Icons.notifications_active_rounded,
                      size: 18,
                      color: isCompleted ? Colors.grey[300] : Colors.grey[400],
                    ),
                    onPressed: onSettingsTap,
                    constraints:
                        const BoxConstraints(), // Menghilangkan padding bawaan bunderan button
                    padding: const EdgeInsets.all(8),
                    splashRadius: 20,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
