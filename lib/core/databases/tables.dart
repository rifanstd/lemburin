import 'package:drift/drift.dart';

class ShiftTypes extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text().withLength(min: 1, max: 20)();
  TextColumn get startTime => text()();
  TextColumn get endTime => text()();
  IntColumn get color => integer()();
}

class WorkLogs extends Table {
  IntColumn get id => integer().autoIncrement()();
  DateTimeColumn get date => dateTime().unique()();

  // Foreign key
  IntColumn get shiftTypeId => integer().references(ShiftTypes, #id)();

  RealColumn get overtimeDuration => real().withDefault(const Constant(0.0))();
  TextColumn get notes => text().nullable()();
}

class UserSettings extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get hourlyRate => integer().withDefault(const Constant(0))();
}
