import 'package:myapp_backend/myapp_backend.dart' as myapp_backend;
import 'package:shelf/shelf_io.dart' as io;
import 'package:shelf/shelf.dart';
import './db/db_connection.dart';
import './routes/employee_route.dart';

void main() async {
  await connection.open();
  final handler = const Pipeline()
      .addMiddleware(logRequests())
      .addHandler(getRouter());
  final server = await io.serve(handler, 'localhost', 8080);
  print('Server listening on port ${server.port}');
}
