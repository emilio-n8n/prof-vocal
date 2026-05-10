import 'package:drift/drift.dart';

import 'subjects_table.dart';

class Concepts extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get subjectId => integer().references(Subjects, #id)();
  TextColumn get term => text()();
  TextColumn get explanation => text()();
  IntColumn get masteryLevel => integer().withDefault(const Constant(0))();
  DateTimeColumn get lastSeen => dateTime().withDefault(currentDateAndTime)();
}