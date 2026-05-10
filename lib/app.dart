import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'core/theme.dart';
import 'features/home/home_screen.dart';
import 'features/subjects/subjects_screen.dart';
import 'features/subjects/subject_detail_screen.dart';
import 'features/subjects/add_subject_screen.dart';
import 'features/session/session_screen.dart';
import 'features/quiz/quiz_screen.dart';
import 'features/quiz/quiz_result_screen.dart';
import 'features/history/history_screen.dart';

final _router = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(
      path: '/',
      builder: (context, state) => const HomeScreen(),
    ),
    GoRoute(
      path: '/subjects',
      builder: (context, state) => const SubjectsScreen(),
    ),
    GoRoute(
      path: '/subjects/add',
      builder: (context, state) => const AddSubjectScreen(),
    ),
    GoRoute(
      path: '/subjects/:id',
      builder: (context, state) {
        final id = int.parse(state.pathParameters['id']!);
        return SubjectDetailScreen(subjectId: id);
      },
    ),
    GoRoute(
      path: '/session/:subjectId',
      builder: (context, state) {
        final subjectId = int.parse(state.pathParameters['subjectId']!);
        return SessionScreen(subjectId: subjectId);
      },
    ),
    GoRoute(
      path: '/quiz',
      builder: (context, state) {
        final extra = state.extra as Map<String, dynamic>?;
        return QuizScreen(
          questions: extra?['questions'] ?? [],
          subjectTitle: extra?['subjectTitle'] ?? '',
        );
      },
    ),
    GoRoute(
      path: '/quiz-result',
      builder: (context, state) {
        final extra = state.extra as Map<String, dynamic>?;
        return QuizResultScreen(
          score: extra?['score'] ?? 0,
          total: extra?['total'] ?? 0,
          subjectId: extra?['subjectId'] ?? 0,
        );
      },
    ),
    GoRoute(
      path: '/history',
      builder: (context, state) => const HistoryScreen(),
    ),
  ],
);

class FluxApp extends StatelessWidget {
  const FluxApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Flux',
      theme: FluxTheme.dark,
      routerConfig: _router,
      debugShowCheckedModeBanner: false,
    );
  }
}