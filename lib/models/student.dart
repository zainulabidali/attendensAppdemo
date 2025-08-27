import 'package:hive/hive.dart';

part 'student.g.dart';

@HiveType(typeId: 0)
class Student extends HiveObject {
  @HiveField(0)
  String name;

  @HiveField(1)
  String rollNumber;

  @HiveField(2)
  String studentClass;

  Student({
    required this.name,
    required this.rollNumber,
    required this.studentClass,
  });
}
