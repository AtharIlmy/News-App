// lib/pages/home_page.dart

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'dart:async'; // Import library dart:async untuk Timer
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

import '../controllers/news_controller.dart';
import '../widgets/news_card.dart';
import '../widgets/category_chips.dart';
import '../pages/discover_page.dart';
import 'favorites_page.dart';
import '../models/article.dart'; // Pastikan ini diimpor

// Halaman dummy untuk navigasi
class PopularPage extends StatelessWidget {
  const PopularPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text('Discover Page'),
    );
  }
}

class FollowingPage extends StatelessWidget {
  const FollowingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text('Favorite Page'),
    );
  }
}

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text('Profile Page'),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final NewsController newsController = Get.put(NewsController());
    final TextEditingController searchEditingController = TextEditingController();
    final RxInt selectedIndex = 0.obs;

    final List<Widget> pages = [
      _HomeContent(
        newsController: newsController,
        searchEditingController: searchEditingController,
      ),
      DiscoverPage(newsController: newsController),
      FavoritesPage(),
      const ProfilePage(),
    ];

    return Obx(() {
      return Scaffold(
        backgroundColor: Colors.white,
        body: IndexedStack(
          index: selectedIndex.value,
          children: pages,
        ),
        // Letakkan kode ini di dalam widget HomePage atau halaman lain yang memiliki Scaffold
       // Letakkan kode ini di dalam widget HomePage atau halaman lain yang memiliki Scaffold
        drawer: Drawer(
          child: ListView(
            padding: EdgeInsets.zero,
            children: <Widget>[
              // Header Drawer Anda yang sudah ada
               DrawerHeader(
                decoration: BoxDecoration(
                  color: Colors.white,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    SizedBox(width: 5),
                    Image.asset('assets/images/logo.png')
                  ],
                ),
              ),
              
              // Menggunakan fungsi _buildDrawerItem untuk setiap menu
              _buildDrawerItem(
                icon: Icons.home_outlined,
                title: 'Home',
                index: 0,
                selectedIndex: selectedIndex,
                activeColor: Colors.black,
                onTap: (index) {
                  selectedIndex.value = index;
                },
              ),
              _buildDrawerItem(
                icon: Icons.public,
                title: 'Discover',
                index: 1,
                selectedIndex: selectedIndex,
                activeColor: Colors.black,
                onTap: (index) {
                  selectedIndex.value = index;
                },
              ),
              _buildDrawerItem(
                icon: Icons.favorite_outline,
                title: 'Favorite',
                index: 2,
                selectedIndex: selectedIndex,
                activeColor: Colors.black,
                onTap: (index) {
                  selectedIndex.value = index;
                },
              ),
              // Contoh untuk item lain
            ],
          ),
        ),
        bottomNavigationBar: Obx(
          () => Container(
            margin: const EdgeInsets.only(bottom: 20, left: 20, right: 20, top: 10),
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
            decoration: BoxDecoration(
              color: Colors.black,
              borderRadius: BorderRadius.circular(50),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 10,
                  offset: const Offset(0, 5),
                ),
              ],
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                buildNavItem(Icons.home_outlined, 'Home', 0, selectedIndex, (index) {
                  selectedIndex.value = index;
                }),
                buildNavItem(Icons.public, 'Discover', 1, selectedIndex, (index) {
                  selectedIndex.value = index;
                }),
                buildNavItem(Icons.favorite_outline, 'Favorite', 2, selectedIndex, (index) {
                  selectedIndex.value = index;
                }),
              ],
            ),
          ),
        ),
      );
    });
  }

  Widget buildNavItem(
      IconData icon, String label, int index, RxInt selectedIndex, Function(int) onTap) {
    bool isSelected = selectedIndex.value == index;
    return GestureDetector(
      onTap: () => onTap(index),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? Colors.white : Colors.transparent,
          borderRadius: BorderRadius.circular(50),
        ),
        child: Row(
          children: [
            Icon(
              icon,
              color: isSelected ? Colors.black : Colors.white,
            ),
            if (isSelected) ...[
              const SizedBox(width: 8),
              Text(
                label,
                style: const TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

// Lanjutan dari class HomePage
// ... (setelah build method)
  Widget _buildDrawerItem({
    required IconData icon,
    required String title,
    required int index,
    required RxInt selectedIndex,
    required Function(int) onTap,
    Color? activeColor,
    Color? inactiveColor,
  }) {
    final bool isSelected = selectedIndex.value == index;
    final Color iconColor = isSelected ? activeColor ?? Colors.black : inactiveColor ?? Colors.grey.shade700;
    final Color textColor = isSelected ? activeColor ?? Colors.black : inactiveColor ?? Colors.grey.shade700;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      child: Obx(() {
        return Container(
          decoration: BoxDecoration(
            color: selectedIndex.value == index ? Colors.deepPurple.shade50 : Colors.transparent,
            borderRadius: BorderRadius.circular(16),
          ),
          child: ListTile(
            leading: Icon(icon, color: iconColor),
            title: Text(
              title,
              style: TextStyle(
                color: textColor,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
              ),
            ),
            onTap: () {
              onTap(index);
              Get.back(); // Menggunakan GetX untuk menutup drawer
            },
          ),
        );
      }),
    );
  }


class _HomeContent extends StatefulWidget {
  final NewsController newsController;
  final TextEditingController searchEditingController;

  const _HomeContent({
    required this.newsController,
    required this.searchEditingController,
    super.key // Perbaikan: Menggunakan super.key
  });

  @override
  _HomeContentState createState() => _HomeContentState();
}

class _HomeContentState extends State<_HomeContent> {
  late final PageController _pageController;
  late final Timer _timer; // Deklarasi variabel Timer

  // Hapus _breakingNews yang hardcode
  // final List<Map<String, String>> _breakingNews = [...];

  @override
  void initState() {
    super.initState();
    _pageController = PageController(viewportFraction: 0.85);

    // Panggil fetchNews di sini saat widget diinisialisasi
    WidgetsBinding.instance.addPostFrameCallback((_) {
      widget.newsController.fetchNews();
    });

    // Inisialisasi Timer untuk auto-play
    _timer = Timer.periodic(const Duration(seconds: 3), (Timer timer) {
      if (_pageController.hasClients && widget.newsController.articles.isNotEmpty) {
        int nextPage = (_pageController.page!.round() + 1);
        if (nextPage >= widget.newsController.articles.length) {
          nextPage = 0;
        }
        _pageController.animateToPage(
          nextPage,
          duration: const Duration(milliseconds: 400),
          curve: Curves.easeIn,
        );
      }
    });
  }

  @override
  void dispose() {
    _timer.cancel(); // Batalkan timer saat widget di-dispose
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: <Widget>[
        Obx(() {
          return widget.newsController.isSearching.value
              ? _buildSearchAppBar()
              : _buildDefaultAppBar(context);
        }),
        SliverToBoxAdapter(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Breaking News',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      'View all',
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.blue,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 8),
              // Bagian yang sudah diperbaiki untuk slider
              Obx(() {
                if (widget.newsController.isLoading.value) {
                  return const SizedBox(
                      height: 250,
                      child: Center(child: CircularProgressIndicator()));
                }
                if (widget.newsController.articles.isEmpty) {
                  return const SizedBox(
                      height: 250,
                      child: Center(child: Text('Tidak ada berita tersedia.')));
                }

                return SizedBox(
                  height: 250,
                  child: PageView.builder(
                    controller: _pageController,
                    itemCount: widget.newsController.articles.length,
                    itemBuilder: (context, index) {
                      final article = widget.newsController.articles[index];
                      return _NewsSliderItem(article: article);
                    },
                  ),
                );
              }),
              const SizedBox(height: 10),
              Obx(() {
                if (widget.newsController.articles.isEmpty) {
                  return const SizedBox.shrink();
                }
                return Align(
                  alignment: Alignment.center,
                  child: SmoothPageIndicator(
                    controller: _pageController,
                    count: widget.newsController.articles.length,
                    effect: const WormEffect(
                      dotHeight: 8.0,
                      dotWidth: 8.0,
                      activeDotColor: Colors.blueAccent,
                      dotColor: Colors.grey,
                    ),
                  ),
                );
              }),
              // Akhir dari bagian yang sudah diperbaiki
              const SizedBox(height: 20),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Recommendation',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    TextButton(
                      onPressed: () {
                        // Aksi saat "View all" di klik
                      },
                      child: const Text('View all', style: TextStyle(color: Colors.blue),),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 8),
              const SizedBox(
                height: 60,
                child: CategoryChips(),
              ),
              const SizedBox(height: 16),
              Obx(() {
                if (widget.newsController.isLoading.value) {
                  return const Center(child: CircularProgressIndicator());
                }
                if (widget.newsController.articles.isEmpty) {
                  return const Center(
                    child: Text('Tidak ada berita tersedia'),
                  );
                }
                return ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: widget.newsController.articles.length,
                  itemBuilder: (context, index) {
                    final article = widget.newsController.articles[index];
                    return Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                      child: NewsCard(article: article),
                    );
                  },
                );
              }),
            ],
          ),
        ),
      ],
    );
  }

  SliverAppBar _buildDefaultAppBar(BuildContext context) {
    // ... (kode App Bar tidak berubah)
    return SliverAppBar(
      backgroundColor: Colors.white,
      toolbarHeight: 80,
      elevation: 0,
      pinned: true,
      leading: Builder(
        builder: (BuildContext) {
          return IconButton(
            iconSize: 30,
            icon: const Icon(Icons.menu, color: Colors.black,),
            onPressed: () {
              Scaffold.of(context).openDrawer();
            },
            tooltip: MaterialLocalizations.of(context).openAppDrawerTooltip,
          );
        },
      ),
      title: Image.asset(
        'assets/images/logo.png',
        height: 150,
        width: 150,
      ),
      centerTitle: true,
      actions: [
        Container(
          margin: const EdgeInsets.only(right: 8, top: 8, bottom: 8),
          child: IconButton(
            iconSize: 30,
            icon: const Icon(Icons.search, color: Colors.black),
            onPressed: () {
              widget.newsController.toggleSearching();
            },
          ),
        ),
        Container(
          margin: const EdgeInsets.only(right: 8, top: 8, bottom: 8),
          child: IconButton(
            iconSize: 30,
            icon: const Icon(Icons.favorite_outline, color: Colors.black),
            onPressed: () => Get.to(() => FavoritesPage()),
          ),
        ),
      ],
    );
  }

  SliverAppBar _buildSearchAppBar() {
    // ... (kode Search App Bar tidak berubah)
    return SliverAppBar(
      backgroundColor: Colors.white,
      expandedHeight: 80,
      floating: true,
      pinned: true,
      leading: Container(
        margin: const EdgeInsets.only(left: 12, top: 8, bottom: 8),
        child: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () {
            widget.newsController.clearSearch();
            widget.searchEditingController.clear();
          },
        ),
      ),
      title: Container(
        height: 40,
        decoration: BoxDecoration(
          color: Colors.grey.shade200,
          borderRadius: BorderRadius.circular(20),
        ),
        child: TextField(
          controller: widget.searchEditingController,
          autofocus: true,
          cursorColor: Colors.black,
          decoration: InputDecoration(
            hintText: 'Cari berita...',
            hintStyle: TextStyle(color: Colors.grey.shade600),
            border: InputBorder.none,
            contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          ),
          style: const TextStyle(color: Colors.black),
          onSubmitted: (query) {
            if (query.isNotEmpty) {
              widget.newsController.searchNews(query);
            }
          },
        ),
      ),
      actions: [
        Container(
          margin: const EdgeInsets.only(right: 12, top: 8, bottom: 8),
          child: IconButton(
            icon: const Icon(Icons.search, color: Colors.black),
            onPressed: () {
              if (widget.searchEditingController.text.isNotEmpty) {
                widget.newsController.searchNews(widget.searchEditingController.text);
              }
            },
          ),
        ),
      ],
    );
  }
}

