import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/student_provider.dart';
import '../models/student.dart';

class AddStudentScreen extends StatefulWidget {
  const AddStudentScreen({super.key});

  @override
  State<AddStudentScreen> createState() => _AddStudentScreenState();
}

class _AddStudentScreenState extends State<AddStudentScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _rollController = TextEditingController();
  final _classController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Add Student")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: _nameController,
                decoration: const InputDecoration(
                    labelText: "Name", border: OutlineInputBorder()),
                validator: (value) =>
                    value!.isEmpty ? "Enter student name" : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _rollController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                    labelText: "Roll Number", border: OutlineInputBorder()),
                validator: (value) =>
                    value!.isEmpty ? "Enter roll number" : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _classController,
                decoration: const InputDecoration(
                    labelText: "Class", border: OutlineInputBorder()),
                validator: (value) =>
                    value!.isEmpty ? "Enter class" : null,
              ),
              const SizedBox(height: 20),
             SizedBox(
  width: double.infinity,
  child: ElevatedButton(
    onPressed: () {
      if (_formKey.currentState!.validate()) {
        final student = Student(
          name: _nameController.text,
          rollNumber: _rollController.text,
          studentClass: _classController.text,
        );
        Provider.of<StudentProvider>(context, listen: false)
            .addStudent(student);

        // ✅ Show success message
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("Student added successfully!"),
            duration: Duration(seconds: 2),
            backgroundColor: Colors.green,
          ),
        );

        Navigator.pop(context);
      }
    },
    style: ElevatedButton.styleFrom(
      padding: const EdgeInsets.symmetric(vertical: 14),
    ),
    child: const Text("SAVE"),
  ),
)

            ],
          ),
        ),
      ),
    );
  }
}
