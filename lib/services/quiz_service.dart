import 'dart:convert';
import 'package:http/http.dart' as http;

import '../core/constants.dart';

class QuizService {
  Future<List<QuizQuestion>> generateQuiz({
    required String transcript,
    required String subjectTitle,
    int count = AppConstants.quizQuestionCount,
  }) async {
    if (AppConstants.geminiApiKey.isEmpty ||
        AppConstants.geminiApiKey == 'TON_API_KEY_ICI') {
      throw Exception('API key not configured');
    }

    final truncatedTranscript = _truncateTranscript(transcript);

    final response = await http.post(
      Uri.parse(
          '${AppConstants.geminiFlashUrl}?key=${AppConstants.geminiApiKey}'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'contents': [
          {
            'parts': [
              {
                'text': '''
Sur la base de cette session d'apprentissage sur "$subjectTitle", génère $count questions QCM.
Réponds UNIQUEMENT en JSON valide, sans markdown, sans backticks.

Transcript de la session :
$truncatedTranscript

Format attendu :
{
  "quiz": [
    {
      "question": "...",
      "options": ["A. ...", "B. ...", "C. ...", "D. ..."],
      "correct": "A",
      "explanation": "..."
    }
  ]
}
'''
              }
            ]
          }
        ],
        'generation_config': {'response_mime_type': 'application/json'}
      }),
    );

    if (response.statusCode != 200) {
      throw Exception('Failed to generate quiz: ${response.body}');
    }

    final data = jsonDecode(response.body);
    final text =
        data['candidates'][0]['content']['parts'][0]['text'] as String;

    // Extract JSON from response (may contain markdown code blocks)
    final jsonMatch = RegExp(r'\{[\s\S]*\}').firstMatch(text);
    if (jsonMatch == null) {
      throw Exception('Invalid quiz response format');
    }

    final parsed = jsonDecode(jsonMatch.group(0)!);
    return (parsed['quiz'] as List)
        .map((q) => QuizQuestion.fromJson(q as Map<String, dynamic>))
        .toList();
  }

  Future<String> generateSummary({
    required String transcript,
    required String subjectTitle,
  }) async {
    if (AppConstants.geminiApiKey.isEmpty ||
        AppConstants.geminiApiKey == 'TON_API_KEY_ICI') {
      throw Exception('API key not configured');
    }

    final truncatedTranscript = _truncateTranscript(transcript);

    final response = await http.post(
      Uri.parse(
          '${AppConstants.geminiFlashUrl}?key=${AppConstants.geminiApiKey}'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'contents': [
          {
            'parts': [
              {
                'text':
                    'Résume en 3-4 phrases ce qui a été appris dans cette session sur "$subjectTitle". Transcript : $truncatedTranscript'
              }
            ]
          }
        ]
      }),
    );

    if (response.statusCode != 200) {
      throw Exception('Failed to generate summary: ${response.body}');
    }

    final data = jsonDecode(response.body);
    return data['candidates'][0]['content']['parts'][0]['text'] as String;
  }

  String _truncateTranscript(String transcript) {
    // Rough token estimation: ~4 chars per token
    final maxChars = AppConstants.maxTranscriptTokens * 4;
    if (transcript.length <= maxChars) {
      return transcript;
    }
    return '${transcript.substring(0, maxChars)}\n\n[transcript tronqué...]';
  }
}

class QuizQuestion {
  final String question;
  final List<String> options;
  final String correct;
  final String explanation;

  QuizQuestion({
    required this.question,
    required this.options,
    required this.correct,
    required this.explanation,
  });

  factory QuizQuestion.fromJson(Map<String, dynamic> json) => QuizQuestion(
        question: json['question'] as String,
        options: List<String>.from(json['options'] as List),
        correct: json['correct'] as String,
        explanation: json['explanation'] as String,
      );
}