import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;

import 'tables.dart';

part 'app_database.g.dart';

@DriftDatabase(tables: [ShiftTypes, WorkLogs, UserSettings])
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

  @override
  int get schemaVersion => 1;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (Migrator m) async {
      await m.createAll();

      await batch((batch) {
        batch.insertAll(shiftTypes, [
          ShiftTypesCompanion.insert(
            name: 'Pagi',
            startTime: '07:00',
            endTime: '15:00',
            color: 0xFFFFA726,
          ),
          ShiftTypesCompanion.insert(
            name: 'Malam',
            startTime: '19:00',
            endTime: '07:00',
            color: 0xFF3F51B5,
          ),
          ShiftTypesCompanion.insert(
            name: 'Libur',
            startTime: '-',
            endTime: '-',
            color: 0xFFE57373,
          ),
        ]);

        batch.insert(
          userSettings,
          const UserSettingsCompanion(hourlyRate: Value(0)),
        );
      });
    },
  );

  Future<List<ShiftType>> getAllShiftTypes() => select(shiftTypes).get();

  Future<List<WorkLogWithShift>> getLogsForMonth(DateTime month) async {
    final start = DateTime(month.year, month.month, 1);
    final end = DateTime(month.year, month.month + 1, 0);

    final query = select(workLogs).join([
      leftOuterJoin(shiftTypes, shiftTypes.id.equalsExp(workLogs.shiftTypeId)),
    ]);

    query.where(workLogs.date.isBetweenValues(start, end));

    final rows = await query.get();
    return rows.map((row) {
      return WorkLogWithShift(
        log: row.readTable(workLogs),
        shift: row.readTable(shiftTypes),
      );
    }).toList();
  }

  Future<void> saveWorkLog(WorkLogsCompanion log) async {
    await into(workLogs).insertOnConflictUpdate(log);
  }
}

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final dbFolder = await getApplicationDocumentsDirectory();
    final file = File(p.join(dbFolder.path, 'lemburin.sqlite'));
    return NativeDatabase.createInBackground(file);
  });
}

class WorkLogWithShift {
  final WorkLog log;
  final ShiftType shift;

  WorkLogWithShift({required this.log, required this.shift});
}
