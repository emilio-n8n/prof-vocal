import 'dart:async';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:wakelock_plus/wakelock_plus.dart';

import '../../core/theme.dart';
import '../../providers.dart';
import '../../services/audio_service.dart';
import '../../services/gemini_live_service.dart';
import 'widgets/voice_ring_widget.dart';

class SessionScreen extends ConsumerStatefulWidget {
  final int subjectId;

  const SessionScreen({super.key, required this.subjectId});

  @override
  ConsumerState<SessionScreen> createState() => _SessionScreenState();
}

class _SessionScreenState extends ConsumerState<SessionScreen> {
  bool _isListening = false;
  bool _isPaused = false;
  bool _isLoading = true;
  String? _error;
  String _statusText = 'Initialisation...';

  GeminiLiveService? _geminiService;
  AudioService? _audioService;

  StreamSubscription? _audioSubscription;
  StreamSubscription? _textSubscription;

  DateTime? _sessionStartTime;
  String _transcript = '';

  @override
  void initState() {
    super.initState();
    WakelockPlus.enable();
    _initSession();
  }

  Future<void> _initSession() async {
    try {
      setState(() {
        _statusText = 'Chargement du sujet...';
      });

      // Get subject
      final subjectRepo = ref.read(subjectRepositoryProvider);
      final subject = await subjectRepo.getById(widget.subjectId);

      if (subject == null) {
        throw Exception('Sujet non trouvé');
      }

      setState(() {
        _statusText = 'Connexion à l\'IA...';
      });

      // Build system prompt
      final memoryService = ref.read(memoryServiceProvider);
      final systemPrompt = await memoryService.buildSystemPrompt(subject);

      // Initialize Gemini Live
      _geminiService = GeminiLiveService();
      await _geminiService!.connect(
        apiKey: ref.read(quizServiceProvider).toString(), // Will be set in constants
        systemPrompt: systemPrompt,
      );

      setState(() {
        _statusText = 'Démarrage du microphone...';
      });

      // Initialize audio
      _audioService = AudioService();

      // Listen for text responses
      _textSubscription = _geminiService!.textStream.listen((text) {
        _audioService?.addTranscriptText(text);
        setState(() {
          _transcript += text + ' ';
        });
      });

      // Listen for audio responses and play them
      _audioSubscription = _geminiService!.audioStream.listen((audioData) {
        _audioService?.playChunk(audioData);
      });

      // Start audio capture
      await _audioService!.startCapture(
        onChunkCaptured: (chunk) {
          if (!_isPaused) {
            _geminiService?.sendAudioChunk(chunk);
          }
        },
      );

      _sessionStartTime = DateTime.now();

      setState(() {
        _isListening = true;
        _isLoading = false;
        _statusText = 'Flux t\'écoute...';
      });
    } catch (e) {
      setState(() {
        _isLoading = false;
        _error = e.toString();
      });
    }
  }

  void _togglePause() {
    setState(() {
      _isPaused = !_isPaused;
      _statusText = _isPaused ? 'En pause' : 'Flux t\'écoute...';
    });

    if (_isPaused) {
      _audioService?.pause();
    } else {
      _audioService?.resume();
    }
  }

