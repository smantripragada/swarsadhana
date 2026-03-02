class Student {
  final String id;
  final String name;
  final String level;
  final String phone;
  final int totalPracticeMins;

  Student({
    required this.id,
    required this.name,
    required this.level,
    required this.phone,
    required this.totalPracticeMins,
  });

  factory Student.fromMap(Map<String, dynamic> data, String documentId) {
    return Student(
      id: documentId,
      name: data['name'] ?? '',
      level: data['level'] ?? 'Beginner',
      phone: data['phone'] ?? '',
      totalPracticeMins: data['total_practice_mins']?.toInt() ?? 0,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'level': level,
      'phone': phone,
      'total_practice_mins': totalPracticeMins,
    };
  }
}
