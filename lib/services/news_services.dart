// news_service.dart

import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter/foundation.dart' show kIsWeb;
import '../models/article.dart';

// Kelas kustom untuk menangani error
class NewsApiException implements Exception {
  final String message;
  NewsApiException(this.message);

  @override
  String toString() => 'NewsApiException: $message';
}

class NewsService {
  // Ganti dengan API Key Anda dari newsapi.org.
  // PENTING: Sebaiknya simpan ini di file .env atau sejenisnya
  static const String apiKey = 'c7037c6b08474c16a9108dcb4f047325';
  static const String baseUrl = 'https://newsapi.org/v2';

  // Helper method untuk mendapatkan URL yang sesuai platform
  static String _getApiUrl(String endpoint) {
    if (kIsWeb) {
      const String corsProxy = 'https://api.allorigins.win/raw?url=';
      return '$corsProxy${Uri.encodeComponent('$baseUrl$endpoint')}';
    } else {
      return '$baseUrl$endpoint';
    }
  }

  // Helper method untuk mendapatkan headers yang sesuai
  static Map<String, String> _getHeaders() {
    return {
      'Content-Type': 'application/json',
      'User-Agent': 'NewsApp/1.0',
    };
  }

  // Method inti untuk melakukan panggilan API
  static Future<List<Article>> _fetchArticles(String endpoint) async {
    final String url = _getApiUrl(endpoint);
    print('Requesting URL: $url');

    try {
      final response = await http
          .get(Uri.parse(url), headers: _getHeaders())
          .timeout(const Duration(seconds: 30));

      print('Response status: ${response.statusCode}');

      if (response.statusCode == 200) {
        final Map<String, dynamic> data = jsonDecode(response.body);

        if (data['status'] == 'error') {
          throw NewsApiException('API Error: ${data['message']}');
        }

        final List<dynamic> articlesJson = data['articles'] ?? [];
        return articlesJson
            .map((json) => Article.fromJson(json))
            .where((article) =>
                article.title != '[Removed]' &&
                article.title.isNotEmpty &&
                article.description != null &&
                article.description!.isNotEmpty &&
                article.urlToImage != null &&
                article.urlToImage!.isNotEmpty
            )
            .toList();
      } else if (response.statusCode == 429) {
        throw NewsApiException('API limit reached. Please try again later.');
      } else if (response.statusCode == 401) {
        throw NewsApiException('Invalid API Key. Please check your API key.');
      } else {
        throw NewsApiException('Failed to load news: ${response.statusCode}');
      }
    } on NewsApiException {
      rethrow;
    } catch (e) {
      if (kIsWeb && e.toString().contains('CORS')) {
        throw NewsApiException(
            'CORS Error: Please use a proxy server or enable CORS in development.');
      }
      throw NewsApiException('Network error: $e');
    }
  }

  // Method untuk mendapatkan top headlines
  static Future<List<Article>> getTopHeadlines({String country = 'us'}) async {
    final String endpoint = '/top-headlines?country=$country&apiKey=$apiKey';
    return _fetchArticles(endpoint);
  }

  // Method untuk mendapatkan berita berdasarkan kategori
  static Future<List<Article>> getNewsByCategory(String category) async {
    final String endpoint =
        '/top-headlines?country=us&category=$category&apiKey=$apiKey';
    return _fetchArticles(endpoint);
  }

  // Method untuk search berita
  static Future<List<Article>> searchNews(String query) async {
    final DateTime thirtyDaysAgo = DateTime.now().subtract(
      const Duration(days: 30),
    );
    final String fromDate =
        '${thirtyDaysAgo.year}-${thirtyDaysAgo.month.toString().padLeft(2, '0')}-${thirtyDaysAgo.day.toString().padLeft(2, '0')}';

    final String endpoint =
        '/everything?q=${Uri.encodeComponent(query)}&from=$fromDate&sortBy=popularity&language=en&apiKey=$apiKey';
    return _fetchArticles(endpoint);
  }

  // Mengubah method ini untuk menggunakan kode negara 'id'
  static Future<List<Article>> getIndonesianNews() async {
    // top-headlines dengan country=id lebih efisien daripada search
    final String endpoint =
        '/top-headlines?country=id&apiKey=$apiKey';
    return _fetchArticles(endpoint);
  }
}