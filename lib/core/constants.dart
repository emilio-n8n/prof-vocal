class AppConstants {
  static const String geminiApiKey = '';
  static const String geminiFlashUrl = 'https://generativelanguage.googleapis.com/v1beta/models/gemini-2.0-flash:generateContent';
  static const String geminiLiveWsUrl = 'wss://generativelanguage.googleapis.com/v1beta/models/gemini-2.0-flash-exp:live';
  static const String geminiLiveModel = 'gemini-2.0-flash-exp';
  static const int quizQuestionCount = 5;
  static const int maxTranscriptTokens = 32000;
  static const int sampleRate = 16000;
  static const int numChannels = 1;
  static const int wsPingIntervalSeconds = 5;
}