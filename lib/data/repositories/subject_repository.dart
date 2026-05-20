import 'package:drift/drift.dart';

import '../database/app_database.dart';

class SubjectRepository {
  final AppDatabase _db;

  SubjectRepository(this._db);

  Future<List<Subject>> getAll() => _db.subjectsDao.getAllSubjects();

  Stream<List<Subject>> watchAll() => _db.subjectsDao.watchAllSubjects();

  Future<Subject?> getById(int id) => _db.subjectsDao.getSubjectById(id);

  Stream<Subject?> watchById(int id) => _db.subjectsDao.watchSubjectById(id);

  Future<List<Subject>> getRecent({int limit = 5}) =>
      _db.subjectsDao.getRecentSubjects(limit: limit);

  Stream<List<Subject>> watchRecent({int limit = 5}) =>
      _db.subjectsDao.watchRecentSubjects(limit: limit);

  Future<int> create({
    required String title,
    String? description,
    String emoji = '📚',
  }) {
    return _db.subjectsDao.insertSubject(
      SubjectsCompanion(
        title: Value(title),
        description: Value(description),
        emoji: Value(emoji),
      ),
    );
  }

  Future<bool> update(Subject subject) => _db.subjectsDao.updateSubject(subject);

  Future<int> delete(int id) => _db.subjectsDao.deleteSubject(id);

  Future<void> incrementSessionCount(int subjectId) =>
      _db.subjectsDao.incrementSessionCount(subjectId);

  Future<void> updateStreak(int subjectId, int streakDays) =>
      _db.subjectsDao.updateStreak(subjectId, streakDays);
}