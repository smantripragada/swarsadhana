import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/student.dart';
import '../models/lesson.dart';
import '../models/recording.dart';

class DatabaseService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  // Students
  Stream<List<Student>> get students {
    return _db.collection('students').snapshots().map((snapshot) {
      return snapshot.docs
          .map((doc) => Student.fromMap(doc.data() as Map<String, dynamic>, doc.id))
          .toList();
    });
  }

  Future<void> addStudent(Student student) {
    return _db.collection('students').add(student.toMap());
  }

  // Lessons
  Stream<List<Lesson>> getLessonsForStudent(String studentId) {
    return _db
        .collection('lessons')
        .where('student_id', isEqualTo: studentId)
        .orderBy('date', descending: true)
        .snapshots()
        .map((snapshot) {
      return snapshot.docs
          .map((doc) => Lesson.fromMap(doc.data() as Map<String, dynamic>, doc.id))
          .toList();
    });
  }

  Future<void> addLesson(Lesson lesson) {
    return _db.collection('lessons').add(lesson.toMap());
  }

  // Recordings
  Stream<List<Recording>> get recordings {
    return _db.collection('recordings').snapshots().map((snapshot) {
      return snapshot.docs
          .map((doc) => Recording.fromMap(doc.data() as Map<String, dynamic>, doc.id))
          .toList();
    });
  }

  Future<void> addRecording(Recording recording) {
    return _db.collection('recordings').add(recording.toMap());
  }
}
