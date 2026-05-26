import 'package:flutter/material.dart';

class Fitur extends StatelessWidget {
  final String judul;
  final IconData ikon;
  final VoidCallback onTap;

  const Fitur({
    super.key,
    required this.judul,
    required this.ikon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    // Sinkronisasi warna utama dengan tema dasar aplikasi Anda
    const primaryThemeColor = Color(0xFF005BC4);

    return Expanded(
      child: Container(
        width: 170,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20), 
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.06), 
              blurRadius: 12,
              offset: const Offset(1, 4),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(20),
          child: Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: onTap,
              highlightColor: primaryThemeColor.withOpacity(0.02),
              splashColor: primaryThemeColor.withOpacity(0.08),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 22, horizontal: 16),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // --- LINGKARAN IKON DENGAN GRADASI LEMBUT ---
                    Container(
                      width: 56,
                      height: 56,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [
                            primaryThemeColor.withOpacity(0.12),
                            primaryThemeColor.withOpacity(0.02),
                          ],
                        ),
                      ),
                      child: Icon(
                        ikon, 
                        color: primaryThemeColor, 
                        size: 26,
                      ),
                    ),
                    
                    const SizedBox(height: 14),
                    
                    // --- TEKS JUDUL FITUR ---
                    Text(
                      judul,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                        color: Colors.black87,
                        letterSpacing: 0.1,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}