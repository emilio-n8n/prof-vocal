import 'package:drift/drift.dart';

import 'subjects_table.dart';

class Sessions extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get subjectId => integer().references(Subjects, #id)();
  DateTimeColumn get startedAt => dateTime()();
  IntColumn get durationSeconds => integer().withDefault(const Constant(0))();
  TextColumn get summary => text().nullable()();
  TextColumn get transcript => text().nullable()();
  IntColumn get quizScore => integer().nullable()();
}