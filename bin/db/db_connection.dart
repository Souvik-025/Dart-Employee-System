import 'package:postgres/postgres.dart';

final connection = PostgreSQLConnection(
  'localhost',
  5432,
  'employeedata',
  username: 'postgres',
  password: "root",
);
