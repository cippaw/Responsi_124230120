import 'package:flutter/material.dart';
import 'package:space_flight/models/artikel.dart';
import 'package:space_flight/services/favorite_service.dart';

class FavoritePage extends StatefulWidget {
  final FavoriteService favService;

  const FavoritePage({super.key, required this.favService});

  @override
  State<FavoritePage> createState() => _FavoritePageState();
}

class _FavoritePageState extends State<FavoritePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Favorite")),
      body: FutureBuilder<List<Artikel>>(
        future: widget.favService.loadFavorites(),
        builder: (context, snap) {
          if (!snap.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          final data = snap.data!;

          if (data.isEmpty) {
            return const Center(child: Text("Belum ada favorit"));
          }

          return ListView.builder(
            itemCount: data.length,
            itemBuilder: (context, index) {
              final a = data[index];
              return ListTile(
                leading: Image.network(a.imageUrl, width: 60),
                title: Text(a.title),
                subtitle: Text(a.newsSite),
                trailing: IconButton(
                  icon: const Icon(Icons.delete, color: Colors.red),
                  onPressed: () async {
                    await widget.favService.removeFavorite(a);
                    setState(() {});
                  },
                ),
              );
            },
          );
        },
      ),
    );
  }
}
