import 'package:flutter/material.dart';
import 'write_comment_screen.dart';

class SelectCategoryScreen extends StatefulWidget {
  const SelectCategoryScreen({super.key});

  @override
  State<SelectCategoryScreen> createState() => _SelectCategoryScreenState();
}

class _SelectCategoryScreenState extends State<SelectCategoryScreen> {
  final List<String> _categories = ['Aksiyon', 'Bilim Kurgu', 'Macera', 'Komedi'];
  final Set<String> _selected = {};

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Kategori Seçimi')),
      body: Column(
        children: [
          Expanded(
            child: ListView(
              children: _categories.map((category) {
                return CheckboxListTile(
                  title: Text(category),
                  value: _selected.contains(category),
                  onChanged: (value) {
                    setState(() {
                      if (value == true) {
                        _selected.add(category);
                      } else {
                        _selected.remove(category);
                      }
                    });
                  },
                );
              }).toList(),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: ElevatedButton(
              onPressed: _selected.isEmpty
                  ? null
                  : () => Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => WriteCommentScreen(categories: _selected.toList()),
                        ),
                      ),
              child: const Text('Devam Et'),
            ),
          )
        ],
      ),
    );
  }
}
