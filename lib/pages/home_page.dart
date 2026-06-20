import 'package:flutter/material.dart';

import '../models/article_model.dart';
import '../services/api_service.dart';
import 'detail_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  late Future<List<ArticleModel>> articlesFuture;

  @override
  void initState() {
    super.initState();
    loadArticles();
  }

  void loadArticles() {
    articlesFuture = ApiService().getArticles();
  }

  Future<void> refreshData() async {
    setState(() {
      loadArticles();
    });
  }

  ArticleModel getHeadlineArticle(List<ArticleModel> articles) {
    return articles.firstWhere(
      (article) =>
          article.imageUrl.isNotEmpty && article.imageUrl.startsWith('http'),
      orElse: () => articles.first,
    );
  }

  Widget headlineCard(ArticleModel article) {
    return InkWell(
      borderRadius: BorderRadius.circular(30),

      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => DetailPage(article: article)),
        );
      },

      child: ClipRRect(
        borderRadius: BorderRadius.circular(30),

        child: SizedBox(
          height: 220,
          width: double.infinity,

          child: Stack(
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
                      Colors.black.withValues(alpha: 0.85),
                      Colors.transparent,
                    ],
                  ),
                ),
              ),

              Positioned(
                left: 20,
                right: 20,
                bottom: 20,

                child: Text(
                  article.title,
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,

                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget newsCard(ArticleModel article) {
    return InkWell(
      borderRadius: BorderRadius.circular(24),

      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => DetailPage(article: article)),
        );
      },

      child: Container(
        margin: const EdgeInsets.only(bottom: 18),

        padding: const EdgeInsets.all(16),

        decoration: BoxDecoration(
          color: Colors.white,

          borderRadius: BorderRadius.circular(24),

          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.05),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),

        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(18),

              child: Image.network(
                article.imageUrl,

                width: 110,
                height: 110,
                fit: BoxFit.cover,

                errorBuilder: (_, __, ___) {
                  return Image.asset(
                    'assets/images/roket.jpg',
                    width: 110,
                    height: 110,
                    fit: BoxFit.cover,
                  );
                },
              ),
            ),

            const SizedBox(width: 16),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,

                children: [
                  Text(
                    article.newsSite,

                    style: const TextStyle(
                      color: Color(0xFF7C83FD),
                      fontWeight: FontWeight.w600,
                    ),
                  ),

                  const SizedBox(height: 8),

                  Text(
                    article.title,

                    maxLines: 3,

                    overflow: TextOverflow.ellipsis,

                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF0F172A),
                    ),
                  ),

                  const SizedBox(height: 10),

                  Text(
                    article.publishedAt.substring(0, 10),

                    style: const TextStyle(color: Color(0xFF64748B)),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),

      body: SafeArea(
        child: FutureBuilder<List<ArticleModel>>(
          future: articlesFuture,

          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(
                child: CircularProgressIndicator(color: Color(0xFF7C83FD)),
              );
            }

            if (snapshot.hasError) {
              return Center(child: Text(snapshot.error.toString()));
            }

            final articles = snapshot.data ?? [];

            if (articles.isEmpty) {
              return const Center(child: Text("No Articles Found"));
            }

            return RefreshIndicator(
              color: const Color(0xFF7C83FD),

              onRefresh: refreshData,

              child: SingleChildScrollView(
                physics: const AlwaysScrollableScrollPhysics(),

                child: Padding(
                  padding: const EdgeInsets.fromLTRB(20, 20, 20, 30),

                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,

                    children: [
                      const Center(
                        child: Text(
                          "SpaceNews Core",

                          style: TextStyle(
                            fontSize: 30,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF0F172A),
                          ),
                        ),
                      ),

                      const SizedBox(height: 30),

                      const Text(
                        "Headline News",

                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF0F172A),
                        ),
                      ),

                      const SizedBox(height: 15),

                      headlineCard(getHeadlineArticle(articles)),

                      const SizedBox(height: 35),

                      const Text(
                        "Latest Articles",

                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF0F172A),
                        ),
                      ),

                      const SizedBox(height: 18),

                      ...articles.map((article) => newsCard(article)),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
