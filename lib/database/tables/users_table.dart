import 'package:drift/drift.dart';

class Users extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text().withLength(min: 3, max: 100)();
  TextColumn get email => text().withLength(min: 5, max: 100)();
  TextColumn get phone => text().withLength(min: 10, max: 20)();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
}
