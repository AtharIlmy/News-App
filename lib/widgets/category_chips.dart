// lib/widgets/category_chips.dart

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/news_controller.dart';
import '../models/news_category.dart'; // Mengimpor model kategori

class CategoryChips extends StatelessWidget {
  // Gunakan 'const' jika widget tidak memiliki variabel yang non-konstan
  const CategoryChips({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Mencari instance NewsController yang sudah ada
    final NewsController controller = Get.find<NewsController>();

    return SizedBox(
      height: 60,
      child: Obx(
        () => ListView.builder(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: 16),
          itemCount: controller.categories.length,
          itemBuilder: (context, index) {
            final category = controller.categories[index];
            final isSelected = controller.selectedCategory.value == category.name;

            return Padding(
              padding: const EdgeInsets.only(right: 8),
              child: ChoiceChip(
                selected: isSelected,
                label: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (category.icon != null) ...[
                      Icon(
                        category.icon,
                        size: 16,
                        color: isSelected ? Colors.white : Colors.grey[600],
                      ),
                      const SizedBox(width: 4),
                    ],
                    Text(
                      category.displayName,
                      style: TextStyle(
                        color: isSelected ? Colors.white : Colors.grey[600],
                        fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                      ),
                    ),
                  ],
                ),
                onSelected: (selected) {
                  // Perbarui kategori yang dipilih dan muat berita baru
                  if (selected) {
                    controller.selectedCategory.value = category.name;
                    controller.fetchNews(category: category.name);
                  }
                  // Tidak perlu logika 'else' karena ChoiceChip akan menangani
                  // pembatalan pilihan secara otomatis saat chip lain dipilih
                },
                backgroundColor: Colors.grey.shade200,
                selectedColor: Colors.blue[600],
              ),
            );
          },
        ),
      ),
    );
  }
}