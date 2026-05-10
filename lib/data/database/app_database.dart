import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;

import 'tables/subjects_table.dart';
import 'tables/sessions_table.dart';
import 'tables/concepts_table.dart';
import 'daos/subjects_dao.dart';
import 'daos/sessions_dao.dart';
import 'daos/concepts_dao.dart';

part 'app_database.g.dart';

@DriftDatabase(
  tables: [Subjects, Sessions, Concepts],
  daos: [SubjectsDao, SessionsDao, ConceptsDao],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

  @override
  int get schemaVersion => 1;

  @override
  MigrationStrategy get migration => MigrationStrategy(
        onCreate: (Migrator m) async {
          await m.createAll();
        },
        onUpgrade: (Migrator m, int from, int to) async {},
      );
}

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final dbFolder = await getApplicationDocumentsDirectory();
    final file = File(p.join(dbFolder.path, 'flux.db'));
    return NativeDatabase.createInBackground(file);
  });
}