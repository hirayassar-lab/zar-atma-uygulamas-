import 'package:flutter/material.dart';
import 'dart:math'; // Rastgele sayı üretmek için bu kütüphane şart

void main() {
  runApp(
    MaterialApp(
      debugShowCheckedModeBanner: false, // Sağ üstteki "Debug" bandını kaldırır
      home: Scaffold(
        backgroundColor: Colors.redAccent, // Arka plan rengi
        appBar: AppBar(
          title: const Text('Zar Atma Oyunu'),
          backgroundColor: Colors.red,
          centerTitle: true,
        ),
        body: const ZarSayfasi(),
      ),
    ),
  );
}

class ZarSayfasi extends StatefulWidget {
  const ZarSayfasi({super.key});

  @override
  State<ZarSayfasi> createState() => _ZarSayfasiState();
}

class _ZarSayfasiState extends State<ZarSayfasi> {
  // Başlangıç değerleri
  int solZarNo = 1;
  int sagZarNo = 1;

  // Zarları değiştiren fonksiyonumuz
  void zarDegistir() {
    setState(() {
      // 1 ile 6 arasında rastgele sayı atıyoruz
      solZarNo = Random().nextInt(6) + 1;
      sagZarNo = Random().nextInt(6) + 1;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // EĞER ÇİFT ATILDIYSA BU MESAJI GÖSTER
          if (solZarNo == sagZarNo)
            const Padding(
              padding: EdgeInsets.only(bottom: 20.0),
              child: Text(
                'Tebrikler, Çift Attınız! 🎉',
                style: TextStyle(
                  fontSize: 24,
                  color: Colors.yellowAccent,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

          // TOPLAM PUAN YAZISI
          Text(
            'Toplam Puan: ${solZarNo + sagZarNo}',
            style: const TextStyle(
              fontSize: 32,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),

          const SizedBox(height: 40), // Mesafe koymak için boş kutu

          // ZARLARIN YAN YANA DURDUĞU SATIR
          Row(
            children: [
              Expanded(
                child: TextButton(
                  onPressed: zarDegistir,
                  child: Image.asset('assets/zar$solZarNo.png'),
                ),
              ),
              Expanded(
                child: TextButton(
                  onPressed: zarDegistir,
                  child: Image.asset('assets/zar$sagZarNo.png'),
                ),
              ),
            ],
          ),
          
          const SizedBox(height: 30),

          // ALTTAKİ BUTON (Alternatif tıklama alanı)
          ElevatedButton(
            onPressed: zarDegistir,
            style: ElevatedButton.styleFrom(backgroundColor: Colors.white),
            child: const Text(
              'ZARLARI AT',
              style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }
}