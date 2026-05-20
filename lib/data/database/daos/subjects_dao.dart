import 'package:drift/drift.dart';

import '../app_database.dart';
import '../tables/subjects_table.dart';

part 'subjects_dao.g.dart';

@DriftAccessor(tables: [Subjects])
class SubjectsDao extends DatabaseAccessor<AppDatabase>
    with _$SubjectsDaoMixin {
  SubjectsDao(super.db);

  Future<List<Subject>> getAllSubjects() => select(subjects).get();

  Stream<List<Subject>> watchAllSubjects() => select(subjects).watch();

  Future<Subject?> getSubjectById(int id) =>
      (select(subjects)..where((s) => s.id.equals(id))).getSingleOrNull();

  Stream<Subject?> watchSubjectById(int id) =>
      (select(subjects)..where((s) => s.id.equals(id))).watchSingleOrNull();

  Future<List<Subject>> getRecentSubjects({int limit = 5}) =>
      (select(subjects)
            ..orderBy([
              (s) => OrderingTerm.desc(s.lastSessionAt),
              (s) => OrderingTerm.desc(s.id),
            ])
            ..limit(limit))
          .get();

  Stream<List<Subject>> watchRecentSubjects({int limit = 5}) =>
      (select(subjects)
            ..orderBy([
              (s) => OrderingTerm.desc(s.lastSessionAt),
              (s) => OrderingTerm.desc(s.id),
            ])
            ..limit(limit))
          .watch();

  Future<int> insertSubject(SubjectsCompanion subject) =>
      into(subjects).insert(subject);

  Future<bool> updateSubject(Subject subject) => update(subjects).replace(subject);

  Future<int> deleteSubject(int id) =>
      (delete(subjects)..where((s) => s.id.equals(id))).go();

  Future<void> incrementSessionCount(int subjectId) async {
    final subject = await getSubjectById(subjectId);
    if (subject != null) {
      await update(subjects).replace(subject.copyWith(
        sessionCount: subject.sessionCount + 1,
        lastSessionAt: Value(DateTime.now()),
      ));
    }
  }

  Future<void> updateStreak(int subjectId, int streakDays) async {
    final subject = await getSubjectById(subjectId);
    if (subject != null) {
      await update(subjects).replace(subject.copyWith(
        streakDays: streakDays,
      ));
    }
  }
}