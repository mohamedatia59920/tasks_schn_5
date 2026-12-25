class Employee {
  String name;
  String employeeId;
  double _salary;
  Employee({
    required this.name,
    required this.employeeId,
    required double salary,
  }) : _salary = salary < 0 ? 0 : salary {
    if (salary < 0) {
      print('Invalid initial salary ($salary) for $name. Defaulted to 0.');
    }
  }
  double get salary => _salary;
  set salary(double value) {
    if (value < 0) {
      print('Error: Salary cannot be negative for $name. Keeping $_salary.');
      return;
    }
    _salary = value;
  }
  void displayInfo() {
    print('Employee | ID: $employeeId | Name: $name | Salary: $_salary');
  }
}
class Manager {
  String name;
  String employeeId;
  double salary;
  int teamSize;
  Manager({
    required this.name,
    required this.employeeId,
    required this.salary,
    required this.teamSize,
  });
  void displayInfo() {
    print(
      'Manager | ID: $employeeId | Name: $name | Salary: $salary | Team Size: $teamSize',
    );
  }
  void displayRole() {
    print('I am a Manager');
  }
}
class Developer {
  String name;
  String employeeId;
  double salary;
  String programmingLanguage;
  Developer({
    required this.name,
    required this.employeeId,
    required this.salary,
    required this.programmingLanguage,
  });
  void displayInfo() {
    print(
      'Developer | ID: $employeeId | Name: $name | Salary: $salary | Language: $programmingLanguage',
    );
  }
  void displayRole() {
    print('I am a Developer');
  }
}
void main() {
  final emp = Employee(name: 'Sara', employeeId: 'EMP-1', salary: 15000);
  final mgr = Manager(
    name: 'Karim',
    employeeId: 'MGR-1',
    salary: 32000,
    teamSize: 6,
  );
  final dev1 = Developer(
    name: 'Youssef',
    employeeId: 'DEV-1',
    salary: 24000,
    programmingLanguage: 'Dart',
  );
  final dev2 = Developer(
    name: 'Mona',
    employeeId: 'DEV-2',
    salary: 26000,
    programmingLanguage: 'Kotlin',
  );
  emp.displayInfo();
  emp.salary = -500;
  emp.displayInfo();
  print('---');
  mgr.displayInfo();
  mgr.displayRole();
  print('---');
  dev1.displayInfo();
  dev1.displayRole();
  print('---');
  dev2.displayInfo();
  dev2.displayRole();
}