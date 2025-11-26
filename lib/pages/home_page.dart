import 'package:flutter/material.dart';
import 'package:space_flight/models/artikel.dart';
import 'package:space_flight/pages/detail_page.dart';
import 'package:space_flight/services/api_service.dart';
import 'package:space_flight/services/favorite_service.dart';

class HomePage extends StatefulWidget {
  final FavoriteService favService;
  const HomePage({super.key, required this.favService});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final api = ApiService();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Article List')),
      body: FutureBuilder<List<Artikel>>(// lib/pages/home_page.dart
import 'package:flutter/material.dart';
import 'package:space_flight/services/api_service.dart';
import 'package:space_flight/models/artikel.dart';
import 'package:space_flight/models/blog.dart';
import 'package:space_flight/models/report.dart';
import 'package:space_flight/pages/detail_page.dart';
import 'package:space_flight/services/favorite_service.dart';

class HomePage extends StatefulWidget {
  final FavoriteService favService;
  final String username;

  const HomePage({
    super.key,
    required this.favService,
    required this.username,
  });

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> with SingleTickerProviderStateMixin {
  final ApiService api = ApiService();
  late final TabController _tabController;

  final tabs = const [
    Tab(text: 'News'),
    Tab(text: 'Blogs'),
    Tab(text: 'Reports'),
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: tabs.length, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  Widget buildListForMenu(String menu) {
    return FutureBuilder<List<dynamic>>(
      future: api.fetchList(menu),
      builder: (context, snap) {
        if (snap.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }
        if (snap.hasError) {
          return Center(child: Text('Error: ${snap.error}'));
        }
        final list = snap.data ?? [];
        if (list.isEmpty) return const Center(child: Text('No data'));

        return ListView.builder(
          itemCount: list.length,
          itemBuilder: (context, index) {
            final item = list[index];
            // normalize display fields using dynamic checks
            String title = '';
            String site = '';
            String date = '';
            String image = '';
            String url = '';
            String summary = '';

            if (item is Artikel) {
              title = item.title;
              site = item.newsSite;
              date = item.updatedAt;
              image = item.imageUrl;
              url = item.url;
              summary = item.summary;
            } else if (item is Blog) {
              title = item.title;
              site = item.site;
              date = item.publishedAt;
              image = item.imageUrl;
              url = item.url;
              summary = item.summary;
            } else if (item is Report) {
              title = item.title;
              site = item.site;
              date = item.publishedAt;
              image = '';
              url = item.url;
              summary = item.summary;
            }

            return ListTile(
              leading: image.isNotEmpty
                  ? Image.network(image, width: 60, height: 60, fit: BoxFit.cover)
                  : SizedBox(width: 60, height: 60, child: Icon(Icons.newspaper)),
              title: Text(title),
              subtitle: Text('$site • $date'),
              trailing: FutureBuilder<bool>(
                future: widget.favService.isFavorite(
                  // to check favorites we use Artikel model for articles; for blog/report we wrap minimal Artikel-like
                  Artikel(
                    title: title,
                    newsSite: site,
                    updatedAt: date,
                    imageUrl: image,
                    summary: summary,
                    url: url,
                  ),
                ),
                builder: (context, favsnap) {
                  final isFav = favsnap.data ?? false;
                  return IconButton(
                    icon: Icon(isFav ? Icons.favorite : Icons.favorite_border),
                    color: isFav ? Colors.red : null,
                    onPressed: () async {
                      final artikel = Artikel(
                        title: title,
                        newsSite: site,
                        updatedAt: date,
                        imageUrl: image,
                        summary: summary,
                        url: url,
                      );
                      if (isFav) {
                        await widget.favService.removeFavorite(artikel);
                      } else {
                        await widget.favService.addFavorite(artikel);
                      }
                      setState(() {});
                    },
                  );
                },
              ),
              onTap: () {
                final artikel = Artikel(
                  title: title,
                  newsSite: site,
                  updatedAt: date,
                  imageUrl: image,
                  summary: summary,
                  url: url,
                );
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => DetailPage(
                      artikel: artikel,
                      favService: widget.favService,
                    ),
                  ),
                );
              },
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.username),
        bottom: TabBar(
          controller: _tabController,
          tabs: tabs,
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          buildListForMenu('articles'),
          buildListForMenu('blogs'),
          buildListForMenu('reports'),
        ],
      ),
    );
  }
}

        future: api.fetchDetail(),
        builder: (context, snap) {
          if (!snap.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          final data = snap.data!;
          return ListView.builder(
            itemCount: data.length,
            itemBuilder: (context, index) {
              final artikel = data[index];

              return ListTile(
                leading: Image.network(
                  artikel.imageUrl,
                  width: 50,
                  height: 50,
                  fit: BoxFit.cover,
                ),
                title: Text(artikel.title),
                subtitle: Text(artikel.newsSite),
                trailing: FutureBuilder<bool>(
                  future: widget.favService.isFavorite(artikel),
                  builder: (context, favsnap) {
                    final isFav = favsnap.data ?? false;

                    return IconButton(
                      icon: Icon(
                        isFav ? Icons.favorite : Icons.favorite_border,
                        color: isFav ? Colors.red : null,
                      ),
                      onPressed: () async {
                        if (isFav) {
                          await widget.favService.removeFavorite(artikel);
                        } else {
                          await widget.favService.addFavorite(artikel);
                        }
                        setState(() {});
                      },
                    );
                  },
                ),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => DetailPage(
                        artikel: artikel,
                        favService: widget.favService,
                      ),
                    ),
                  );
                },
              );
            },
          );
        },
      ),
    );
  }
}
