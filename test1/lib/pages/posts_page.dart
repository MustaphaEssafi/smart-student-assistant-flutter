import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import '../models/post.dart';
import '../services/rest_client.dart';
import '../widgets/app_drawer.dart';

class PostsPage extends StatefulWidget {
  const PostsPage({super.key});

  @override
  State<PostsPage> createState() => _PostsPageState();
}

class _PostsPageState extends State<PostsPage> {
  late Future<List<Post>> posts;
  late RestClient api;

  @override
  void initState() {
    super.initState();
    api = RestClient(Dio());
    _fetchPosts();
  }

  void _fetchPosts() {
    posts = api.getPosts().catchError((error) {
      debugPrint("Error fetching posts: $error");
      return <Post>[];
    });
  }

  Future<void> _refresh() async {
    setState(_fetchPosts);
    await posts;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Posts",
          style: theme.textTheme.titleLarge?.copyWith(
            color: theme.colorScheme.onPrimary,
          ),
        ),
        centerTitle: true,
        backgroundColor: theme.colorScheme.primary,
      ),
      drawer: const AppDrawer(),
      body: FutureBuilder<List<Post>>(
        future: posts,
        builder: (context, snap) {
          if (snap.connectionState == ConnectionState.waiting) {
            return Center(
              child: CircularProgressIndicator(
                color: theme.colorScheme.primary,
              ),
            );
          }

          if (snap.hasError) {
            return Center(
              child: Text(
                "Une erreur est survenue",
                style: theme.textTheme.bodyLarge,
              ),
            );
          }

          final postsData = snap.data ?? [];

          if (postsData.isEmpty) {
            return Center(
              child: Text(
                "Aucun post disponible",
                style: theme.textTheme.bodyLarge,
              ),
            );
          }

          return RefreshIndicator(
            color: theme.colorScheme.primary,
            onRefresh: _refresh,
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: postsData.length,
              itemBuilder: (context, index) {
                final p = postsData[index];

                return Card(
                  elevation: 3,
                  margin: const EdgeInsets.only(bottom: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [

                        Text(
                          p.title,
                          style: theme.textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                            color: theme.colorScheme.primary,
                          ),
                        ),

                        const SizedBox(height: 8),


                        Text(
                          p.body,
                          maxLines: 3,
                          overflow: TextOverflow.ellipsis,
                          style: theme.textTheme.bodyMedium,
                        ),

                        const SizedBox(height: 12),


                        Align(
                          alignment: Alignment.centerRight,
                          child: TextButton.icon(
                            icon: const Icon(Icons.arrow_forward),
                            label: const Text("Lire plus"),
                            style: TextButton.styleFrom(
                              foregroundColor:
                              theme.colorScheme.secondary,
                            ),
                            onPressed: () {
                              // plus tard : page details
                            },
                          ),
                        )
                      ],
                    ),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
