import 'package:flutter/material.dart';
import 'package:projectakhir/Komponen/homepage/appbar.dart';
import 'package:projectakhir/Komponen/homepage/fitur(homepage).dart';
import 'package:projectakhir/Komponen/homepage/jam(homepage).dart';
import 'package:projectakhir/ProjectAkhir/qiblahpage.dart';
import 'package:projectakhir/ProjectAkhir/tasbihpage.dart';
import '../Komponen/homepage/slidebanner.dart';
// import 'package:projectakhir/Komponen/backgroundwaktu.dart';

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(color: Color(0xFF232F72)),
        child: SingleChildScrollView(
          child: Column(
            children: [
              Appbar(),
              SizedBox(height: 7),
              Padding(
                padding: const EdgeInsets.all(8),
                child: Padding(
                  padding: const EdgeInsets.all(8),
                  child: Column(
                    children: [
                      // Di dalam halaman utama Anda (Homepage)
                      Jam(),
                      SizedBox(height: 15),
                    ],
                  ),
                ),
              ),
              Container(
                width: double.infinity,
                height: 400,
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(1),
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(15),
                    topRight: Radius.circular(15),
                  ),
                ),
                child: Column(
                  children: [
                    SizedBox(height: 20),
                    // untuk fitur
                    Row(
                      spacing: 6,
                      children: [
                        const SizedBox(width: 5), // Jarak antar menu
                        Fitur(
                          judul: "Tasbih",
                          ikon: Icons
                              .fingerprint_rounded, // Atau ikon counting favorit Anda
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) =>
                                    const TasbihPage(), // Arahkan ke class halaman tasbih Anda
                              ),
                            );
                          },
                        ),
                        Fitur(
                          judul: 'Qiblah',
                          ikon: Icons.compass_calibration,
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) =>
                                    const Qiblahpage(), // Arahkan ke class halaman tasbih Anda
                              ),
                            );
                          },
                        ),
                      ],
                    ),
                    SizedBox(height: 20),
                    // banner hadist
                    BannerHadits(),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
