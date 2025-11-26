import 'dart:convert';

class Artikel {
  final String title;
  final String newsSite;
  final String updatedAt;
  final String imageUrl;
  final String summary;

  Artikel({
    required this.title,
    required this.newsSite,
    required this.updatedAt,
    required this.imageUrl,
    required this.summary,
  });

  factory Artikel.fromJson(Map<String, dynamic> json) {
    return Artikel(
      title: json['title'] ?? '',
      newsSite: json['site'] ?? '',
      imageUrl: json['image'] ?? '',
      updatedAt: json['date'] ?? '',
      summary: json['summary'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'title': title,
      'news_site': newsSite,
      'image': imageUrl,
      'updated_at': updatedAt,
      'summary': summary,
    };
  }

  String toJsonString() => jsonEncode(toJson());
  static Artikel fromJsonString(String s) => Artikel.fromJson(jsonDecode(s));
}
