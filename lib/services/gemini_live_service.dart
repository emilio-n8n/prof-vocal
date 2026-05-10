import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';

import 'package:web_socket_channel/web_socket_channel.dart';

import '../core/constants.dart';

class GeminiLiveService {
  WebSocketChannel? _channel;
  final StreamController<Uint8List> _audioOutController =
      StreamController<Uint8List>.broadcast();
  final StreamController<String> _textOutController =
      StreamController<String>.broadcast();

  Timer? _pingTimer;
  bool _isConnected = false;

  Stream<Uint8List> get audioStream => _audioOutController.stream;
  Stream<String> get textStream => _textOutController.stream;
  bool get isConnected => _isConnected;

  Future<void> connect({
    required String apiKey,
    required String systemPrompt,
  }) async {
    if (apiKey.isEmpty || apiKey == 'TON_API_KEY_ICI') {
      throw Exception('API key not configured. Please set geminiApiKey in lib/core/constants.dart');
    }

    final uri = Uri.parse('${AppConstants.geminiLiveWsUrl}?key=$apiKey');
    _channel = WebSocketChannel.connect(uri);

    // Wait for connection to be ready
    await _channel!.ready;

    // Send setup message
    final setupMessage = jsonEncode({
      'setup': {
        'model': AppConstants.geminiLiveModel,
        'generation_config': {
          'response_modalities': ['AUDIO', 'TEXT'],
          'speech_config': {
            'voice_config': {
              'prebuilt_voice_config': {'voice_name': 'Charon'}
            }
          }
        },
        'system_instruction': {
          'parts': [{'text': systemPrompt}]
        }
      }
    });

    _channel!.sink.add(setupMessage);

    // Start listening for messages
    _channel!.stream.listen(
      _handleMessage,
      onError: (error) {
        _textOutController.add('Erreur de connexion: $error');
      },
      onDone: () {
        _isConnected = false;
        _textOutController.add('Connexion terminée');
      },
    );

    // Start ping timer to keep connection alive
    _startPingTimer();

    _isConnected = true;
  }

  void _startPingTimer() {
    _pingTimer?.cancel();
    _pingTimer = Timer.periodic(
      Duration(seconds: AppConstants.wsPingIntervalSeconds),
      (_) => _sendPing(),
    );
  }

  void _sendPing() {
    if (_channel != null) {
      _channel!.sink.add(jsonEncode({'client_content': {}}));
    }
  }

  void sendAudioChunk(Uint8List pcmBytes) {
    if (_channel == null || !_isConnected) return;

    final message = jsonEncode({
      'realtime_input': {
        'media_chunks': [
          {
            'mime_type': 'audio/pcm;rate=${AppConstants.sampleRate}',
            'data': base64Encode(pcmBytes)
          }
        ]
      }
    });

    _channel!.sink.add(message);
  }

  void sendTextMessage(String text) {
    if (_channel == null || !_isConnected) return;

    final message = jsonEncode({
      'client_content': {
        'parts': [{'text': text}]
      }
    });

    _channel!.sink.add(message);
  }

  void _handleMessage(dynamic raw) {
    try {
      final data = jsonDecode(raw as String);

      // Handle server content
      final serverContent = data['serverContent'];
      if (serverContent == null) return;

      final modelTurn = serverContent['modelTurn'];
      if (modelTurn == null) return;

      final parts = modelTurn['parts'] as List?;
      if (parts == null) return;

      for (final part in parts) {
        // Audio data
        final inlineData = part['inlineData'];
        if (inlineData != null) {
          final audioData = inlineData['data'];
          if (audioData != null) {
            _audioOutController.add(base64Decode(audioData));
          }
        }

        // Text data
        final text = part['text'];
        if (text != null && text.isNotEmpty) {
          _textOutController.add(text);
        }
      }

      // Handle candidate errors
      final candidate = serverContent['candidate'];
      if (candidate != null) {
        final error = candidate['error'];
        if (error != null) {
          _textOutController.add('Erreur: ${error['message']}');
        }
      }
    } catch (e) {
      // Ignore parsing errors for non-JSON messages
    }
  }

  void disconnect() {
    _pingTimer?.cancel();
    _channel?.sink.close();
    _channel = null;
    _isConnected = false;
  }

  void dispose() {
    disconnect();
    _audioOutController.close();
    _textOutController.close();
  }
}