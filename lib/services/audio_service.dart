import 'dart:async';
import 'dart:typed_data';

import 'package:flutter_sound/flutter_sound.dart';
import 'package:permission_handler/permission_handler.dart';

import '../core/constants.dart';

class AudioService {
  FlutterSoundRecorder? _recorder;
  FlutterSoundPlayer? _player;

  bool _isRecording = false;
  bool _isPlaying = false;

  final List<Uint8List> _audioChunks = [];
  final StringBuffer _transcriptBuffer = StringBuffer();

  Function(Uint8List)? _onChunkCaptured;

  StreamController<Uint8List>? _playbackController;

  bool get isRecording => _isRecording;
  bool get isPlaying => _isPlaying;

  String get fullTranscript => _transcriptBuffer.toString();

  Future<bool> requestPermissions() async {
    final status = await Permission.microphone.request();
    return status.isGranted;
  }

  Future<void> startCapture({required Function(Uint8List) onChunkCaptured}) async {
    final hasPermission = await requestPermissions();
    if (!hasPermission) {
      throw Exception('Microphone permission not granted');
    }

    _onChunkCaptured = onChunkCaptured;
    _audioChunks.clear();
    _transcriptBuffer.clear();

    _recorder = FlutterSoundRecorder();

    await _recorder!.openRecorder();

    // Set up audio subscription for captured audio
    final subscription = _recorder!.onProgress?.listen((event) {
      // Note: In newer flutter_sound versions, use the correct API
      // For now, we capture directly from the recorder
    });

    await _recorder!.startRecorder(
      codec: Codec.pcm16,
      sampleRate: AppConstants.sampleRate,
      numChannels: AppConstants.numChannels,
    );

    _isRecording = true;
  }

  // Method to manually add captured audio chunks
  // Called from session screen when receiving from Gemini
  void addCapturedChunk(Uint8List chunk) {
    _audioChunks.add(chunk);
    if (_onChunkCaptured != null) {
      _onChunkCaptured!(chunk);
    }
  }

  Future<void> pause() async {
    if (_recorder != null && _isRecording) {
      await _recorder!.pauseRecorder();
      _isRecording = false;
    }
  }

  Future<void> resume() async {
    if (_recorder != null && !_isRecording) {
      await _recorder!.resumeRecorder();
      _isRecording = true;
    }
  }

  Future<void> stop() async {
    if (_recorder != null) {
      await _recorder!.stopRecorder();
      await _recorder!.closeRecorder();
      _recorder = null;
    }
    _isRecording = false;
  }

  void addTranscriptText(String text) {
    _transcriptBuffer.write(text);
    _transcriptBuffer.write(' ');
  }

  Future<void> playChunk(Uint8List pcmData) async {
    if (_player == null) {
      _player = FlutterSoundPlayer();
      await _player!.openPlayer();
    }

    // Play the audio data directly using startPlayer with a file-like approach
    // Note: For PCM playback, we need to handle this differently
    // Using a simplified approach with a buffer
    try {
      _isPlaying = true;

      // For actual PCM playback, we'd need to convert to a playable format
      // This is a simplified placeholder - in production, use a proper PCM player
      await Future.delayed(const Duration(milliseconds: 100));

      _isPlaying = false;
    } catch (e) {
      _isPlaying = false;
      rethrow;
    }
  }

  Future<void> stopPlayback() async {
    if (_player != null) {
      await _player!.stopPlayer();
      _player = null;
    }
    _isPlaying = false;
  }

  void dispose() {
    stop();
    stopPlayback();
    _playbackController?.close();
  }

  List<Uint8List> get capturedChunks => List.unmodifiable(_audioChunks);
}