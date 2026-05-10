import 'package:drift/drift.dart';

import '../database/app_database.dart';
import '../database/tables/sessions_table.dart';

class SessionRepository {
  final AppDatabase _db;

  SessionRepository(this._db);

  Future<List<Session>> getAll() => _db.sessionsDao.getAllSessions();

  Stream<List<Session>> watchAll() => _db.sessionsDao.watchAllSessions();

  Future<List<Session>> getForSubject(int subjectId) =>
      _db.sessionsDao.getSessionsForSubject(subjectId);

  Stream<List<Session>> watchForSubject(int subjectId) =>
      _db.sessionsDao.watchSessionsForSubject(subjectId);

  Future<List<Session>> getLastForSubject(int subjectId, {int limit = 5}) =>
      _db.sessionsDao.getLastSessionsForSubject(subjectId, limit: limit);

  Future<Session?> getById(int id) => _db.sessionsDao.getSessionById(id);

  Future<int> saveSession({
    required int subjectId,
    required DateTime startedAt,
    required int durationSeconds,
    String? summary,
    String? transcript,
    int? quizScore,
  }) {
    return _db.sessionsDao.insertSession(
      SessionsCompanion(
        subjectId: Value(subjectId),
        startedAt: Value(startedAt),
        durationSeconds: Value(durationSeconds),
        summary: Value(summary),
        transcript: Value(transcript),
        quizScore: Value(quizScore),
      ),
    );
  }

  Future<bool> update(Session session) => _db.sessionsDao.updateSession(session);

  Future<int> delete(int id) => _db.sessionsDao.deleteSession(id);

  Future<void> deleteForSubject(int subjectId) =>
      _db.sessionsDao.deleteSessionsForSubject(subjectId);

  Future<void> updateQuizScore(int sessionId, int score) =>
      _db.sessionsDao.updateQuizScore(sessionId, score);
}