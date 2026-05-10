import 'package:drift/drift.dart';

import '../database/app_database.dart';

class MemoryRepository {
  final AppDatabase _db;

  MemoryRepository(this._db);

  Future<List<Concept>> getConceptsForSubject(int subjectId) =>
      _db.conceptsDao.getConceptsForSubject(subjectId);

  Stream<List<Concept>> watchConceptsForSubject(int subjectId) =>
      _db.conceptsDao.watchConceptsForSubject(subjectId);

  Future<List<Concept>> getMasteredConcepts(int subjectId, {int level = 3}) =>
      _db.conceptsDao.getMasteredConcepts(subjectId, level: level);

  Future<List<Concept>> getWeakConcepts(int subjectId, {int level = 3}) =>
      _db.conceptsDao.getWeakConcepts(subjectId, level: level);

  Future<int> addConcept({
    required int subjectId,
    required String term,
    required String explanation,
    int masteryLevel = 0,
  }) {
    return _db.conceptsDao.insertConcept(
      ConceptsCompanion.insert(
        subjectId: subjectId,
        term: term,
        explanation: explanation,
        masteryLevel: Value(masteryLevel),
      ),
    );
  }

  Future<void> updateMastery(int conceptId, int masteryLevel) =>
      _db.conceptsDao.updateMastery(conceptId, masteryLevel);

  Future<int> deleteConcept(int id) => _db.conceptsDao.deleteConcept(id);

  Future<void> deleteConceptsForSubject(int subjectId) =>
      _db.conceptsDao.deleteConceptsForSubject(subjectId);
}