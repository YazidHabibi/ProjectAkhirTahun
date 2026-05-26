import 'package:flutter/material.dart';

class BannerHadits extends StatelessWidget {
  const BannerHadits({super.key});

  @override
  Widget build(BuildContext context) {
    // Daftar 5 Hadits Singkat
    final List<Map<String, String>> listHadits = [
      {
        "judul": "Senyum adalah Sedekah",
        "isi": "Senyummu di hadapan saudaramu adalah sedekah.",
        "riwayat": "HR. Tirmidzi",
      },
      {
        "judul": "Kunci Surga",
        "isi": "Janganlah engkau marah, maka bagimu surga.",
        "riwayat": "HR. Thabrani",
      },
      {
        "judul": "Berbuat Kebaikan",
        "isi": "Setiap kebaikan (sekecil apapun) adalah sedekah.",
        "riwayat": "HR. Bukhari",
      },
      {
        "judul": "Inti Ibadah",
        "isi": "Doa adalah inti sari dari ibadah.",
        "riwayat": "HR. Tirmidzi",
      },
      {
        "judul": "Kebersihan",
        "isi": "Kesucian (kebersihan) itu adalah sebagian dari iman.",
        "riwayat": "HR. Muslim",
      },
    ];

    return SizedBox(
      height: 180, // Tinggi banner
      child: PageView.builder(
        itemCount: listHadits.length,
        controller: PageController(viewportFraction: 0.9),
        itemBuilder: (context, index) {
          return _buildSlideBanner(
            listHadits[index]['judul']!,
            listHadits[index]['isi']!,
            listHadits[index]['riwayat']!,
          );
        },
      ),
    );
  }

  Widget _buildSlideBanner(String judul, String isi, String riwayat) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Color(0xFF00428B),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            flex: 2,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  judul,
                  style: const TextStyle(
                    color: Colors.white70,
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  isi,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 10),

                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    riwayat,
                    style: const TextStyle(
                      color: Color(0xFF166159),
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ),

          Expanded(
            flex: 1,
            child: Container(
              alignment: Alignment.centerRight,
              child: Icon(
                Icons.format_quote_rounded,
                color: Colors.white.withOpacity(0.2),
                size: 80,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
