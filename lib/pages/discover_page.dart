// lib/pages/discover_page.dart

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/news_controller.dart';
import '../widgets/news_card.dart';

class DiscoverPage extends StatelessWidget {
  final NewsController newsController;

  const DiscoverPage({
    required this.newsController,
    super.key
  });

  @override
  Widget build(BuildContext context) {
    // Panggil fetchNews di sini agar data dimuat saat halaman pertama kali diakses.
    // Jika Anda sudah memuatnya di onInit() NewsController, ini opsional.
    // Anda bisa menggunakan WidgetsBinding.instance.addPostFrameCallback
    // jika Anda ingin memuatnya setelah widget selesai di-render.
    //
    

    return Scaffold(
      backgroundColor: Colors.white,
      // backgroundColor: Colors.white,
      // appBar: AppBar(
      //   backgroundColor: Colors.white,
      //   elevation: 0,
      //   automaticallyImplyLeading: false,
        // leading: Padding(
        //   padding: const EdgeInsets.only(left: 16.0),
        //   child: GestureDetector(
        //     onTap: () {
        //       // Aksi kembali
        //       Navigator.of(context).pop();
        //       // Atau jika menggunakan GetX: Get.back();
            
        //     },
        //     child: Container(
        //       width: 40,
        //       height: 40,
        //       decoration: BoxDecoration(
        //         color: Colors.grey.shade300,
        //         shape: BoxShape.circle,
        //       ),
        //       child: const Icon(
        //         Icons.arrow_back_ios_new, // Icon yang lebih balanced
        //         color: Colors.black,
        //         size: 20,
        //       ),
        //     ),
        //   ),
        // ),
        // centerTitle: true,
      // ),
      body:
       Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0), // Tambahkan padding di sini
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start, // Ubah menjadi start untuk meratakan teks ke kiri
          children: [
            const SizedBox(height: 16), // Berikan jarak dari AppBar
            const Text(
              'Discover',
              style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Colors.black),
            ),
            const SizedBox(height: 4),
            const Text(
              'News from all around the world',
              style: TextStyle(fontSize: 14, color: Colors.grey),
            ),
            const SizedBox(height: 8),
            // Widget TextField, Category Chips, dan List Berita sudah berada di dalam padding
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 8.0),
              child: TextField(
                decoration: InputDecoration(
                  hintText: 'Search for news...',
                  hintStyle: const TextStyle(color: Colors.grey),
                  prefixIcon: const Icon(Icons.search, color: Colors.grey),
                  suffixIcon: const Icon(Icons.tune, color: Colors.grey),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30.0),
                    borderSide: BorderSide.none,
                  ),
                  filled: true,
                  fillColor: Colors.grey.shade100,
                  contentPadding: const EdgeInsets.symmetric(vertical: 14.0, horizontal: 16.0),
                ),
              ),
            ),
            SizedBox(
              height: 45, // Tinggi yang cukup untuk category chips
              child: Obx(() => ListView.builder(
                    scrollDirection: Axis.horizontal,
                    padding: EdgeInsets.zero, // Padding diatur oleh Card
                    itemCount: newsController.categories.length,
                    itemBuilder: (context, index) {
                      final category = newsController.categories.value;
                      final categoryName = category.isNotEmpty ? category.elementAt(index).name : '';
                      final isSelected = newsController.selectedCategory.value == categoryName.toLowerCase();
                      return Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 8.0),
                        child: ActionChip(
                          label: Text(categoryName),
                          onPressed: () {
                            newsController.fetchNews(category: categoryName.toLowerCase());
                          },
                          backgroundColor: isSelected ? Colors.blue : Colors.grey.shade200,
                          labelStyle: TextStyle(
                            color: isSelected ? Colors.white : Colors.black,
                            fontWeight: FontWeight.bold,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                            side: BorderSide.none,
                          ),
                        ),
                      );
                    },
                  )),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: Obx(() {
                if (newsController.isLoading.value) {
                  return const Center(child: CircularProgressIndicator());
                }
                if (newsController.articles.isEmpty) {
                  return const Center(child: Text('Tidak ada berita tersedia.'));
                }
                return ListView.builder(
                  padding: EdgeInsets.zero, // Padding diatur oleh Card
                  itemCount: newsController.articles.length,
                  itemBuilder: (context, index) {
                    final article = newsController.articles.elementAt(index);
                    return Padding(
                      padding: const EdgeInsets.symmetric(vertical: 8.0),
                      child: NewsCard(article: article),
                    );
                  },
                );
              }),
            ),
          ],
        ),
      ),
    );
  }
}