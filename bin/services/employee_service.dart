import 'package:postgres/postgres.dart';

import '../models/employee.dart';
import '../db/db_connection.dart';

class EmployeeService {
  Future<Employee> saveEmployee(Employee emp) async {
    await connection.query(
      'INSERT INTO employee(name, salary, department, email) VALUES(@name, @salary, @department, @email)',
      substitutionValues: {
        'name': emp.name,
        'salary': emp.salary,
        'department': emp.department,
        'email': emp.email,
      },
    );

    PostgreSQLResult res = await connection.query(
      'SELECT * FROM employee WHERE email = @email',
      substitutionValues: {'email': emp.email},
    );

    if (res.isNotEmpty) {
      final row = res.first;
      emp.id = row[0] as int;
    }
    return emp;
  }

  Future<Employee> findEmployeeById(String? id) async {
    PostgreSQLResult res = await connection.query(
      'SELECT * FROM employee WHERE id = @id OR email = @id',
      substitutionValues: {'id': id.toString()},
    );

    if (res.isNotEmpty) {
      final row = res.first;
      return Employee(
        row[0] as int,
        row[1],
        double.tryParse(row[2]),
        row[3],
        row[4],
      );
    } else {
      throw Exception('Employee not found');
    }
  }
}
