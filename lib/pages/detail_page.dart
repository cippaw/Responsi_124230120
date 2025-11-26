import 'package:flutter/material.dart';
import 'package:space_flight/models/artikel.dart';
import 'package:space_flight/services/favorite_service.dart';

class DetailPage extends StatelessWidget {
  final Artikel artikel;
  final FavoriteService favService;

  const DetailPage({
    super.key,
    required this.artikel,
    required this.favService,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(artikel.title)),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(child: Image.network(artikel.imageUrl, width: 200)),
            const SizedBox(height: 20),
            Text("Site : ${artikel.newsSite}"),
            Text("Tanggal : ${artikel.updatedAt}"),
            const SizedBox(height: 10),
            Text("Summary:\n${artikel.summary}"),
          ],
        ),
      ),
    );
  }
}
