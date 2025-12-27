import 'package:flutter/material.dart';
import '../widgets/day_cell.dart';

class CalendarScreen extends StatefulWidget {
  const CalendarScreen({super.key});

  @override
  State<CalendarScreen> createState() => _CalendarScreenState();
}

class _CalendarScreenState extends State<CalendarScreen> {
  // Takvimde o an görüntülenen tarih ve seçilen gün
  DateTime _currentDate =
      DateTime.now(); //current date ekranda hangi ay gösterilir onu tutar.uygulama açıldığında dtae time now ile bugünün tarihini alır
  DateTime? _selectedDate; //kullanıcının seçtiği günü tutar

  // Notları geçici olarak hafızada tutan liste (Kapanınca silinir)
  final Map<String, String> _notes =
      {}; //tarihi anahtar olarak alır,notun içeeirğiğini değer olarak alır

  // Tarihi yazıya çeviren yardımcı (Örn: 2025-12-12)
  String _formatDateKey(DateTime date) {
    return "${date.year}-${date.month}-${date.day}";
  } //tarihi metine çevirir çünkü date time nesneelri saat dakika içeridği için karşılaştırma zordur

  // Ayları ileri veya geri değiştiren fonksiyon
  void _changeMonth(int increment) {
    setState(() {
      _currentDate = DateTime(
        _currentDate.year,
        _currentDate.month + increment,
      );
    });
  }

  // Ekrana not ekleme penceresini açan fonksiyon
  void _showNoteDialog(DateTime date) {
    String key = _formatDateKey(date);
    TextEditingController noteController = TextEditingController(
      text: _notes[key] ?? "",
    );

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        //not ekleme penceresi
        title: Text("${date.day}.${date.month}.${date.year} İçin Not"),
        content: TextField(
          controller: noteController,
          decoration: const InputDecoration(
            hintText: "Notunuzu buraya girin...",
            border: OutlineInputBorder(),
          ),
          maxLines: 3,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("İptal"),
          ),
          ElevatedButton(
            onPressed: () {
              setState(() {
                // Not boşsa sil, doluysa kaydet
                if (noteController.text.isEmpty) {
                  _notes.remove(key);
                } else {
                  _notes[key] = noteController.text;
                }
              });
              Navigator.pop(context);
            },
            child: const Text("Kaydet"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // Ayın kaç çektiğini ve ilk günün hangi güne denk geldiğini hesapla
    //bir sonraki ayın 0.gününü alarak mevcut ayın gün sayısını buluyoruz
    //burda şöyle bir hile var bir ayın 0.günü bir önceki ayın son günüdür
    int daysInMonth = DateTime(
      _currentDate.year,
      _currentDate.month + 1,
      0,
    ).day;

    //ayın ilk günü hangi güne denk geliyor
    //weekday ile ayın ilk gününü hesapladım ve boş hücreler ekledim.
    int firstWeekday = DateTime(
      _currentDate.year,
      _currentDate.month,
      1,
    ).weekday;

    // Ay isimleri
    List<String> months = [
      "",
      "Ocak",
      "Şubat",
      "Mart",
      "Nisan",
      "Mayıs",
      "Haziran",
      "Temmuz",
      "Ağustos",
      "Eylül",
      "Ekim",
      "Kasım",
      "Aralık",
    ];

    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        title: const Text(
          "Kişisel Ajandam",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Color.fromARGB(255, 233, 124, 235),
        foregroundColor: Colors.white,
        centerTitle: true,
        elevation: 0,
      ),
      body: Column(
        children: [
          // --- 1. Bölüm: Ay Değiştirme Çubuğu ---
          Container(
            padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 16),
            decoration: const BoxDecoration(
              color: Color.fromARGB(255, 233, 124, 235),
              borderRadius: BorderRadius.vertical(bottom: Radius.circular(30)),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                //geriye doğru ay değiştirme butonu
                IconButton(
                  icon: const Icon(Icons.arrow_back_ios, color: Colors.white),
                  onPressed: () => _changeMonth(-1),
                ),

                Text(
                  "${months[_currentDate.month]} ${_currentDate.year}",
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                IconButton(
                  icon: const Icon(
                    Icons.arrow_forward_ios,
                    color: Colors.white,
                  ),
                  onPressed: () => _changeMonth(1),
                ),
              ],
            ),
          ),

          const SizedBox(height: 10),

          // --- 2. Bölüm: Haftanın Gün İsimleri ---
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: ["Pt", "Sa", "Ça", "Pe", "Cu", "Ct", "Pa"]
                  .map(
                    (e) => Expanded(
                      child: Center(
                        child: Text(
                          e,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Colors.grey,
                          ),
                        ),
                      ),
                    ),
                  )
                  .toList(),
            ),
          ),

          const Divider(),

          // --- 3. Bölüm: Takvim Izgarası (Günler) ---
          Expanded(
            child: GridView.builder(
              //kare kare yapı burdan geliyor
              padding: const EdgeInsets.all(10),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 7, //haftanın 7 günü
                childAspectRatio: 0.8,
              ),

              itemCount: daysInMonth + (firstWeekday - 1), //kutu sayısı
              //ayın ilk gününr kadar boş kutucuk eklemek için firstweekday-1 ekledik
              itemBuilder: (context, index) {
                // Ay başlamadan önceki boş kutucuklar
                if (index < firstWeekday - 1) {
                  return Container();
                }

                // O anki günün tarihini hesapla
                int currentDay = index - (firstWeekday - 1) + 1;
                DateTime dateObj = DateTime(
                  _currentDate.year,
                  _currentDate.month,
                  currentDay,
                );
                String dateKey = _formatDateKey(dateObj);

                // Bugün mü ve Seçili mi kontrolleri
                bool isToday =
                    dateObj.year == DateTime.now().year &&
                    dateObj.month == DateTime.now().month &&
                    dateObj.day == DateTime.now().day;

                bool isSelected =
                    _selectedDate != null &&
                    dateObj.year == _selectedDate!.year &&
                    dateObj.month == _selectedDate!.month &&
                    dateObj.day == _selectedDate!.day;

                // Gün kutucuğunu oluştur (DayCell widget'ı)
                return DayCell(
                  day: currentDay,
                  isToday: isToday,
                  isSelected: isSelected,
                  hasNote: _notes.containsKey(
                    dateKey,
                  ), //not varsa nokta gösterilir
                  //günü güncelleme bloğu
                  onTap: () {
                    setState(() {
                      _selectedDate = dateObj;
                    });
                    _showNoteDialog(dateObj);
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
