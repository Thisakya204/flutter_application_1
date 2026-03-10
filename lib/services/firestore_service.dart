import 'package:cloud_firestore/cloud_firestore.dart';

import '../models/student.dart';

class FirestoreService {
  final CollectionReference<Map<String, dynamic>> _students = FirebaseFirestore
      .instance
      .collection('students');

  Stream<List<Student>> studentsStream() {
    return _students.orderBy('name').snapshots().map((snapshot) {
      return snapshot.docs.map((doc) => Student.fromSnapshot(doc)).toList();
    });
  }

  Future<void> addStudent(Student student) {
    return _students.add(student.toMap());
  }

  Future<void> updateStudent(Student student) {
    return _students.doc(student.id).update(student.toMap());
  }

  Future<void> deleteStudent(String id) {
    return _students.doc(id).delete();
  }
}
