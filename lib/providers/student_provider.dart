import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import '../models/student.dart';

class StudentProvider extends ChangeNotifier {
  final _studentBox = Hive.box<Student>('students');
  final _attendanceBox = Hive.box('attendance');

  List<Student> get students => _studentBox.values.toList();

  void addStudent(Student student) {
    _studentBox.add(student);
    notifyListeners();
  }

  void markAttendance(String date, String studentKey, bool isPresent) {
    final key = '$date-$studentKey';
    _attendanceBox.put(key, isPresent);
    notifyListeners();
  }

  bool getAttendance(String date, String studentKey) {
    final key = '$date-$studentKey';
    return _attendanceBox.get(key, defaultValue: false);
  }

  Map<String, int> getReport(String date) {
    int present = 0;
    int absent = 0;
    for (var student in students) {
      bool status = getAttendance(date, student.key.toString());
      if (status) {
        present++;
      } else {
        absent++;
      }
    }
    return {"present": present, "absent": absent};
  }

  /// 🔹 NEW: Weekly Report (last 7 days)
  Map<String, int> getWeeklyReport() {
    final now = DateTime.now();
    Map<String, int> weekly = {};

    for (int i = 6; i >= 0; i--) {
      final date = now.subtract(Duration(days: i));
      final dateKey = date.toIso8601String().split("T").first;

      int present = 0;
      for (var student in students) {
        bool status = getAttendance(dateKey, student.key.toString());
        if (status) present++;
      }

      weekly[dateKey] = present;
    }
    return weekly; // { "2025-08-21": 2, "2025-08-22": 5, ... }
  }


  
}
