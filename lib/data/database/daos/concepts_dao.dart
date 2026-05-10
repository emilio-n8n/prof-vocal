import 'package:drift/drift.dart';

import '../app_database.dart';
import '../tables/concepts_table.dart';

part 'concepts_dao.g.dart';

@DriftAccessor(tables: [Concepts])
class ConceptsDao extends DatabaseAccessor<AppDatabase>
    with _$ConceptsDaoMixin {
  ConceptsDao(super.db);

  Future<List<Concept>> getAllConcepts() => select(concepts).get();

  Stream<List<Concept>> watchAllConcepts() => select(concepts).watch();

  Future<List<Concept>> getConceptsForSubject(int subjectId) =>
      (select(concepts)..where((c) => c.subjectId.equals(subjectId))).get();

  Stream<List<Concept>> watchConceptsForSubject(int subjectId) =>
      (select(concepts)..where((c) => c.subjectId.equals(subjectId))).watch();

  Future<List<Concept>> getMasteredConcepts(int subjectId, {int level = 3}) =>
      (select(concepts)
            ..where((c) => c.subjectId.equals(subjectId) & c.masteryLevel.isBiggerOrEqualValue(level)))
          .get();

  Future<List<Concept>> getWeakConcepts(int subjectId, {int level = 3}) =>
      (select(concepts)
            ..where((c) => c.subjectId.equals(subjectId) & c.masteryLevel.isSmallerThanValue(level)))
          .get();

  Future<Concept?> getConceptById(int id) =>
      (select(concepts)..where((c) => c.id.equals(id))).getSingleOrNull();

  Future<int> insertConcept(ConceptsCompanion concept) =>
      into(concepts).insert(concept);

  Future<bool> updateConcept(Concept concept) => update(concepts).replace(concept);

  Future<int> deleteConcept(int id) =>
      (delete(concepts)..where((c) => c.id.equals(id))).go();

  Future<int> deleteConceptsForSubject(int subjectId) =>
      (delete(concepts)..where((c) => c.subjectId.equals(subjectId))).go();

  Future<void> updateMastery(int conceptId, int masteryLevel) async {
    final concept = await getConceptById(conceptId);
    if (concept != null) {
      await update(concepts).replace(concept.copyWith(
        masteryLevel: masteryLevel,
        lastSeen: DateTime.now(),
      ));
    }
  }
}