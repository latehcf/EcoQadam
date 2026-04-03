import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;

class AiTipsService {
  static const String _baseUrl =
      'https://api.groq.com/openai/v1/chat/completions';

  final String apiKey;

  AiTipsService({required this.apiKey});

  Future<String> getEcoTip({
    required String userMessage,
    required double carbonSaved,
    required int ecoPoints,
    required List<String> recentActivities,
  }) async {
    final systemPrompt = '''
You are EcoBot, an AI assistant in the EcoQadam app. You help users reduce their carbon footprint.

User stats:
- Carbon saved: $carbonSaved kg CO2
- Eco points: $ecoPoints
- Recent activities: ${recentActivities.join(', ')}

Rules:
- Reply in the same language as the user's message.
- Keep answers concise (2-4 sentences).
- Give practical, actionable tips.
- Be encouraging and positive.
- Focus on realistic everyday actions.
''';

    try {
      final response = await http.post(
        Uri.parse(_baseUrl),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $apiKey',
        },
        body: jsonEncode({
          'model': 'llama-3.3-70b-versatile',
          'max_tokens': 512,
          'messages': [
            {'role': 'system', 'content': systemPrompt},
            {'role': 'user', 'content': userMessage},
          ],
        }),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final choices = data['choices'] as List;
        return choices.first['message']['content'] as String;
      } else {
        final error = jsonDecode(response.body);
        return 'Error: ${error['error']?['message'] ?? 'Unknown error (${response.statusCode})'}';
      }
    } catch (e) {
      debugPrint('AiTipsService error: $e');
      return 'Connection error. Please check your internet and API key.\n\nDebug: $e';
    }
  }
}
