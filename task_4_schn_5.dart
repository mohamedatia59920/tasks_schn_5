class Student {
  String _name;
  final String _studentId;
  double _grade;

  Student({
    required String name,
    required String studentId,
    required double grade,
  })  : _name = name,
        _studentId = studentId,
        _grade = (grade >= 0 && grade <= 100) ? grade : 0 {
    if (grade < 0 || grade > 100) {
      print('Invalid initial grade ($grade). Grade must be between 0 and 100. Defaulted to 0.');
    }
  }

  String get name => _name;
  String get studentId => _studentId;
  double get grade => _grade;

  set name(String value) {
    _name = value;
  }

  set grade(double value) {
    if (value < 0 || value > 100) {
      print('Error: Grade must be between 0 and 100. Keeping $_grade.');
      return;
    }
    _grade = value;
  }

  void displayDetails() {
    print('Student ID: $_studentId | Name: $_name | Grade: $_grade');
  }
}

void main() {
  final student = Student(
    name: 'Omar',
    studentId: 'STU-101',
    grade: 85,
  );

  print('--- Initial ---');
  student.displayDetails();

  print('\n--- Update name & valid grade ---');
  student.name = 'Omar Ali';
  student.grade = 92.5;
  student.displayDetails();

  print('\n--- Try invalid grades ---');
  student.grade = 150;
  student.grade = -5;
  student.displayDetails();
}