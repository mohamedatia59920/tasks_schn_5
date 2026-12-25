 class Employee {
  String _name;
  String _employeeId;
  double _salary;
  String _department;
  Employee(this._name,this._employeeId, double salary,this._department)
:_salary =salary >= 0 ? salary :0;
   String get name => _name;
   String get employeeId =>_employeeId;
   double get salary => _salary;
  String get department => _department;
set salary(double newSalary){
 if (newSalary >= 0){
   _salary =newSalary;
 }
}
void display_info(){
  print(_name);
  print(_employeeId);
  print(_salary);
  print(_department);
}
void increase_salary(double amount){
  if (amount > 0){
    _salary += amount;
  }
}
}
void main(){
 Employee employee =Employee('Ahmed','850',50000, 'software eng');
  print(employee.name);
  print(employee.employeeId);
 print(employee.salary);
 print(employee.department);
employee.increase_salary(18000);
employee.display_info();
employee.salary = -20000;
print(employee.salary);
employee.increase_salary(-8000);
print(employee.salary);
}
