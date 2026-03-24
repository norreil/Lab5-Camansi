import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/student.dart';

class WebStorage {
  static const String _studentsKey = 'students';

  Future<int> insertStudent(Student student) async {
    List<Student> students = await getStudents();
    int newId = students.isNotEmpty ? students.map((s) => s.id!).reduce((a, b) => a > b ? a : b) + 1 : 1;
    student = Student(id: newId, name: student.name, age: student.age);
    students.add(student);
    await _saveStudents(students);
    return newId;
  }

  Future<List<Student>> getStudents() async {
    final prefs = await SharedPreferences.getInstance();
    String? studentsJson = prefs.getString(_studentsKey);
    if (studentsJson == null) return [];
    List<dynamic> studentsList = json.decode(studentsJson);
    return studentsList.map((json) => Student.fromMap(json)).toList();
  }

  Future<int> updateStudent(Student student) async {
    List<Student> students = await getStudents();
    int index = students.indexWhere((s) => s.id == student.id);
    if (index != -1) {
      students[index] = student;
      await _saveStudents(students);
      return 1;
    }
    return 0;
  }

  Future<int> deleteStudent(int id) async {
    List<Student> students = await getStudents();
    students.removeWhere((s) => s.id == id);
    await _saveStudents(students);
    return 1;
  }

  Future<void> _saveStudents(List<Student> students) async {
    final prefs = await SharedPreferences.getInstance();
    String studentsJson = json.encode(students.map((s) => s.toMap()).toList());
    await prefs.setString(_studentsKey, studentsJson);
  }
}