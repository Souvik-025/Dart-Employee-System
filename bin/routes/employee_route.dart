import 'dart:convert';
import 'package:shelf/shelf.dart';
import 'package:shelf_router/shelf_router.dart';
import '../services/employee_service.dart';
import '../models/employee.dart';

Router getRouter() {
  final router = Router();
  final employeeService = EmployeeService();

  router.post('/employee', (Request req) async {
    final payload = await req.readAsString();
    final data = jsonDecode(payload);
    final emp = Employee.toEntity(data);
    final empsave = await employeeService.saveEmployee(emp);

    return Response.ok(
      jsonEncode(empsave),
      headers: {'Content-Type': 'application/json'},
    );
  });

  router.get('/employee/<id>', (Request req, String id) async {
    try {
      final emp = await employeeService.findEmployeeById(id);
      return Response.ok(
        jsonEncode(emp),
        headers: {'Content-Type': 'application/json'},
      );
    } catch (e) {
      return Response.notFound(
        jsonEncode({'error': e.toString()}),
        headers: {'Content-Type': 'application/json'},
      );
    }
  });

  return router;
}
