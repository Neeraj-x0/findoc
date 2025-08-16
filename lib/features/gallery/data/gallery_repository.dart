import 'dart:convert';
import 'dart:math';
import 'package:http/http.dart' as http;

class GalleryImage {
  final String id;
  final String author;
  final int width;
  final int height;
  final String url;
  final String downloadUrl;

  double get aspectRatio => width / height;

  GalleryImage({
    required this.id,
    required this.author,
    required this.width,
    required this.height,
    required this.url,
    required this.downloadUrl,
  });

  factory GalleryImage.fromJson(Map<String, dynamic> json) => GalleryImage(
    id: json['id'].toString(),
    author: json['author'] ?? 'Unknown',
    width: json['width'] is int
        ? json['width']
        : int.tryParse(json['width'].toString()) ?? 0,
    height: json['height'] is int
        ? json['height']
        : int.tryParse(json['height'].toString()) ?? 0,
    url: json['url'] ?? '',
    downloadUrl: json['download_url'] ?? '',
  );
}

class GalleryRepository {
  final _client = http.Client();

  Future<List<GalleryImage>> fetchRandomImages(int count) async {
    final response = await _client.get(
      Uri.parse('https://picsum.photos/v2/list?page=1&limit=100'),
    );
    if (response.statusCode != 200) {
      throw Exception('Failed to load images');
    }
    final data = jsonDecode(response.body) as List<dynamic>;
    final images = data.map((e) => GalleryImage.fromJson(e)).toList();
    images.shuffle(Random());
    return images.take(count).toList();
  }
}
