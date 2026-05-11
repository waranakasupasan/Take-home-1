import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import '../models/student.dart';
import 'firebase_options.dart';

class FirebaseService {
  static Future<void> initializeFirebase() async {
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
  }

  static final FirebaseFirestore _db = FirebaseFirestore.instance;
  static const String _collectionName = 'students';

  // CREATE: Add a new student
  Future<void> addStudent(Student student) async {
    try {
      await _db.collection(_collectionName).add(student.toJson());
    } catch (e) {
      throw Exception('Failed to add student: $e');
    }
  }

  // READ: Get all students
  Future<List<Student>> getAllStudents() async {
    try {
      final snapshot = await _db.collection(_collectionName).get();
      return snapshot.docs
          .map((doc) => Student.fromJson(doc.data(), doc.id))
          .toList();
    } catch (e) {
      throw Exception('Failed to fetch students: $e');
    }
  }

  // READ: Get single student by ID
  Future<Student?> getStudentById(String id) async {
    try {
      final doc = await _db.collection(_collectionName).doc(id).get();
      if (doc.exists) {
        return Student.fromJson(doc.data() as Map<String, dynamic>, doc.id);
      }
      return null;
    } catch (e) {
      throw Exception('Failed to fetch student: $e');
    }
  }

  // UPDATE: Update an existing student
  Future<void> updateStudent(Student student) async {
    try {
      if (student.id == null) {
        throw Exception('Student ID is required for update');
      }
      await _db.collection(_collectionName).doc(student.id).update(student.toJson());
    } catch (e) {
      throw Exception('Failed to update student: $e');
    }
  }

  // DELETE: Remove a student
  Future<void> deleteStudent(String id) async {
    try {
      await _db.collection(_collectionName).doc(id).delete();
    } catch (e) {
      throw Exception('Failed to delete student: $e');
    }
  }

  // Stream of all students (for real-time updates)
  Stream<List<Student>> getStudentsStream() {
    return _db.collection(_collectionName).snapshots().map((snapshot) {
      return snapshot.docs
          .map((doc) => Student.fromJson(doc.data(), doc.id))
          .toList();
    });
  }
}
