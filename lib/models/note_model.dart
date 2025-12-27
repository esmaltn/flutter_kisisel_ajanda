/// Uygulamadaki her bir notun verisini (içerik ve tarih) tutan iskelet yapı.
class NoteModel {
  final String content; //notun yazısı
  final DateTime date; //notun ait olduğu tarih

  NoteModel({required this.content, required this.date});
}
