import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/student_provider.dart';
import '../models/student.dart';

class StudentTile extends StatelessWidget {
  final Student student;
  final String date;

  const StudentTile({super.key, required this.student, required this.date});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<StudentProvider>(context);
    final isPresent = provider.getAttendance(date, student.key.toString());

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      child: ListTile(
        leading: const CircleAvatar(
          backgroundColor: Color.fromARGB(255, 9, 54, 91),
          child: Icon(Icons.person, color: Colors.white),
        ),
        title: Text(student.name,
            style: const TextStyle(fontWeight: FontWeight.w600)),
        subtitle: Text("Roll ${student.rollNumber}"),
        trailing: Checkbox(
          value: isPresent,
          onChanged: (value) {
            provider.markAttendance(date, student.key.toString(), value!);
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text("Attendance saved!")),
            );
          },
        ),
      ),
    );
  }
}