  void _requestQuiz() {
    _geminiService?.sendTextMessage('quiz');
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Quiz demandé...')),
    );
  }

  Future<void> _endSession() async {
    if (_sessionStartTime == null) {
      context.go('/');
      return;
    }

    final duration = DateTime.now().difference(_sessionStartTime!).inSeconds;

    // Stop services
    _audioService?.stop();
    _geminiService?.disconnect();

    // Show loading
    if (mounted) {
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (context) => const AlertDialog(
          content: Row(
            children: [
              CircularProgressIndicator(),
              SizedBox(width: 16),
              Text('Génération du résumé...'),
            ],
          ),
        ),
      );
    }

    try {
      // Generate summary
      final quizService = ref.read(quizServiceProvider);
      final subjectRepo = ref.read(subjectRepositoryProvider);
      final subject = await subjectRepo.getById(widget.subjectId);

      String? summary;
      if (subject != null && _transcript.isNotEmpty) {
        summary = await quizService.generateSummary(
          transcript: _transcript,
          subjectTitle: subject.title,
        );
      }

      // Save session
      final sessionRepo = ref.read(sessionRepositoryProvider);
      await sessionRepo.saveSession(
        subjectId: widget.subjectId,
        startedAt: _sessionStartTime!,
        durationSeconds: duration,
        summary: summary,
        transcript: _transcript,
      );

      // Update subject session count
      await subjectRepo.incrementSessionCount(widget.subjectId);

      // Generate quiz
      List<dynamic> questions = [];
      if (subject != null && _transcript.isNotEmpty) {
        questions = await quizService.generateQuiz(
          transcript: _transcript,
          subjectTitle: subject.title,
        );
      }

      // Close loading dialog
      if (mounted) Navigator.pop(context);

      // Navigate
      if (questions.isNotEmpty) {
        if (mounted) {
          context.go('/quiz', extra: {
            'questions': questions,
            'subjectTitle': subject?.title ?? '',
            'subjectId': widget.subjectId,
          });
        }
      } else {
        if (mounted) {
          context.go('/');
        }
      }
    } catch (e) {
      if (mounted) {
        Navigator.pop(context);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Erreur: $e')),
        );
        context.go('/');
      }
    }
  }

  @override
  void dispose() {
    WakelockPlus.disable();
    _audioSubscription?.cancel();
    _textSubscription?.cancel();
    _audioService?.dispose();
    _geminiService?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: FluxTheme.background,
      body: SafeArea(
        child: Column(
          children: [
            // Header
            Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  IconButton(
                    icon: const Icon(Icons.close),
                    onPressed: _showExitDialog,
                  ),
                  const Spacer(),
                  if (_isListening && !_isPaused)
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: FluxTheme.accent.withValues(alpha: 0.2),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Container(
                            width: 8,
                            height: 8,
                            decoration: const BoxDecoration(
                              color: FluxTheme.accent,
                              shape: BoxShape.circle,
                            ),
                          ),
                          const SizedBox(width: 8),
                          Text(
                            'En direct',
                            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                  color: FluxTheme.accent,
                                ),
                          ),
                        ],
                      ),
                    ),
                  const Spacer(),
                  const SizedBox(width: 48),
                ],
              ),
            ),

            const Spacer(),

            // Main content
            if (_isLoading)
              Column(
                children: [
                  const CircularProgressIndicator(color: FluxTheme.accent),
                  const SizedBox(height: 16),
                  Text(
                    _statusText,
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ],
              )
            else if (_error != null)
              Column(
                children: [
                  const Icon(
                    Icons.error_outline,
                    color: FluxTheme.error,
                    size: 48,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Erreur de connexion',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    _error!,
                    style: Theme.of(context).textTheme.bodySmall,
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 24),
                  ElevatedButton(
                    onPressed: () => context.go('/'),
                    child: const Text('Retour'),
                  ),
                ],
              )
            else ...[
              // Voice ring
              VoiceRingWidget(isActive: _isListening && !_isPaused),
              const SizedBox(height: 16),
              Text(
                _statusText,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: FluxTheme.textMuted,
                    ),
              ),
              if (_transcript.isNotEmpty) ...[
                const SizedBox(height: 24),
                Container(
                  margin: const EdgeInsets.symmetric(horizontal: 20),
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: FluxTheme.surface,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: FluxTheme.border),
                  ),
                  constraints: const BoxConstraints(maxHeight: 120),
                  child: SingleChildScrollView(
                    child: Text(
                      _transcript,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: FluxTheme.transcriptAi,
                          ),
                    ),
                  ),
                ),
              ],
            ],

            const Spacer(),

            // Controls
            if (_isListening && !_isLoading && _error == null)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    _buildControlButton(
                      icon: _isPaused ? Icons.play_arrow : Icons.pause,
                      label: _isPaused ? 'Reprendre' : 'Pause',
                      onTap: _togglePause,
                    ),
                    _buildControlButton(
                      icon: Icons.psychology,
                      label: 'Quiz flash',
                      onTap: _requestQuiz,
                    ),
                    _buildControlButton(
                      icon: Icons.stop,
                      label: 'Terminer',
                      onTap: _showEndDialog,
                      isDestructive: true,
                    ),
                  ],
                ),
              ),

            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }

  Widget _buildControlButton({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
    bool isDestructive = false,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              color: isDestructive
                  ? FluxTheme.error.withValues(alpha: 0.2)
                  : FluxTheme.surface,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: isDestructive ? FluxTheme.error : FluxTheme.border,
              ),
            ),
            child: Icon(
              icon,
              color: isDestructive ? FluxTheme.error : FluxTheme.textPrimary,
              size: 24,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            label,
            style: Theme.of(context).textTheme.bodySmall,
          ),
        ],
      ),
    );
  }

  Future<void> _showExitDialog() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Quitter la session ?'),
        content: const Text('La session ne sera pas enregistrée.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Annuler'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Quitter'),
          ),
        ],
      ),
    );

    if (confirmed == true) {
      _audioService?.stop();
      _geminiService?.disconnect();
      if (mounted) context.go('/');
    }
  }

  Future<void> _showEndDialog() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Terminer la session ?'),
        content: const Text('Un résumé et un quiz seront générés.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Annuler'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Terminer'),
          ),
        ],
      ),
    );

    if (confirmed == true) {
      await _endSession();
    }
  }
}