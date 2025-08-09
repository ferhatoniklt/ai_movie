import 'package:flutter/material.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';
import '../services/chat_service.dart';

class ResultScreen extends StatefulWidget {
  final List<String> categories;
  final String comment;

  const ResultScreen({super.key, required this.categories, required this.comment});

  @override
  State<ResultScreen> createState() => _ResultScreenState();
}

class _ResultScreenState extends State<ResultScreen> {
  final List<Map<String, dynamic>> _filmItems = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _getRecommendation();
  }

  Future<void> _getRecommendation() async {
    final service = ChatService();
    final result = await service.getFilmRecommendation(
      categories: widget.categories,
      userComment: widget.comment,
    );

    final lines = result.split('\n').where((line) => line.trim().isNotEmpty);

    _filmItems.clear();

    for (var line in lines) {
      final imageRegex = RegExp(r'(https?:\/\/[^\s]+\.(?:jpg|png))');
      final youtubeRegex = RegExp(r'(https?:\/\/(?:www\.)?youtube\.com\/watch\?v=[\w\-]+)');

      final imageMatches = imageRegex.allMatches(line);
      final youtubeMatch = youtubeRegex.firstMatch(line);

      final images = imageMatches.map((e) => e.group(0)!).toList();
      final youtubeUrl = youtubeMatch?.group(0);
      final youtubeId = youtubeUrl != null ? YoutubePlayer.convertUrlToId(youtubeUrl)?.toString() : null;

      final cleanedText = line
          .replaceAll(imageRegex, '')
          .replaceAll(youtubeRegex, '')
          .trim();

      _filmItems.add({
        'text': cleanedText,
        'images': images,
        'youtubeId': youtubeId,
      });
    }

    setState(() {
      _isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Film Önerisi')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: _isLoading
            ? const Center(child: CircularProgressIndicator())
            : ListView.builder(
                itemCount: _filmItems.length,
                itemBuilder: (context, index) {
                  final item = _filmItems[index];
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item['text'],
                        style: const TextStyle(fontSize: 16),
                      ),
                      const SizedBox(height: 8),
                      Row(
                        children: List.generate(item['images'].length, (imgIndex) {
                          final url = item['images'][imgIndex];
                          return Expanded(
                            child: Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 4),
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(10),
                                child: Image.network(
                                  url,
                                  height: 150,
                                  fit: BoxFit.cover,
                                  errorBuilder: (context, error, stackTrace) =>
                                      const Text('⚠️ Görsel yüklenemedi'),
                                ),
                              ),
                            ),
                          );
                        }),
                      ),
                      const SizedBox(height: 12),
                      if (item['youtubeId'] != null)
                        YoutubePlayerBuilder(
                          player: YoutubePlayer(
                            controller: YoutubePlayerController(
                              initialVideoId: item['youtubeId'],
                              flags: const YoutubePlayerFlags(
                                autoPlay: false,
                                mute: false,
                              ),
                            ),
                            showVideoProgressIndicator: true,
                            progressIndicatorColor: Colors.redAccent,
                          ),
                          builder: (context, player) => player,
                        ),
                      const SizedBox(height: 24),
                    ],
                  );
                },
              ),
      ),
    );
  }
}
