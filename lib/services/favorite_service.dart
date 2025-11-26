import 'package:shared_preferences/shared_preferences.dart';
import 'package:space_flight/models/artikel.dart';

class FavoriteService {
  static const key = "favorites";

  Future<List<Artikel>> loadFavorites() async {
    final prefs = await SharedPreferences.getInstance();
    final list = prefs.getStringList(key) ?? [];
    return list.map((e) => Artikel.fromJsonString(e)).toList();
  }

  Future<void> addFavorite(Artikel a) async {
    final prefs = await SharedPreferences.getInstance();
    final list = prefs.getStringList(key) ?? [];

    if (!list.contains(a.toJsonString())) {
      list.add(a.toJsonString());
      await prefs.setStringList(key, list);
    }
  }

  Future<void> removeFavorite(Artikel a) async {
    final prefs = await SharedPreferences.getInstance();
    final list = prefs.getStringList(key) ?? [];

    list.removeWhere((e) {
      final item = Artikel.fromJsonString(e);
      return item.title == a.title;
    });

    await prefs.setStringList(key, list);
  }

  Future<bool> isFavorite(Artikel a) async {
    final favs = await loadFavorites();
    return favs.any((x) => x.title == a.title);
  }
}
