import 'package:flutter/material.dart';

import '../models/article_model.dart';
import '../services/firestore_service.dart';

class DetailPage extends StatefulWidget {
  final ArticleModel article;

  const DetailPage({super.key, required this.article});

  @override
  State<DetailPage> createState() => _DetailPageState();
}

class _DetailPageState extends State<DetailPage> {
  bool isFavorite = false;
  bool isLoadingFavorite = true;

  @override
  void initState() {
    super.initState();
    checkFavorite();
  }

  Future<void> checkFavorite() async {
    final favorite = await FirestoreService().isFavorite(
      widget.article.id.toString(),
    );

    if (!mounted) return;

    setState(() {
      isFavorite = favorite;
      isLoadingFavorite = false;
    });
  }

  Future<void> toggleFavorite() async {
    try {
      if (isFavorite) {
        await FirestoreService().removeFavorite(widget.article.id.toString());

        if (!mounted) return;

        setState(() {
          isFavorite = false;
        });

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            backgroundColor: Colors.red,
            content: Text(
              "Berita dihapus dari Favorite",
              style: TextStyle(color: Colors.white),
            ),
          ),
        );
      } else {
        await FirestoreService().addFavorite(
          id: widget.article.id.toString(),
          title: widget.article.title,
          imageUrl: widget.article.imageUrl,
          summary: widget.article.summary,
          newsSite: widget.article.newsSite,
          publishedAt: widget.article.publishedAt,
          url: widget.article.url,
        );

        if (!mounted) return;

        setState(() {
          isFavorite = true;
        });

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            backgroundColor: Colors.green,
            content: Text(
              "Berita ditambahkan ke Favorite",
              style: TextStyle(color: Colors.white),
            ),
          ),
        );
      }
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: Colors.red,
          content: Text(
            e.toString(),
            style: const TextStyle(color: Colors.white),
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final article = widget.article;

    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),

      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 300,
            pinned: true,
            backgroundColor: const Color(0xFF7C83FD),

            leading: IconButton(
              icon: const Icon(Icons.arrow_back_ios_new, color: Colors.white),
              onPressed: () {
                Navigator.pop(context);
              },
            ),

            actions: [
              IconButton(
                onPressed: isLoadingFavorite ? null : toggleFavorite,

                icon: isLoadingFavorite
                    ? const SizedBox(
                        width: 22,
                        height: 22,
                        child: CircularProgressIndicator(
                          color: Colors.white,
                          strokeWidth: 2,
                        ),
                      )
                    : Icon(
                        isFavorite ? Icons.favorite : Icons.favorite_border,
                        color: isFavorite ? Colors.red : Colors.white,
                      ),
              ),
            ],

            flexibleSpace: FlexibleSpaceBar(
              background: Stack(
                fit: StackFit.expand,
                children: [
                  Image.network(
                    article.imageUrl,
                    fit: BoxFit.cover,

                    errorBuilder: (_, __, ___) {
                      return Image.asset(
                        'assets/images/roket.jpg',
                        fit: BoxFit.cover,
                      );
                    },
                  ),

                  Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.bottomCenter,
                        end: Alignment.topCenter,
                        colors: [
                          Colors.black.withValues(alpha: 0.4),
                          Colors.transparent,
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    article.title,
                    style: const TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF0F172A),
                    ),
                  ),

                  const SizedBox(height: 18),

                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFFEEF2FF),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      article.newsSite,
                      style: const TextStyle(
                        color: Color(0xFF7C83FD),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),

                  const SizedBox(height: 15),

                  Row(
                    children: [
                      const Icon(
                        Icons.calendar_today,
                        size: 18,
                        color: Color(0xFF64748B),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        article.publishedAt.substring(0, 10),
                        style: const TextStyle(color: Color(0xFF64748B)),
                      ),
                    ],
                  ),

                  const SizedBox(height: 30),

                  const Text(
                    "Summary",
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF0F172A),
                    ),
                  ),

                  const SizedBox(height: 15),

                  Text(
                    article.summary,
                    style: const TextStyle(
                      fontSize: 17,
                      height: 1.8,
                      color: Color(0xFF334155),
                    ),
                  ),

                  const SizedBox(height: 40),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
