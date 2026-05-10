import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../core/theme.dart';

class QuizResultScreen extends StatelessWidget {
  final int score;
  final int total;
  final int subjectId;

  const QuizResultScreen({
    super.key,
    required this.score,
    required this.total,
    required this.subjectId,
  });

  @override
  Widget build(BuildContext context) {
    final percentage = total > 0 ? (score / total * 100).round() : 0;

    String emoji;
    String message;
    Color accentColor;

    if (percentage >= 80) {
      emoji = '🎉';
      message = 'Excellent ! Tu as très bien compris.';
      accentColor = FluxTheme.success;
    } else if (percentage >= 60) {
      emoji = '👍';
      message = 'Bien joué ! Continue tes sessions.';
      accentColor = FluxTheme.accent;
    } else if (percentage >= 40) {
      emoji = '💪';
      message = 'Pas mal, mais reregarde les bases.';
      accentColor = FluxTheme.warning;
    } else {
      emoji = '📚';
      message = 'C\'est un début. Recommence la leçon.';
      accentColor = FluxTheme.error;
    }

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              const Spacer(),

              // Emoji
              Text(
                emoji,
                style: const TextStyle(fontSize: 80),
              ),
              const SizedBox(height: 24),

              // Title
              Text(
                'Résultats du quiz',
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              const SizedBox(height: 32),

              // Score circle
              Container(
                width: 160,
                height: 160,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: accentColor,
                    width: 6,
                  ),
                ),
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        '$percentage%',
                        style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                              color: accentColor,
                              fontWeight: FontWeight.bold,
                            ),
                      ),
                      Text(
                        '$score/$total',
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),

              // Message
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 32),
                child: Text(
                  message,
                  style: Theme.of(context).textTheme.bodyLarge,
                  textAlign: TextAlign.center,
                ),
              ),

              const Spacer(),

              // Actions
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () => context.go('/'),
                  child: const Text('Retour à l\'accueil'),
                ),
              ),
              const SizedBox(height: 12),
              if (subjectId > 0)
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton(
                    onPressed: () => context.push('/session/$subjectId'),
                    child: const Text('Refaire une session'),
                  ),
                ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}