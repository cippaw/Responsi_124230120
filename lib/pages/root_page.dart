import 'package:flutter/material.dart';
import 'package:space_flight/pages/favorite_page.dart';
import 'package:space_flight/pages/home_page.dart';
import '../services/favorite_service.dart';

class RootPage extends StatefulWidget {
  final String username;

  const RootPage({super.key, required this.username});

  @override
  State<RootPage> createState() => _RootPageState();
}

class _RootPageState extends State<RootPage> {
  int index = 0;

  final favService = FavoriteService();

  @override
  Widget build(BuildContext context) {
    final pages = [
      HomePage(favService: favService, username: widget.username),

      FavoritePage(favService: favService),
    ];

    return Scaffold(
      body: pages[index],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: index,
        onTap: (i) => setState(() => index = i),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite),
            label: "Favorite",
          ),
        ],
      ),
    );
  }
}
