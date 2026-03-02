class Lesson {
  final String id;
  final String studentId;
  final String raagName;
  final String notes;
  final DateTime date;
  final String audioUrl;

  Lesson({
    required this.id,
    required this.studentId,
    required this.raagName,
    required this.notes,
    required this.date,
    required this.audioUrl,
  });

  factory Lesson.fromMap(Map<String, dynamic> data, String documentId) {
    return Lesson(
      id: documentId,
      studentId: data['student_id'] ?? '',
      raagName: data['raag_name'] ?? '',
      notes: data['notes'] ?? '',
      date: data['date'] != null 
          ? DateTime.fromMillisecondsSinceEpoch(data['date'].millisecondsSinceEpoch) 
          : DateTime.now(),
      audioUrl: data['audio_url'] ?? '',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'student_id': studentId,
      'raag_name': raagName,
      'notes': notes,
      'date': date,
      'audio_url': audioUrl,
    };
  }
}
