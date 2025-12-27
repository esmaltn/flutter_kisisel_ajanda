import 'package:flutter/material.dart';

// Bu widget, takvimdeki her bir gün kutucuğunu temsil eder.
// Stateless olmasının sebebi: Kendi hafızası yoktur, sadece üstten gelen veriyi gösterir.
class DayCell extends StatelessWidget {
  //  Kutucuğun Özellikleri
  final int day;
  final bool isToday;
  final bool isSelected;
  final bool hasNote;
  final VoidCallback onTap;

  const DayCell({
    super.key,
    required this.day,
    this.isToday = false, // Varsayılan olarak bugün değil
    this.isSelected = false, // Varsayılan olarak seçili değil
    this.hasNote = false, // Varsayılan olarak not yok
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    // GestureDetector: Sıradan bir kutuya tıklanabilme özelliği kazandırır.
    return GestureDetector(
      onTap: onTap, // Tıklanınca üst sınıftan gelen emri uygula
      child: Container(
        margin: const EdgeInsets.all(
          4,
        ), // Kutular birbirine yapışmasın diye boşluk
        decoration: BoxDecoration(
          // EVET -> Koyu Mavi (Indigo)
          // HAYIR -> Peki Bugün mü? -> EVET (Açık Mavi) -> HAYIR (Beyaz)
          color: isSelected
              ? Colors.indigo
              : (isToday ? Colors.indigo.withValues(alpha: 0.2) : Colors.white),

          borderRadius: BorderRadius.circular(12), // Köşeleri yuvarlat
          // Kenarlık Rengi: Seçiliyse mavi, değilse gri
          border: Border.all(
            color: isSelected ? Colors.indigo : Colors.grey.shade300,
          ),

          // Gölge: Sadece seçiliyse gölge ekle
          boxShadow: [
            if (isSelected)
              BoxShadow(
                color: Colors.indigo.withValues(alpha: 0.2),
                blurRadius: 8,
                offset: const Offset(0, 4),
              ),
          ],
        ),

        // İçerik: Sayı ve Nokta alt alta dursun diye Column kullanıyoruz
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center, // Dikeyde ortala
          children: [
            // Günün Numarası
            Text(
              "$day",
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                // Yazı Rengi: Seçiliyse beyaz (arkaplan mavi çünkü), değilse siyah
                color: isSelected ? Colors.white : Colors.black87,
              ),
            ),

            // --- Kırmızı Nokta Mantığı ---
            // Eğer not varsa (hasNote == true) bu kutuyu göster
            if (hasNote)
              Container(
                margin: const EdgeInsets.only(
                  top: 4,
                ), // Sayı ile nokta arası boşluk
                width: 6,
                height: 6,
                decoration: BoxDecoration(
                  // Nokta Rengi: Arkaplan maviyse nokta beyaz olsun, yoksa kırmızı
                  color: isSelected ? Colors.white : Colors.redAccent,
                  shape: BoxShape.circle, // Yuvarlak şekil
                ),
              ),
          ],
        ),
      ),
    );
  }
}
