import 'dart:convert';
import 'package:http/http.dart' as http;

import 'package:space_flight/models/artikel.dart';
import 'package:space_flight/models/blog.dart';
import 'package:space_flight/models/report.dart';

class ApiService {
  final String baseUrl = "https://api.spaceflightnewsapi.net/v4";

  /// 🔥 Dipanggil oleh HomePage untuk menyesuaikan tab
  Future<List<dynamic>> fetchList(String menu) async {
    final url = Uri.parse("$baseUrl/$menu");
    final res = await http.get(url);

    if (res.statusCode != 200) {
      throw Exception("Failed to load $menu");
    }

    final json = jsonDecode(res.body);
    final List data = json["results"];

    if (menu == 'articles') {
      return data.map((e) => Artikel.fromJson(e)).toList();
    } else if (menu == 'blogs') {
      return data.map((e) => Blog.fromJson(e)).toList();
    } else if (menu == 'reports') {
      return data.map((e) => Report.fromJson(e)).toList();
    }

    return [];
  }
}
