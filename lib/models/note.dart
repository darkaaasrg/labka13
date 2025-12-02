// lib/models/note.dart

class Note {
  final int? id;
  final String text;
  final DateTime creationDate;

  Note({
    this.id,
    required this.text,
    required this.creationDate,
  });

  // Метод для перетворення об'єкта Note в Map для збереження в БД
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'text': text,
      // Зберігаємо дату як ціле число (millisecondsSinceEpoch)
      'creationDate': creationDate.millisecondsSinceEpoch,
    };
  }

  // Метод для створення об'єкта Note з Map, отриманого з БД
  factory Note.fromMap(Map<String, dynamic> map) {
    return Note(
      id: map['id'],
      text: map['text'],
      // Перетворюємо назад в об'єкт DateTime
      creationDate: DateTime.fromMillisecondsSinceEpoch(map['creationDate']),
    );
  }
}