import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'data/database/app_database.dart';
import 'data/repositories/subject_repository.dart';
import 'data/repositories/session_repository.dart';
import 'data/repositories/memory_repository.dart';
import 'services/audio_service.dart';
import 'services/gemini_live_service.dart';
import 'services/memory_service.dart';
import 'services/quiz_service.dart';

// Database provider
final databaseProvider = Provider<AppDatabase>((ref) {
  final db = AppDatabase();
  ref.onDispose(() => db.close());
  return db;
});

// Repository providers
final subjectRepositoryProvider = Provider<SubjectRepository>((ref) {
  return SubjectRepository(ref.watch(databaseProvider));
});

final sessionRepositoryProvider = Provider<SessionRepository>((ref) {
  return SessionRepository(ref.watch(databaseProvider));
});

final memoryRepositoryProvider = Provider<MemoryRepository>((ref) {
  return MemoryRepository(ref.watch(databaseProvider));
});

// Service providers
final quizServiceProvider = Provider<QuizService>((ref) {
  return QuizService();
});

final memoryServiceProvider = Provider<MemoryService>((ref) {
  return MemoryService(
    ref.watch(sessionRepositoryProvider),
    ref.watch(memoryRepositoryProvider),
  );
});

// Audio service - managed per session
final audioServiceProvider = Provider<AudioService>((ref) {
  final service = AudioService();
  ref.onDispose(() => service.dispose());
  return service;
});

// Centralized reactive providers
final recentSubjectsProvider = StreamProvider((ref) {
  final repo = ref.watch(subjectRepositoryProvider);
  return repo.watchRecent(limit: 5);
});

final allSubjectsProvider = StreamProvider((ref) {
  final repo = ref.watch(subjectRepositoryProvider);
  return repo.watchAll();
});

final subjectProvider = StreamProvider.family((ref, int id) {
  final repo = ref.watch(subjectRepositoryProvider);
  return repo.watchById(id);
});

final subjectSessionsProvider = StreamProvider.family((ref, int subjectId) {
  final repo = ref.watch(sessionRepositoryProvider);
  return repo.watchForSubject(subjectId);
});

final allSessionsProvider = StreamProvider((ref) {
  final repo = ref.watch(sessionRepositoryProvider);
  return repo.watchAll();
});

// Gemini Live service - managed per session
final geminiLiveServiceProvider = Provider<GeminiLiveService>((ref) {
  final service = GeminiLiveService();
  ref.onDispose(() => service.dispose());
  return service;
});