class Employee {
  int? _id;
  String? _name;
  double? _salary;
  String? _department;
  String? _email;

  Employee(this._id, this._name, this._salary, this._department, this._email);

  factory Employee.toEntity(Map<String, dynamic> map) {
    return Employee(
      map['id'],
      map['name'],
      double.tryParse(map['salary']),
      map['department'],
      map['email'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': _id,
      'name': _name,
      'salary': _salary,
      'department': _department,
      'email': _email,
    };
  }

  int? get id => _id;
  String? get name => _name;
  num? get salary => _salary;
  String? get department => _department;
  String? get email => _email;

  set id(int? id) => _id = id;
  set name(String? name) => _name = name;
  set salary(double? salary) => _salary = salary;
  set department(String? department) => _department = department;
  set email(String? email) => _email = email;

  @override
  String toString() {
    return 'Employee{id: $_id, name: $_name, salary: $_salary, department: $_department, email: $_email}';
  }
}
