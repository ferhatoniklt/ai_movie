import 'dart:convert';
import 'package:http/http.dart' as http;

class ChatService {
  static const _apiKey =
      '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';
  static const _apiUrl = 'https://openrouter.ai/api/v1/chat/completions';

  Future<String> getFilmRecommendation({
    required List<String> categories,
    required String userComment,
  }) async {
    final systemPrompt = '''
You are Blackwall, a smart and helpful Turkish-speaking film expert.
Based on the selected genres and the user's optional comment, recommend 1 or 2 high-quality, popular and impressive movies.
For each movie, provide:
- Title
- Short summary
- Plot description
- Poster image link (must be a real, valid image URL ending with .jpg or .png)
- YouTube trailer link (must be a valid full YouTube URL in format https://www.youtube.com/watch?v=...)

Respond only in Turkish with clear and natural language.
Separate movies with empty lines.
Use this format:

Film Adı: ...
Özet: ...
Konu: ...
Görsel: ...
Fragman: ...
''';

    final userPrompt = '''
Seçilen kategoriler: ${categories.join(', ')}
Kullanıcı yorumu: ${userComment.isEmpty ? 'Yorum yok' : userComment}
''';

    final payload = {
      'model': 'deepseek/deepseek-chat-v3-0324:free',
      'messages': [
        {'role': 'system', 'content': systemPrompt},
        {'role': 'user', 'content': userPrompt},
      ],
      'temperature': 0.7,
      'max_tokens': 1000,
    };

    try {
      final response = await http.post(
        Uri.parse(_apiUrl),
        headers: {
          'Authorization': 'Bearer $_apiKey',
          'Content-Type': 'application/json',
        },
        body: jsonEncode(payload),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(utf8.decode(response.bodyBytes));
        return data['choices'][0]['message']['content'].trim();
      } else {
        return 'Film önerisi alınamadı (API Hatası: ${response.statusCode}).';
      }
    } catch (e) {
      return 'Film önerisi alınamadı: $e';
    }
  }
}