// Tambahkan widget baru ini di bagian bawah file
class _NewsSliderItem extends StatelessWidget {
  final Article article;

  const _NewsSliderItem({
    super.key,
    required this.article,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            spreadRadius: 2,
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Stack(
        fit: StackFit.expand,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: article.urlToImage != null && article.urlToImage!.isNotEmpty
                ? Image.network(
                    article.urlToImage!,
                    fit: BoxFit.cover,
                    loadingBuilder: (context, child, loadingProgress) {
                      if (loadingProgress == null) return child;
                      return const Center(child: CircularProgressIndicator());
                    },
                    errorBuilder: (context, error, stackTrace) =>
                        Image.asset('assets/images/placeholder.png', fit: BoxFit.cover),
                  )
                : Image.asset('assets/images/placeholder.png', fit: BoxFit.cover),
          ),
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.transparent,
                  Colors.black.withOpacity(0.8),
                ],
                stops: const [0.6, 1.0],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.end,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.blueAccent,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(
                    article.source?.name ?? 'Unknown',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  article.title ?? 'No Title',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    Text(
                      article.publishedAt != null
                          ? '${article.source?.name ?? 'Unknown'} • ${article.publishedAt != null ? DateTime.parse(article.publishedAt!).timeAgo() : ''}'
                          : article.source?.name ?? 'Unknown',
                      style: const TextStyle(
                        color: Colors.white70,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// Tambahkan extension ini di mana saja di file Anda, misalnya di bagian paling bawah
extension TimeAgoExtension on DateTime {
  String timeAgo() {
    final now = DateTime.now();
    final difference = now.difference(this);

    if (difference.inSeconds < 60) {
      return 'beberapa detik lalu';
    } else if (difference.inMinutes < 60) {
      return '${difference.inMinutes} menit lalu';
    } else if (difference.inHours < 24) {
      return '${difference.inHours} jam lalu';
    } else if (difference.inDays < 30) {
      return '${difference.inDays} hari lalu';
    } else if (difference.inDays < 365) {
      return '${(difference.inDays / 30).floor()} bulan lalu';
    } else {
      return '${(difference.inDays / 365).floor()} tahun lalu';
    }
  }
}

// // lib/pages/home_page.dart

// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'dart:async'; // Import library dart:async untuk Timer
// import 'package:smooth_page_indicator/smooth_page_indicator.dart';

// import '../controllers/news_controller.dart';
// import '../widgets/news_card.dart';
// import '../widgets/category_chips.dart';
// import '../pages/discover_page.dart';
// import 'favorites_page.dart';

// // Halaman dummy untuk navigasi
// class PopularPage extends StatelessWidget {
//   const PopularPage({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return const Center(
//       child: Text('Discover Page'),
//     );
//   }
// }

// class FollowingPage extends StatelessWidget {
//   const FollowingPage({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return const Center(
//       child: Text('Favorite Page'),
//     );
//   }
// }

// class ProfilePage extends StatelessWidget {
//   const ProfilePage({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return const Center(
//       child: Text('Profile Page'),
//     );
//   }
// }

// class HomePage extends StatelessWidget {
//   const HomePage({super.key});

//   @override
//   Widget build(BuildContext context) {
//     final NewsController newsController = Get.put(NewsController());
//     final TextEditingController searchEditingController = TextEditingController();
//     final RxInt selectedIndex = 0.obs;

//     final List<Widget> pages = [
//       _HomeContent(
//         newsController: newsController,
//         searchEditingController: searchEditingController,
//       ),
//       DiscoverPage(newsController: newsController),
//       FavoritesPage(),
//       const ProfilePage(),
//     ];

//     return Obx(() {
//       return Scaffold(
//         backgroundColor: Colors.white,
//         body: IndexedStack(
//           index: selectedIndex.value,
//           children: pages,
//         ),
//         bottomNavigationBar: Obx(
//           () => Container(
//             margin: const EdgeInsets.only(bottom: 20, left: 20, right: 20, top: 10),
//             padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
//             decoration: BoxDecoration(
//               color: Colors.black,
//               borderRadius: BorderRadius.circular(50),
//               boxShadow: [
//                 BoxShadow(
//                   color: Colors.black.withOpacity(0.1),
//                   blurRadius: 10,
//                   offset: const Offset(0, 5),
//                 ),
//               ],
//             ),
//             child: Row(
//               mainAxisAlignment: MainAxisAlignment.spaceAround,
//               children: [
//                 buildNavItem(Icons.home_outlined, 'Home', 0, selectedIndex, (index) {
//                   selectedIndex.value = index;
//                 }),
//                 buildNavItem(Icons.public, 'Discover', 1, selectedIndex, (index) {
//                   selectedIndex.value = index;
//                 }),
//                 buildNavItem(Icons.favorite_outline, 'Favorite', 2, selectedIndex, (index) {
//                   selectedIndex.value = index;
//                 }),
//               ],
//             ),
//           ),
//         ),
//       );
//     });
//   }

//   Widget buildNavItem(
//       IconData icon, String label, int index, RxInt selectedIndex, Function(int) onTap) {
//     bool isSelected = selectedIndex.value == index;
//     return GestureDetector(
//       onTap: () => onTap(index),
//       child: AnimatedContainer(
//         duration: const Duration(milliseconds: 300),
//         padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
//         decoration: BoxDecoration(
//           color: isSelected ? Colors.white : Colors.transparent,
//           borderRadius: BorderRadius.circular(50),
//         ),
//         child: Row(
//           children: [
//             Icon(
//               icon,
//               color: isSelected ? Colors.black : Colors.white,
//             ),
//             if (isSelected) ...[
//               const SizedBox(width: 8),
//               Text(
//                 label,
//                 style: const TextStyle(
//                   color: Colors.black,
//                   fontWeight: FontWeight.bold,
//                 ),
//               ),
//             ],
//           ],
//         ),
//       ),
//     );
//   }
// }

// class _HomeContent extends StatefulWidget {
//   final NewsController newsController;
//   final TextEditingController searchEditingController;

//   const _HomeContent({
//     required this.newsController,
//     required this.searchEditingController,
//     Key? key,
//   }) : super(key: key);

//   @override
//   _HomeContentState createState() => _HomeContentState();
// }

// class _HomeContentState extends State<_HomeContent> {
//   late final PageController _pageController;
//   late final Timer _timer; // Deklarasi variabel Timer

//   @override
//   void initState() {
//     super.initState();
//     _pageController = PageController(viewportFraction: 0.85);

//     // Panggil fetchNews di sini saat widget diinisialisasi
//     WidgetsBinding.instance.addPostFrameCallback((_) {
//       widget.newsController.fetchNews();
//     });

//     // Inisialisasi Timer untuk auto-play
//     _timer = Timer.periodic(const Duration(seconds: 3), (Timer timer) {
//       if (_pageController.hasClients) {
//         int nextPage = _pageController.page!.round() + 1;
//         if (nextPage >= _breakingNews.length) {
//           nextPage = 0;
//         }
//         _pageController.animateToPage(
//           nextPage,
//           duration: const Duration(milliseconds: 400),
//           curve: Curves.easeIn,
//         );
//       }
//     });
//   }

//   @override
//   void dispose() {
//     _timer.cancel(); // Batalkan timer saat widget di-dispose
//     _pageController.dispose();
//     super.dispose();
//   }

//   final List<Map<String, String>> _breakingNews = [
//     {
//       'title': 'Alexander wears modified helmet in road races',
//       'source': 'CNN Indonesia',
//       'time': '6 hours ago',
//       'category': 'Sports',
//       'image': 'assets/images/user.png', // Ganti dengan gambar yang sesuai
//     },
//     {
//       'title': 'Another breaking news headline',
//       'source': 'BBC News',
//       'time': '3 hours ago',
//       'category': 'Technology',
//       'image': 'assets/images/user.png',
//     },
//     {
//       'title': 'Another breaking news headline',
//       'source': 'BBC News',
//       'time': '3 hours ago',
//       'category': 'Sains',
//       'image': 'assets/images/user.png',
//     },
//   ];

//   @override
//   Widget build(BuildContext context) {
//     return CustomScrollView(
//       slivers: <Widget>[
//         Obx(() {
//           return widget.newsController.isSearching.value
//               ? _buildSearchAppBar()
//               : _buildDefaultAppBar(context);
//         }),
//         SliverToBoxAdapter(
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               const Padding(
//                 padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
//                 child: Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                   children: [
//                     Text(
//                       'Breaking News',
//                       style: TextStyle(
//                         fontSize: 20,
//                         fontWeight: FontWeight.bold,
//                       ),
//                     ),
//                     Text(
//                       'View all',
//                       style: TextStyle(
//                         fontSize: 16,
//                         color: Colors.blue,
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//               const SizedBox(height: 8),
//               SizedBox(
//                 height: 250,
//                 child: PageView.builder(
//                   controller: _pageController,
//                   itemCount: _breakingNews.length,
//                   itemBuilder: (context, index) {
//                     final newsItem = _breakingNews[index];
//                     return Container(
//                       margin: const EdgeInsets.symmetric(horizontal: 8),
//                       decoration: BoxDecoration(
//                         color: Colors.white,
//                         borderRadius: BorderRadius.circular(20),
//                         boxShadow: [
//                           BoxShadow(
//                             color: Colors.black.withOpacity(0.05),
//                             spreadRadius: 2,
//                             blurRadius: 10,
//                             offset: const Offset(0, 5),
//                           ),
//                         ],
//                       ),
//                       child: Stack(
//                         fit: StackFit.expand,
//                         children: [
//                           ClipRRect(
//                             borderRadius: BorderRadius.circular(20),
//                             child: Image.asset(
//                               newsItem['image']!,
//                               fit: BoxFit.cover,
//                             ),
//                           ),
//                           Container(
//                             decoration: BoxDecoration(
//                               borderRadius: BorderRadius.circular(20),
//                               gradient: LinearGradient(
//                                 begin: Alignment.topCenter,
//                                 end: Alignment.bottomCenter,
//                                 colors: [
//                                   Colors.transparent,
//                                   Colors.black.withOpacity(0.8),
//                                 ],
//                                 stops: const [0.6, 1.0],
//                               ),
//                             ),
//                           ),
//                           Padding(
//                             padding: const EdgeInsets.all(16.0),
//                             child: Column(
//                               mainAxisAlignment: MainAxisAlignment.end,
//                               crossAxisAlignment: CrossAxisAlignment.start,
//                               children: [
//                                 Container(
//                                   padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
//                                   decoration: BoxDecoration(
//                                     color: Colors.blueAccent,
//                                     borderRadius: BorderRadius.circular(10),
//                                   ),
//                                   child: Text(
//                                     newsItem['category']!,
//                                     style: const TextStyle(
//                                       color: Colors.white,
//                                       fontSize: 12,
//                                       fontWeight: FontWeight.bold,
//                                     ),
//                                   ),
//                                 ),
//                                 const SizedBox(height: 8),
//                                 Text(
//                                   newsItem['title']!,
//                                   style: const TextStyle(
//                                     color: Colors.white,
//                                     fontSize: 18,
//                                     fontWeight: FontWeight.bold,
//                                   ),
//                                 ),
//                                 const SizedBox(height: 4),
//                                 Row(
//                                   children: [
//                                     Text(
//                                       '${newsItem['source']!} • ${newsItem['time']!}',
//                                       style: const TextStyle(
//                                         color: Colors.white70,
//                                         fontSize: 12,
//                                       ),
//                                     ),
//                                   ],
//                                 ),
//                               ],
//                             ),
//                           ),
//                         ],
//                       ),
//                     );
//                   },
//                 ),
//               ),
//               const SizedBox(height: 10),
//               Align(
//                 alignment: Alignment.center,
//                 child: SmoothPageIndicator(
//                   controller: _pageController,
//                   count: _breakingNews.length,
//                   effect: const WormEffect(
//                     dotHeight: 8.0,
//                     dotWidth: 8.0,
//                     activeDotColor: Colors.blueAccent,
//                     dotColor: Colors.grey,
//                   ),
//                 ),
//               ),
//               const SizedBox(height: 20),
//               Padding(
//                 padding: const EdgeInsets.symmetric(horizontal: 16.0),
//                 child: Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                   children: [
//                     const Text(
//                       'Recommendation',
//                       style: TextStyle(
//                         fontSize: 20,
//                         fontWeight: FontWeight.bold,
//                       ),
//                     ),
//                     TextButton(
//                       onPressed: () {
//                         // Aksi saat "View all" di klik
//                       },
//                       child: const Text('View all'),
//                     ),
//                   ],
//                 ),
//               ),
//               const SizedBox(height: 8),
//               const SizedBox(
//                 height: 60,
//                 child: CategoryChips(),
//               ),
//               const SizedBox(height: 16),
//               Obx(() {
//                 if (widget.newsController.isLoading.value) {
//                   return const Center(child: CircularProgressIndicator());
//                 }
//                 if (widget.newsController.articles.isEmpty) {
//                   return const Center(
//                     child: Text('Tidak ada berita tersedia'),
//                   );
//                 }
//                 return ListView.builder(
//                   shrinkWrap: true,
//                   physics: const NeverScrollableScrollPhysics(),
//                   itemCount: widget.newsController.articles.length,
//                   itemBuilder: (context, index) {
//                     final article = widget.newsController.articles[index];
//                     return Padding(
//                       padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
//                       child: NewsCard(article: article),
//                     );
//                   },
//                 );
//               }),
//             ],
//           ),
//         ),
//       ],
//     );
//   }

//   SliverAppBar _buildDefaultAppBar(BuildContext context) {
//     // ... (kode App Bar tidak berubah)
//     return SliverAppBar(
//       backgroundColor: Colors.white,
//       toolbarHeight: 80,
//       elevation: 0,
//       pinned: true,
//       leading: Container(
//         margin: const EdgeInsets.only(left: 12, top: 8, bottom: 8),
//         child: IconButton(
//           iconSize: 30,
//           icon: const Icon(Icons.menu, color: Colors.black),
//           onPressed: () {},
//         ),
//       ),
//       title: Image.asset(
//         'assets/images/logo.png',
//         height: 150,
//         width: 150,
//       ),
//       centerTitle: true,
//       actions: [
//         Container(
//           margin: const EdgeInsets.only(right: 8, top: 8, bottom: 8),
//           child: IconButton(
//             iconSize: 30,
//             icon: const Icon(Icons.search, color: Colors.black),
//             onPressed: () {
//               widget.newsController.toggleSearching();
//             },
//           ),
//         ),
//         Container(
//           margin: const EdgeInsets.only(right: 8, top: 8, bottom: 8),
//           child: IconButton(
//             iconSize: 30,
//             icon: const Icon(Icons.favorite_outline, color: Colors.black),
//             onPressed: () => Get.to(() => FavoritesPage()),
//           ),
//         ),
//       ],
//     );
//   }

//   SliverAppBar _buildSearchAppBar() {
//     // ... (kode Search App Bar tidak berubah)
//     return SliverAppBar(
//       backgroundColor: Colors.white,
//       expandedHeight: 80,
//       floating: true,
//       pinned: true,
//       leading: Container(
//         margin: const EdgeInsets.only(left: 12, top: 8, bottom: 8),
//         child: IconButton(
//           icon: const Icon(Icons.arrow_back, color: Colors.black),
//           onPressed: () {
//             widget.newsController.clearSearch();
//             widget.searchEditingController.clear();
//           },
//         ),
//       ),
//       title: Container(
//         height: 40,
//         decoration: BoxDecoration(
//           color: Colors.grey.shade200,
//           borderRadius: BorderRadius.circular(20),
//         ),
//         child: TextField(
//           controller: widget.searchEditingController,
//           autofocus: true,
//           cursorColor: Colors.black,
//           decoration: InputDecoration(
//             hintText: 'Cari berita...',
//             hintStyle: TextStyle(color: Colors.grey.shade600),
//             border: InputBorder.none,
//             contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
//           ),
//           style: const TextStyle(color: Colors.black),
//           onSubmitted: (query) {
//             if (query.isNotEmpty) {
//               widget.newsController.searchNews(query);
//             }
//           },
//         ),
//       ),
//       actions: [
//         Container(
//           margin: const EdgeInsets.only(right: 12, top: 8, bottom: 8),
//           child: IconButton(
//             icon: const Icon(Icons.search, color: Colors.black),
//             onPressed: () {
//               if (widget.searchEditingController.text.isNotEmpty) {
//                 widget.newsController.searchNews(widget.searchEditingController.text);
//               }
//             },
//           ),
//         ),
//       ],
//     );
//   }
// }