// Base class
abstract class Employee {
  String name;
  double baseSalary;

  Employee(this.name, this.baseSalary);

  // Abstract method - each employee type calculates differently
  double calculateSalary();

  // Concrete method - shared behavior
  void displayInfo() {
    print('Employee: $name');
    print('Salary: \$${calculateSalary()}');
  }
}

// Different employee types
class FullTimeEmployee extends Employee {
  double benefits;

  FullTimeEmployee(super.name, super.baseSalary, this.benefits);

  @override
  double calculateSalary() {
    return baseSalary + benefits;
  }
}

class PartTimeEmployee extends Employee {
  int hoursWorked;
  double hourlyRate;

  PartTimeEmployee(String name, this.hoursWorked, this.hourlyRate)
    : super(name, 0);

  @override
  double calculateSalary() {
    return hoursWorked * hourlyRate;
  }
}
