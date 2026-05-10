import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../core/theme.dart';
import '../../services/quiz_service.dart';

class QuizScreen extends StatefulWidget {
  final List<dynamic> questions;
  final String subjectTitle;

  const QuizScreen({
    super.key,
    required this.questions,
    required this.subjectTitle,
  });

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  int _currentQuestion = 0;
  int _score = 0;
  int? _selectedAnswer;
  bool _answered = false;

  @override
  Widget build(BuildContext context) {
    if (widget.questions.isEmpty) {
      return Scaffold(
        appBar: AppBar(title: const Text('Quiz')),
        body: const Center(child: Text('Aucune question disponible')),
      );
    }

    final question = widget.questions[_currentQuestion] as QuizQuestion;

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.subjectTitle),
        leading: IconButton(
          icon: const Icon(Icons.close),
          onPressed: () => context.go('/'),
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Progress
              Row(
                children: [
                  Text(
                    'Question ${_currentQuestion + 1}/${widget.questions.length}',
                    style: Theme.of(context).textTheme.titleSmall,
                  ),
                  const Spacer(),
                  Text(
                    'Score: $_score/${_currentQuestion + (_answered ? 1 : 0)}',
                    style: Theme.of(context).textTheme.titleSmall?.copyWith(
                          color: FluxTheme.accent,
                        ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              LinearProgressIndicator(
                value: (_currentQuestion + 1) / widget.questions.length,
                backgroundColor: FluxTheme.border,
                valueColor: const AlwaysStoppedAnimation(FluxTheme.accent),
              ),
              const SizedBox(height: 32),

              // Question
              Text(
                question.question,
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 24),

              // Options
              ...List.generate(question.options.length, (index) {
                final option = question.options[index];
                final optionLetter = String.fromCharCode(65 + index); // A, B, C, D

                Color? bgColor;
                Color? borderColor;
                Color? textColor;

                if (_answered) {
                  if (optionLetter == question.correct) {
                    bgColor = FluxTheme.accent.withValues(alpha: 0.2);
                    borderColor = FluxTheme.accent;
                    textColor = FluxTheme.accent;
                  } else if (index == _selectedAnswer && optionLetter != question.correct) {
                    bgColor = FluxTheme.error.withValues(alpha: 0.2);
                    borderColor = FluxTheme.error;
                    textColor = FluxTheme.error;
                  }
                } else if (_selectedAnswer == index) {
                  bgColor = FluxTheme.accent.withValues(alpha: 0.1);
                  borderColor = FluxTheme.accent;
                }

                return Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: GestureDetector(
                    onTap: _answered
                        ? null
                        : () => setState(() => _selectedAnswer = index),
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: bgColor ?? FluxTheme.surface,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: borderColor ?? FluxTheme.border,
                          width: borderColor != null ? 2 : 1,
                        ),
                      ),
                      child: Row(
                        children: [
                          Container(
                            width: 32,
                            height: 32,
                            decoration: BoxDecoration(
                              color: _selectedAnswer == index && !_answered
                                  ? FluxTheme.accent
                                  : FluxTheme.surface,
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(color: FluxTheme.border),
                            ),
                            child: Center(
                              child: Text(
                                optionLetter,
                                style: Theme.of(context)
                                    .textTheme
                                    .bodyMedium
                                    ?.copyWith(
                                      fontWeight: FontWeight.bold,
                                      color: _selectedAnswer == index && !_answered
                                          ? FluxTheme.background
                                          : FluxTheme.textPrimary,
                                    ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              option.substring(3), // Remove "A. " prefix
                              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                    color: textColor,
                                  ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              }),

              const Spacer(),

              // Explanation (shown after answering)
              if (_answered) ...[
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: FluxTheme.surface,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: FluxTheme.border),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Explication',
                        style: Theme.of(context).textTheme.titleSmall,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        question.explanation,
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
              ],

              // Action button
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _selectedAnswer == null
                      ? null
                      : _answered
                          ? _nextQuestion
                          : _submitAnswer,
                  child: Text(
                    _answered
                        ? (_currentQuestion < widget.questions.length - 1
                            ? 'Question suivante'
                            : 'Voir les résultats')
                        : 'Valider',
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _submitAnswer() {
    final question = widget.questions[_currentQuestion] as QuizQuestion;
    final selectedLetter = String.fromCharCode(65 + _selectedAnswer!);

    setState(() {
      _answered = true;
      if (selectedLetter == question.correct) {
        _score++;
      }
    });
  }

  void _nextQuestion() {
    if (_currentQuestion < widget.questions.length - 1) {
      setState(() {
        _currentQuestion++;
        _selectedAnswer = null;
        _answered = false;
      });
    } else {
      // Show results
      final subjectId = 0; // TODO: Pass this properly
      context.go('/quiz-result', extra: {
        'score': _score,
        'total': widget.questions.length,
        'subjectId': subjectId,
      });
    }
  }
}