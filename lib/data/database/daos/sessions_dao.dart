import 'package:drift/drift.dart';

import '../app_database.dart';
import '../tables/sessions_table.dart';
import '../tables/subjects_table.dart';

part 'sessions_dao.g.dart';

@DriftAccessor(tables: [Sessions, Subjects])
class SessionsDao extends DatabaseAccessor<AppDatabase>
    with _$SessionsDaoMixin {
  SessionsDao(super.db);

  Future<List<Session>> getAllSessions() => select(sessions).get();

  Stream<List<Session>> watchAllSessions() => select(sessions).watch();

  Future<List<Session>> getSessionsForSubject(int subjectId) =>
      (select(sessions)..where((s) => s.subjectId.equals(subjectId))).get();

  Stream<List<Session>> watchSessionsForSubject(int subjectId) =>
      (select(sessions)..where((s) => s.subjectId.equals(subjectId))).watch();

  Future<List<Session>> getLastSessionsForSubject(int subjectId, {int limit = 5}) =>
      (select(sessions)
            ..where((s) => s.subjectId.equals(subjectId))
            ..orderBy([(s) => OrderingTerm.desc(s.startedAt)])
            ..limit(limit))
          .get();

  Future<Session?> getSessionById(int id) =>
      (select(sessions)..where((s) => s.id.equals(id))).getSingleOrNull();

  Future<int> insertSession(SessionsCompanion session) =>
      into(sessions).insert(session);

  Future<bool> updateSession(Session session) => update(sessions).replace(session);

  Future<int> deleteSession(int id) =>
      (delete(sessions)..where((s) => s.id.equals(id))).go();

  Future<int> deleteSessionsForSubject(int subjectId) =>
      (delete(sessions)..where((s) => s.subjectId.equals(subjectId))).go();

  Future<void> updateQuizScore(int sessionId, int score) async {
    final session = await getSessionById(sessionId);
    if (session != null) {
      await update(sessions).replace(session.copyWith(
        quizScore: Value(score),
      ));
    }
  }
}