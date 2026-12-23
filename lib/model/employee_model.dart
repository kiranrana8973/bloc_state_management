class Employee {
  const Employee({
    required this.employeeId,
    required this.firstName,
    required this.lastName,
    required this.age,
    required this.department,
  });

  final String employeeId;
  final String firstName;
  final String lastName;
  final int age;
  final String department;

  String get fullName => '$firstName $lastName';
}
