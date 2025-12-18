import 'package:flutter/material.dart';
import 'package:share_plus/share_plus.dart';
import '../models/article.dart';
import '../services/db_service.dart';

class DetailScreen extends StatefulWidget {
  final Article article;

  const DetailScreen({super.key, required this.article});

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  final DBService dbService = DBService();
  bool isSaving = false; // optional: to disable button during save

  Future<void> _saveArticle() async {
    if (isSaving) return; // prevent multiple taps
    setState(() => isSaving = true);

    try {
      await dbService.insertArticle(widget.article);

      if (!mounted) return; // check if widget is still in the tree

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Article saved successfully'),
        ),
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Failed to save article: $e'),
        ),
      );
    } finally {
      if (mounted) setState(() => isSaving = false);
    }
  }

  void _shareArticle() {
    Share.share(
      '${widget.article.title}\n\nRead more:\n${widget.article.url}',
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('News Detail'),
        actions: [
          // SAVE BUTTON
          IconButton(
            icon: isSaving
                ? const CircularProgressIndicator(color: Colors.white)
                : const Icon(Icons.bookmark_add),
            onPressed: isSaving ? null : _saveArticle,
          ),

          // SHARE BUTTON
          IconButton(
            icon: const Icon(Icons.share),
            onPressed: _shareArticle,
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (widget.article.imageUrl.isNotEmpty)
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.network(widget.article.imageUrl),
              ),
            const SizedBox(height: 16),
            Text(
              widget.article.title,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              widget.article.description.isNotEmpty
                  ? widget.article.description
                  : 'No description available.',
              style: const TextStyle(fontSize: 16),
            ),
          ],
        ),
      ),
    );
  }
}
