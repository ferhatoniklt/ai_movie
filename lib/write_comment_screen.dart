import 'package:flutter/material.dart';
import 'result_screen.dart';

class WriteCommentScreen extends StatefulWidget {
  final List<String> categories;
  const WriteCommentScreen({super.key, required this.categories});

  @override
  State<WriteCommentScreen> createState() => _WriteCommentScreenState();
}

class _WriteCommentScreenState extends State<WriteCommentScreen> {
  final TextEditingController _controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Yorum Yap (İsteğe Bağlı)')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: _controller,
              decoration: const InputDecoration(
                labelText: 'Neye göre film önerisi istiyorsun?',
                border: OutlineInputBorder(),
              ),
              maxLines: 4,
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => ResultScreen(
                      categories: widget.categories,
                      comment: _controller.text,
                    ),
                  ),
                );
              },
              child: const Text('Film Önerisi Al'),
            )
          ],
        ),
      ),
    );
  }
}
