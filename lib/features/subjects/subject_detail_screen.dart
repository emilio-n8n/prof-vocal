import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/theme.dart';
import '../../providers.dart';

class SubjectDetailScreen extends ConsumerWidget {
  final int subjectId;

  const SubjectDetailScreen({super.key, required this.subjectId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final subjectAsync = ref.watch(subjectProvider(subjectId));
    final sessionsAsync = ref.watch(subjectSessionsProvider(subjectId));

    return Scaffold(
      appBar: AppBar(
        title: const Text('Sujet'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.pop(),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.delete_outline),
            onPressed: () => _showDeleteDialog(context, ref),
          ),
        ],
      ),
      body: subjectAsync.when(
        data: (subject) {
          if (subject == null) {
            return const Center(child: Text('Sujet non trouvé'));
          }
          return SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header
                Row(
                  children: [
                    Text(
                      subject.emoji,
                      style: const TextStyle(fontSize: 48),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            subject.title,
                            style: Theme.of(context).textTheme.headlineSmall,
                          ),
                          if (subject.description != null) ...[
                            const SizedBox(height: 4),
                            Text(
                              subject.description!,
                              style: Theme.of(context).textTheme.bodySmall,
                            ),
                          ],
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 24),

                // Stats
                Row(
                  children: [
                    _buildStatCard(
                      context,
                      'Sessions',
                      '${subject.sessionCount}',
                      Icons.play_circle,
                    ),
                    const SizedBox(width: 12),
                    _buildStatCard(
                      context,
                      'Série',
                      '${subject.streakDays}j',
                      Icons.local_fire_department,
                    ),
                  ],
                ),
                const SizedBox(height: 32),

                // Start session button
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: () => context.push('/session/${subject.id}'),
                    icon: const Icon(Icons.play_arrow),
                    label: const Text('Démarrer une session'),
                  ),
                ),
                const SizedBox(height: 32),

                // Recent sessions
                Text(
                  'Sessions récentes',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 12),
                sessionsAsync.when(
                  data: (sessions) {
                    if (sessions.isEmpty) {
                      return Container(
                        padding: const EdgeInsets.all(24),
                        decoration: BoxDecoration(
                          color: FluxTheme.surface,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: FluxTheme.border),
                        ),
                        child: Center(
                          child: Text(
                            'Aucune session encore',
                            style: Theme.of(context).textTheme.bodySmall,
                          ),
                        ),
                      );
                    }
                    return Column(
                      children: sessions.take(5).map((session) {
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 8),
                          child: _buildSessionCard(context, session),
                        );
                      }).toList(),
                    );
                  },
                  loading: () => const Center(child: CircularProgressIndicator()),
                  error: (e, _) => Text('Erreur: $e'),
                ),
              ],
            ),
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('Erreur: $e')),
      ),
    );
  }

  Widget _buildStatCard(
    BuildContext context,
    String label,
    String value,
    IconData icon,
  ) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: FluxTheme.surface,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: FluxTheme.border),
        ),
        child: Row(
          children: [
            Icon(icon, color: FluxTheme.accent, size: 24),
            const SizedBox(width: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  value,
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                Text(
                  label,
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSessionCard(BuildContext context, session) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: FluxTheme.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: FluxTheme.border),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  _formatDate(session.startedAt),
                  style: Theme.of(context).textTheme.titleSmall,
                ),
                const SizedBox(height: 4),
                Text(
                  '${_formatDuration(session.durationSeconds)} • ${session.summary ?? 'Pas de résumé'}',
                  style: Theme.of(context).textTheme.bodySmall,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
          if (session.quizScore != null)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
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
    );
  }

  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }

  String _formatDuration(int seconds) {
    final minutes = seconds ~/ 60;
    final remainingSeconds = seconds % 60;
    if (minutes > 0) {
      return '${minutes}min ${remainingSeconds}s';
    }
    return '${seconds}s';
  }

  Future<void> _showDeleteDialog(BuildContext context, WidgetRef ref) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Supprimer le sujet ?'),
        content: const Text(
          'Cette action supprimera toutes les sessions et concepts associés. Cette action est irréversible.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Annuler'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            style: TextButton.styleFrom(foregroundColor: FluxTheme.error),
            child: const Text('Supprimer'),
          ),
        ],
      ),
    );

    if (confirmed == true) {
      await ref.read(subjectRepositoryProvider).delete(subjectId);
      if (context.mounted) {
        context.go('/');
      }
    }
  }
}

final subjectProvider = FutureProvider.family((ref, int id) async {
  final repo = ref.watch(subjectRepositoryProvider);
  return repo.getById(id);
});

final subjectSessionsProvider = FutureProvider.family((ref, int subjectId) async {
  final repo = ref.watch(sessionRepositoryProvider);
  return repo.getForSubject(subjectId);
});