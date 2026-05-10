import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/theme.dart';
import '../../providers.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final subjectsAsync = ref.watch(recentSubjectsProvider);

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 20),
              // Header
              Row(
                children: [
                  Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      color: FluxTheme.accent.withValues(alpha: 0.2),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Icon(
                      Icons.headphones,
                      color: FluxTheme.accent,
                      size: 28,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Flux',
                        style: Theme.of(context).textTheme.headlineMedium,
                      ),
                      Text(
                        'Apprends en mouvement',
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 32),

              // Quick start
              Text(
                'Commencer une session',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 12),
              subjectsAsync.when(
                data: (subjects) {
                  if (subjects.isEmpty) {
                    return _buildEmptyState(context);
                  }
                  return Column(
                    children: subjects.map((subject) {
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: _buildSubjectQuickStart(
                          context,
                          subject.title,
                          subject.emoji,
                          subject.sessionCount,
                          subject.lastSessionAt,
                          () => context.push('/session/${subject.id}'),
                        ),
                      );
                    }).toList(),
                  );
                },
                loading: () => const Center(child: CircularProgressIndicator()),
                error: (e, _) => Text('Erreur: $e'),
              ),

              const Spacer(),

              // Bottom actions
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () => context.push('/subjects'),
                      icon: const Icon(Icons.library_books),
                      label: const Text('Sujets'),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () => context.push('/history'),
                      icon: const Icon(Icons.history),
                      label: const Text('Historique'),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: () => context.push('/subjects/add'),
                  icon: const Icon(Icons.add),
                  label: const Text('Nouveau sujet'),
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildEmptyState(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: FluxTheme.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: FluxTheme.border),
      ),
      child: Column(
        children: [
          const Icon(
            Icons.school_outlined,
            size: 48,
            color: FluxTheme.textMuted,
          ),
          const SizedBox(height: 12),
          Text(
            'Aucun sujet pour le moment',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 8),
          Text(
            'Crée ton premier sujet pour commencer à apprendre',
            style: Theme.of(context).textTheme.bodySmall,
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildSubjectQuickStart(
    BuildContext context,
    String title,
    String emoji,
    int sessionCount,
    DateTime? lastSession,
    VoidCallback onTap,
  ) {
    return Material(
      color: FluxTheme.surface,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            border: Border.all(color: FluxTheme.border),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Row(
            children: [
              Text(
                emoji,
                style: const TextStyle(fontSize: 32),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      lastSession != null
                          ? '${sessionCount} session${sessionCount > 1 ? 's' : ''} •Dernière: ${_formatRelativeDate(lastSession)}'
                          : '$sessionCount session${sessionCount > 1 ? 's' : ''}',
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ],
                ),
              ),
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: FluxTheme.accent.withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(
                  Icons.play_arrow,
                  color: FluxTheme.accent,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  String _formatRelativeDate(DateTime date) {
    final now = DateTime.now();
    final diff = now.difference(date);
    if (diff.inDays == 0) return 'aujourd\'hui';
    if (diff.inDays == 1) return 'hier';
    if (diff.inDays < 7) return 'il y a ${diff.inDays}j';
    return 'il y a ${(diff.inDays / 7).floor()}sem';
  }
}

// Provider for recent subjects
final recentSubjectsProvider = FutureProvider((ref) async {
  final repo = ref.watch(subjectRepositoryProvider);
  return repo.getRecent(limit: 5);
});