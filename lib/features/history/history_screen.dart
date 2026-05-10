import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/theme.dart';
import '../../providers.dart';

class HistoryScreen extends ConsumerWidget {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final sessionsAsync = ref.watch(allSessionsProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Historique'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.pop(),
        ),
      ),
      body: sessionsAsync.when(
        data: (sessions) {
          if (sessions.isEmpty) {
            return _buildEmptyState(context);
          }

          // Group sessions by date
          final grouped = <String, List>{};
          for (final session in sessions) {
            final dateKey = _formatDateKey(session.startedAt);
            grouped.putIfAbsent(dateKey, () => []).add(session);
          }

          final sortedKeys = grouped.keys.toList();

          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: sortedKeys.length,
            itemBuilder: (context, index) {
              final dateKey = sortedKeys[index];
              final dateSessions = grouped[dateKey]!;

              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    child: Text(
                      dateKey,
                      style: Theme.of(context).textTheme.titleSmall,
                    ),
                  ),
                  ...dateSessions.map((session) => Padding(
                        padding: const EdgeInsets.only(bottom: 8),
                        child: _buildSessionCard(context, ref, session),
                      )),
                ],
              );
            },
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('Erreur: $e')),
      ),
    );
  }

  Widget _buildEmptyState(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.history,
              size: 64,
              color: FluxTheme.textMuted,
            ),
            const SizedBox(height: 16),
            Text(
              'Aucune session',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 8),
            Text(
              'Ton historique sera affiché ici',
              style: Theme.of(context).textTheme.bodySmall,
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSessionCard(BuildContext context, WidgetRef ref, session) {
    final subjectAsync = ref.watch(subjectProvider(session.subjectId));

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                subjectAsync.when(
                  data: (subject) => subject != null
                      ? Row(
                          children: [
                            Text(
                              subject.emoji,
                              style: const TextStyle(fontSize: 20),
                            ),
                            const SizedBox(width: 8),
                            Text(
                              subject.title,
                              style: Theme.of(context).textTheme.titleMedium,
                            ),
                          ],
                        )
                      : Text(
                          'Sujet #${session.subjectId}',
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                  loading: () => const SizedBox(
                    width: 16,
                    height: 16,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  ),
                  error: (_, __) => Text(
                    'Sujet #${session.subjectId}',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                ),
                const Spacer(),
                if (session.quizScore != null)
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: FluxTheme.accent.withValues(alpha: 0.2),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      '${session.quizScore}%',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: FluxTheme.accent,
                            fontWeight: FontWeight.bold,
                          ),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                const Icon(
                  Icons.access_time,
                  size: 14,
                  color: FluxTheme.textMuted,
                ),
                const SizedBox(width: 4),
                Text(
                  _formatTime(session.startedAt),
                  style: Theme.of(context).textTheme.bodySmall,
                ),
                const SizedBox(width: 12),
                const Icon(
                  Icons.timer_outlined,
                  size: 14,
                  color: FluxTheme.textMuted,
                ),
                const SizedBox(width: 4),
                Text(
                  _formatDuration(session.durationSeconds),
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ],
            ),
            if (session.summary != null) ...[
              const SizedBox(height: 8),
              Text(
                session.summary!,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: FluxTheme.transcriptAi,
                    ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ],
        ),
      ),
    );
  }

  String _formatDateKey(DateTime date) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final yesterday = today.subtract(const Duration(days: 1));
    final sessionDate = DateTime(date.year, date.month, date.day);

    if (sessionDate == today) {
      return 'Aujourd\'hui';
    } else if (sessionDate == yesterday) {
      return 'Hier';
    } else {
      return '${date.day}/${date.month}/${date.year}';
    }
  }

  String _formatTime(DateTime date) {
    return '${date.hour.toString().padLeft(2, '0')}:${date.minute.toString().padLeft(2, '0')}';
  }

  String _formatDuration(int seconds) {
    final minutes = seconds ~/ 60;
    final remainingSeconds = seconds % 60;
    if (minutes > 0) {
      return '${minutes}min ${remainingSeconds}s';
    }
    return '${seconds}s';
  }
}

final allSessionsProvider = FutureProvider((ref) async {
  final repo = ref.watch(sessionRepositoryProvider);
  return repo.getAll();
});

final subjectProvider = FutureProvider.family((ref, int id) async {
  final repo = ref.watch(subjectRepositoryProvider);
  return repo.getById(id);
});