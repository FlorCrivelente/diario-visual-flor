class Memory {
  final String id;
  final String title;
  final String description;
  final DateTime date;
  final String imageBase64;

  Memory({
    required this.id,
    required this.title,
    required this.description,
    required this.date,
    required this.imageBase64,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'date': date.toIso8601String(),
      'imageBase64': imageBase64,
    };
  }

  factory Memory.fromMap(Map<String, dynamic> map) {
    return Memory(
      id: map['id'],
      title: map['title'],
      description: map['description'],
      date: DateTime.parse(map['date']),
      imageBase64: map['imageBase64'],
    );
  }
}