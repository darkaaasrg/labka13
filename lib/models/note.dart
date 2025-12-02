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

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'text': text,
      'creationDate': creationDate.millisecondsSinceEpoch,
    };
  }

  factory Note.fromMap(Map<String, dynamic> map) {
    return Note(
      id: map['id'],
      text: map['text'],
      creationDate: DateTime.fromMillisecondsSinceEpoch(map['creationDate'], isUtc: true),
    );
  }
}