import 'package:flutter/material.dart';
import '../result_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<String> _categories = ['Bilim Kurgu', 'Aksiyon'];
  final TextEditingController _commentController = TextEditingController();

  void _submit() {
    final comment = _commentController.text.trim();
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ResultScreen(
          categories: _categories,
          comment: comment,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Film Türü Seç')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            const Text(
              'Favori film türlerini seç (şimdilik sabit):',
              style: TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              children: _categories.map((c) => Chip(label: Text(c))).toList(),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _commentController,
              decoration: const InputDecoration(
                labelText: 'Yorumun (isteğe bağlı)',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            ElevatedButton.icon(
              onPressed: _submit,
              icon: const Icon(Icons.movie_filter),
              label: const Text('Film Önerisi Al'),
            ),
          ],
        ),
      ),
    );
  }
}
