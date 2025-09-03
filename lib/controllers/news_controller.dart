// lib/controllers/news_controller.dart

import 'package:get/get.dart';
import '../models/article.dart';
import '../models/news_category.dart';
import '../services/news_services.dart';

class NewsController extends GetxController {
  // Observable variables
  var isLoading = false.obs;
  var articles = <Article>[].obs;
  var favoriteArticles = <Article>[].obs;
  var errorMessage = ''.obs;
  var selectedCategory = 'All'.obs;
  var categories = <NewsCategory>[].obs;
  var searchQuery = ''.obs;
  var isSearching = false.obs;

  @override
  void onInit() {
    super.onInit();
    initializeCategories();
    fetchNews(); // Memuat berita saat pertama kali controller diinisialisasi
  }

  void initializeCategories() {
    categories.value = NewsCategory.getAllCategories();
  }

  void toggleSearching() {
    isSearching.value = !isSearching.value;
  }

  // Metode untuk memuat berita berdasarkan kategori atau top headlines
  Future<void> fetchNews({String? category}) async {
    isLoading(true);
    errorMessage('');

    // Perbarui kategori yang dipilih
    selectedCategory(category ?? 'All');

    try {
      List<Article> result;
      if (selectedCategory.value == 'All') {
        // Coba ambil top headlines AS, jika gagal coba berita Indonesia
        result = await NewsService.getTopHeadlines(country: 'us');
        if (result.isEmpty) {
          result = await NewsService.getIndonesianNews();
        }
      } else {
        // Coba ambil berita berdasarkan kategori, jika gagal coba pencarian
        result = await NewsService.getNewsByCategory(selectedCategory.value);
        if (result.isEmpty) {
          result = await NewsService.searchNews(selectedCategory.value);
        }
      }

      articles.assignAll(result);

      if (result.isEmpty) {
        errorMessage('Tidak ada berita tersedia saat ini.');
      }
    } catch (e) {
      errorMessage('Gagal memuat berita: ${e.toString().replaceAll('Exception: ', '')}');
      print('Error: $e');
    } finally {
      isLoading(false);
    }
  }

  // Metode untuk mencari berita berdasarkan kata kunci
  Future<void> searchNews(String query) async {
    if (query.isEmpty) {
      clearSearch();
      return;
    }

    isLoading(true);
    errorMessage('');
    isSearching(true);
    searchQuery(query);

    try {
      List<Article> result = await NewsService.searchNews(query);
      articles.assignAll(result);

      if (result.isEmpty) {
        errorMessage('Tidak ada hasil untuk pencarian "$query"');
      }
    } catch (e) {
      errorMessage('Gagal mencari berita: ${e.toString().replaceAll('Exception: ', '')}');
      print('Error: $e');
    } finally {
      isLoading(false);
    }
  }

  // Toggle favorite
  void toggleFavorite(Article article) {
    if (isFavorite(article)) {
      favoriteArticles.removeWhere((item) => item.url == article.url);
      Get.snackbar(
        'Favorit',
        'Dihapus dari favorit',
        snackPosition: SnackPosition.BOTTOM,
        duration: const Duration(seconds: 2),
      );
    } else {
      favoriteArticles.add(article);
      Get.snackbar(
        'Favorit',
        'Ditambahkan ke favorit',
        snackPosition: SnackPosition.BOTTOM,
        duration: const Duration(seconds: 2),
      );
    }
  }

  // Check if article is favorite
  bool isFavorite(Article article) {
    return favoriteArticles.any((item) => item.url == article.url);
  }

  // Refresh news based on current state
  Future<void> refreshNews() async {
    if (isSearching.value) {
      await searchNews(searchQuery.value);
    } else {
      await fetchNews(category: selectedCategory.value);
    }
  }

  // Clear search and return to home view
  void clearSearch() {
    searchQuery('');
    isSearching(false);
    fetchNews();
  }
}