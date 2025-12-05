import 'package:flutter/material.dart';

class AddReviewPage extends StatefulWidget {
  final String bookTitle;

  const AddReviewPage({super.key, required this.bookTitle});

  @override
  State<AddReviewPage> createState() => _AddReviewPageState();
}

class _AddReviewPageState extends State<AddReviewPage> {
  double rating = 0;
  final TextEditingController reviewController = TextEditingController();

  bool submitted = false; // untuk mengunci setelah submit

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF5F739C),
        title: Text("Ulasan - ${widget.bookTitle}", style: const TextStyle(color: Colors.white)),
        iconTheme: const IconThemeData(color: Colors.white),
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: submitted
            ? const Center(
                child: Text(
                  "Ulasan berhasil dikirim!",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              )
            : Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Beri Rating",
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),

                  const SizedBox(height: 10),

                  // =============================
                  // BINTANG RATING
                  // =============================
                  Row(
                    children: List.generate(5, (index) {
                      return IconButton(
                        onPressed: () {
                          setState(() => rating = index + 1.0);
                        },
                        icon: Icon(
                          Icons.star,
                          size: 32,
                          color: index < rating ? Colors.amber : Colors.grey,
                        ),
                      );
                    }),
                  ),

                  const SizedBox(height: 20),

                  const Text(
                    "Tulis Ulasan",
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),

                  const SizedBox(height: 10),

                  TextField(
                    controller: reviewController,
                    maxLines: 4,
                    decoration: InputDecoration(
                      hintText: "Tulis ulasanmu di sini...",
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),

                  const Spacer(),

                  ElevatedButton(
                    onPressed: () {
                      if (rating == 0) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text("Pilih rating dulu!"),
                          ),
                        );
                        return;
                      }

                      Navigator.pop(context, {
                        "rating": rating,
                        "review": reviewController.text,
                      });
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF5F739C),
                      minimumSize: const Size(double.infinity, 50),
                    ),
                    child: const Text(
                      "Kirim Ulasan",
                      style: TextStyle(fontSize: 16, color: Colors.white),
                    ),
                  ),
                ],
              ),
      ),
    );
  }
}
