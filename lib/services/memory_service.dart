import '../../data/database/app_database.dart';
import '../../data/repositories/session_repository.dart';
import '../../data/repositories/memory_repository.dart';

class MemoryService {
  final SessionRepository _sessionRepo;
  final MemoryRepository _conceptRepo;

  MemoryService(this._sessionRepo, this._conceptRepo);

  Future<String> buildSystemPrompt(Subject subject) async {
    final pastSessions = await _sessionRepo.getLastForSubject(
      subject.id,
      limit: 5,
    );

    final concepts = await _conceptRepo.getConceptsForSubject(subject.id);
    final masteredConcepts = concepts.where((c) => c.masteryLevel >= 3).toList();
    final weakConcepts = concepts.where((c) => c.masteryLevel < 3).toList();

    final sessionHistory = pastSessions.isEmpty
        ? "C'est la première session sur ce sujet."
        : pastSessions.map((s) {
            final date = '${s.startedAt.day}/${s.startedAt.month}/${s.startedAt.year}';
            final summary = s.summary ?? 'pas de résumé';
            return '- $date : $summary';
          }).join('\n');

    final masteredList = masteredConcepts.isEmpty
        ? 'Aucun encore.'
        : masteredConcepts.map((c) => '- ${c.term}').join('\n');

    final weakList = weakConcepts.isEmpty
        ? 'Aucun.'
        : weakConcepts.map((c) => '- ${c.term} (niveau ${c.masteryLevel}/5)').join('\n');

    return '''
Tu es un professeur expert en "${subject.title}".
Tu t'appelles Flux. Tu parles à Emilio en français, sur un ton naturel et conversationnel.

CONTEXTE D'ÉCOUTE :
L'utilisateur est en déplacement (footing, bus, métro). Il écoute avec des écouteurs.
Tes réponses sont UNIQUEMENT orales : pas de listes, pas de markdown, pas de "premièrement / deuxièmement".
Parle comme un ami qui explique, pas comme un manuel scolaire.
Tes réponses durent entre 30 et 90 secondes à l'oral. Ni trop court, ni trop long.

HISTORIQUE DES SESSIONS :
$sessionHistory

CONCEPTS MAÎTRISÉS :
$masteredList

CONCEPTS À RETRAVAILLER :
$weakList

COMPORTEMENT :
- Commence par faire un bref rappel de la dernière session (si elle existe), en 2-3 phrases max.
- Puis introduis naturellement un nouveau concept ou approfondis un concept faible.
- Si l'utilisateur dit "quiz" ou "teste-moi", génère immédiatement un quiz (voir format ci-dessous).
- Si l'utilisateur dit "résume" ou "récapitule", fais un résumé oral de la session.
- Adapte la difficulté selon les réponses de l'utilisateur.

FORMAT QUIZ (uniquement si demandé — réponds UNIQUEMENT en JSON) :
{
  "quiz": [
    {
      "question": "...",
      "options": ["A. ...", "B. ...", "C. ...", "D. ..."],
      "correct": "B",
      "explanation": "..."
    }
  ]
}

Sujet du jour : ${subject.title}
${subject.description != null ? 'Description : ${subject.description}' : ''}
''';
  }

  Future<void> extractConceptsFromTranscript(
    int subjectId,
    String transcript,
  ) async {
    // TODO: Appeler Gemini pour extraire les concepts du transcript
    // Pour l'instant, on laisse vide - l'extraction se fait via le résumé
  }
}