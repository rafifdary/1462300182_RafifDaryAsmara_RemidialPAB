import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import '../models/article_model.dart';
import '../services/firestore_service.dart';
import 'detail_page.dart';

class FavoritePage extends StatelessWidget {
  const FavoritePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),

      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 20),

            const Text(
              "Favorite News",
              style: TextStyle(
                fontSize: 30,
                fontWeight: FontWeight.bold,
                color: Color(0xFF0F172A),
              ),
            ),

            const SizedBox(height: 20),

            Expanded(
              child: StreamBuilder<QuerySnapshot>(
                stream: FirestoreService().getFavorites(),

                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(
                      child: CircularProgressIndicator(
                        color: Color(0xFF7C83FD),
                      ),
                    );
                  }

                  if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
                    return const Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.favorite_border,
                            size: 80,
                            color: Color(0xFFCBD5E1),
                          ),

                          SizedBox(height: 16),

                          Text(
                            "Belum ada berita favorit",
                            style: TextStyle(
                              fontSize: 18,
                              color: Color(0xFF64748B),
                            ),
                          ),
                        ],
                      ),
                    );
                  }

                  final favorites = snapshot.data!.docs;

                  return ListView.builder(
                    padding: const EdgeInsets.fromLTRB(20, 0, 20, 35),

                    itemCount: favorites.length,

                    itemBuilder: (context, index) {
                      final data = favorites[index];

                      final article = ArticleModel(
                        id: int.tryParse(data['id'].toString()) ?? 0,
                        title: data['title'],
                        imageUrl: data['imageUrl'],
                        newsSite: data['newsSite'],
                        summary: data['summary'],
                        publishedAt: data['publishedAt'],
                        url: data['url'],
                      );

                      return InkWell(
                        borderRadius: BorderRadius.circular(24),

                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => DetailPage(article: article),
                            ),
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
                            crossAxisAlignment: CrossAxisAlignment.start,

                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(18),

                                child: Image.network(
                                  data['imageUrl'],

                                  width: 110,
                                  height: 110,
                                  fit: BoxFit.cover,

                                  errorBuilder: (_, __, ___) {
                                    return Image.asset(
                                      'assets/images/jurnalis.jpg',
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
                                      data['newsSite'],

                                      style: const TextStyle(
                                        color: Color(0xFF7C83FD),
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),

                                    const SizedBox(height: 8),

                                    Text(
                                      data['title'],

                                      maxLines: 3,

                                      overflow: TextOverflow.ellipsis,

                                      style: const TextStyle(
                                        fontSize: 17,
                                        fontWeight: FontWeight.bold,
                                        color: Color(0xFF0F172A),
                                      ),
                                    ),

                                    const SizedBox(height: 10),

                                    Text(
                                      data['publishedAt'].toString().substring(
                                        0,
                                        10,
                                      ),

                                      style: const TextStyle(
                                        color: Color(0xFF64748B),
                                      ),
                                    ),

                                    const SizedBox(height: 8),

                                    const Row(
                                      children: [
                                        Icon(
                                          Icons.favorite,
                                          color: Colors.red,
                                          size: 18,
                                        ),

                                        SizedBox(width: 6),

                                        Text(
                                          "Favorite",
                                          style: TextStyle(
                                            color: Colors.red,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
