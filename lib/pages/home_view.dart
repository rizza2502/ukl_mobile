import 'package:flutter/material.dart';
import 'package:ukl_com/models/book_model.dart';
import 'package:ukl_com/models/partner_card.dart';
import 'package:ukl_com/pages/detail_view.dart';
import 'package:ukl_com/widgets/carousel_banner.dart';
import 'package:ukl_com/widgets/popular_item.dart';
import '../data/dummy_data.dart';
import '../widgets/book_card.dart';
import 'linimasa_view.dart';
import 'profile_view.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  int _index = 0;

  final pages = [
    const HomePage(),
    const LinimasaView(),
    const ProfileView(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: pages[_index],
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: const Color(0xFF5F739C), 
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(25),
            topRight: Radius.circular(25),
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 15,
              offset: const Offset(0, -4),
            ),
          ],
        ),

        child: ClipRRect(
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(25),
            topRight: Radius.circular(25),
          ),

          child: BottomNavigationBar(
            backgroundColor: Colors.transparent,
            elevation: 0,
            type: BottomNavigationBarType.fixed,

            currentIndex: _index,
            onTap: (value) => setState(() => _index = value),

            selectedItemColor: Colors.white,
            unselectedItemColor: Colors.white70,

            iconSize: 20,

            items: const [
              BottomNavigationBarItem(icon: Icon(Icons.home), label: "Beranda"),
              BottomNavigationBarItem(icon: Icon(Icons.list), label: "Linimasa"),
              BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profil"),
            ],
          ),
        ),
      ),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Search
            TextField(
              decoration: InputDecoration(
                hintText: "Cari buku...",
                prefixIcon: const Icon(Icons.search, color: Colors.white),
                filled: true,
                fillColor: const Color(0xFF5F739C),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),

                hintStyle: const TextStyle(color: Colors.white70),
              ),
              style: const TextStyle(color: Colors.white),
            ),
            const SizedBox(height: 10),

            //HEADER FOTO
            ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Image.asset(
                "assets/header.jpg", 
                height: 120,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(height: 16),

            const Text(
              "Terakhir Diakses",
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
            const SizedBox(height: 2),

            //carousel
            CarouselWidget(books: bookList),

            const SizedBox(height: 18),

            // REKOMENDASI
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 2),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: const [
                  Text("Rekomendasi",
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                  Icon(Icons.arrow_forward_ios, size: 16)
                ],
              ),
            ),

            const SizedBox(height: 10),

            SizedBox(
              height: 170,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: recommendedBooks.length,
                separatorBuilder: (_, __) => const SizedBox(width: 8),
                itemBuilder: (context, index) {
                  final r = recommendedBooks[index];
                  return PartnerCard(
                    image: r.posterPath,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => DetailView(
                            book: BookModel(
                              id: 0,
                              title: r.title,
                              overview: "Tidak ada sinopsis",
                              publisher: r.author,
                              status: "Unknown",
                              voteAverage: 4.0,
                              posterPath: r.posterPath,
                            ),
                          ),
                        ),
                      );
                    },
                  );
                },
              ),
            ),

            // POPULER
            const SizedBox(height: 20),
            const Text(
              "Populer",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),

            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: popularBooks.map((b) {
                  return Padding(
                    padding: const EdgeInsets.only(right: 12),
                    child: GestureDetector(
                      onTap: () {
                        showDialog(
                          context: context,
                          barrierDismissible: true, // klik luar untuk tutup
                          builder: (_) => DetailPopup(book: b),
                        );
                      },
                      child: PopulerItem(book: b),
                    )
                  );
                }).toList(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class DetailPopup extends StatelessWidget {
  final BookModel book;

  const DetailPopup({super.key, required this.book});

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      backgroundColor: Colors.white,
      child: Container(
        padding: const EdgeInsets.all(20),
        width: 350,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Title
            Text(
              book.title,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 12),

            // Image Centered
            Center(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.asset(
                  book.posterPath,
                  height: 180,
                ),
              ),
            ),

            const SizedBox(height: 12),

            // Overview
            Text(
              book.overview,
              style: const TextStyle(fontSize: 14),
            ),

            const SizedBox(height: 12),

            Text("Publisher: ${book.publisher}"),
            Text("Status: ${book.status}"),

            const SizedBox(height: 12),

            // ⭐ Rating
            Row(
              children: [
                const Text("Rating: "),
                ...List.generate(5, (i) {
                  return Icon(
                    i < book.voteAverage.round()
                        ? Icons.star
                        : Icons.star_border,
                    color: Colors.amber,
                    size: 22,
                  );
                }),
              ],
            ),

            const SizedBox(height: 20),

            // Close Button
            Align(
              alignment: Alignment.centerRight,
              child: TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text(
                  "Tutup",
                  style: TextStyle(color: Colors.blue),
                ),
              ),
            ),
          ],
        ),
      ),
    ); 
  }
}
