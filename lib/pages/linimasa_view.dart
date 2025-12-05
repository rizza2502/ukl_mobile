import 'package:flutter/material.dart';
import 'package:ukl_com/pages/review_view.dart';
import '../data/dummy_data.dart';
import '../widgets/modal_book.dart';
import 'detail_view.dart';

class LinimasaView extends StatefulWidget {
  const LinimasaView({super.key});

  @override
  State<LinimasaView> createState() => _LinimasaViewState();
}

class _LinimasaViewState extends State<LinimasaView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF5F739C),
        elevation: 2,
        centerTitle: false,
        title: const Text(
          "Linimasa",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
      ),

      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xFF7C93C3),
        foregroundColor: Colors.white,
        onPressed: () {
          showModalBottomSheet(
            context: context,
            builder: (_) => BookModal(onSave: (book) {
              setState(() => bookList.add(book));
            }),
          );
        },
        child: const Icon(Icons.add),
      ),

      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: bookList.length,
        itemBuilder: (context, i) {
          final book = bookList[i];

          return Container(
            margin: const EdgeInsets.only(bottom: 16),
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: const [
                BoxShadow(
                  color: Colors.black12,
                  blurRadius: 6,
                  offset: Offset(0, 3),
                )
              ],
            ),

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // ROW ATAS
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // gambar buku
                    ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: Image.asset(
                        book.posterPath,
                        height: 70,
                        width: 60,
                        fit: BoxFit.cover,
                      ),
                    ),

                    const SizedBox(width: 12),

                    // judul + penerbit + rating
                    Expanded(
                      child: GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => DetailView(book: book),
                            ),
                          );
                        },
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              book.title,
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),

                            const SizedBox(height: 6),

                            Text(
                              book.publisher,
                              style: const TextStyle(
                                fontSize: 14,
                                color: Colors.grey,
                              ),
                            ),

                            Row(
                              children: List.generate(
                                5,
                                (index) => Icon(
                                  index < book.voteAverage
                                      ? Icons.star
                                      : Icons.star_border,
                                  color: Colors.amber,
                                  size: 18,
                                ),
                              ),
                            ),

                            const SizedBox(height: 12),
                          ],
                        ),
                      ),
                    ),

                    // MENU EDIT / HAPUS
                    PopupMenuButton<String>(
                      icon: const Icon(Icons.more_vert),
                      onSelected: (value) async {
                        if (value == "edit") {
                          showModalBottomSheet(
                            context: context,
                            builder: (_) => BookModal(
                              book: book,
                              onSave: (newBook) {
                                setState(() {
                                  bookList[i] = newBook;
                                });
                              },
                            ),
                          );
                        } 
                        else if (value == "delete") {
                          //KONFIRMASI HAPUS
                          bool? confirmDelete = await showDialog(
                            context: context,
                            builder: (context) {
                              return AlertDialog(
                                title: const Text("Hapus Buku"),
                                content: const Text(
                                    "Apakah Anda yakin ingin menghapus data ini?"),
                                actions: [
                                  TextButton(
                                    onPressed: () =>
                                        Navigator.pop(context, false),
                                    child: const Text("Batal"),
                                  ),
                                  TextButton(
                                    onPressed: () =>
                                        Navigator.pop(context, true),
                                    child: const Text(
                                      "Hapus",
                                      style: TextStyle(color: Colors.red),
                                    ),
                                  ),
                                ],
                              );
                            },
                          );

                          if (confirmDelete == true) {
                            setState(() {
                              bookList.removeAt(i);
                            });

                            // Snackbar setelah hapus
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text("Buku berhasil dihapus"),
                                duration: Duration(seconds: 2),
                              ),
                            );
                          }
                        }
                      },
                      itemBuilder: (context) => const [
                        PopupMenuItem(
                          value: "edit",
                          child: Row(
                            children: [
                              Icon(Icons.edit, size: 18),
                              SizedBox(width: 8),
                              Text("Edit"),
                            ],
                          ),
                        ),
                        PopupMenuItem(
                          value: "delete",
                          child: Row(
                            children: [
                              Icon(Icons.delete, size: 18),
                              SizedBox(width: 8),
                              Text("Hapus"),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),

                // tombol berikan ulasan
                ElevatedButton(
                  onPressed: () async {
                    final result = await Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => AddReviewPage(bookTitle: book.title),
                      ),
                    );

                    if (result != null) {
                      setState(() {
                        book.userRating = result["rating"];
                        book.userReview = result["review"];
                      });
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF5F739C),
                    minimumSize: const Size(double.infinity, 38),
                  ),
                  child: const Text("Berikan Ulasan",
                      style: TextStyle(color: Colors.white)),
                ),

                const SizedBox(height: 10),

                // REVIEW USER (KALAU ADA)
                if (book.userRating > 0)
                  Row(
                    children: List.generate(
                      5,
                      (index) => Icon(
                        Icons.star,
                        color:
                            index < book.userRating ? Colors.amber : Colors.grey,
                      ),
                    ),
                  ),

                if (book.userRating > 0)
                  const SizedBox(height: 4),

                if (book.userRating > 0)
                  Text(
                    book.userReview,
                    style: const TextStyle(fontSize: 13),
                  ),
              ],
            ),
          );
        },
      ),
    );
  }
}
