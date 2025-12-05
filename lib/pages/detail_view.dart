import 'package:flutter/material.dart';
import 'package:ukl_com/models/book_model.dart';

class DetailView extends StatelessWidget {
  final BookModel book;
  const DetailView({super.key, required this.book});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF5F739C),
        elevation: 2,
        iconTheme: const IconThemeData(color: Colors.white),
        title: const Text("Detail Konten", style: TextStyle(color: Colors.white),),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [

            //card 1
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              constraints: const BoxConstraints(
                minHeight: 180,     
              ),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.black54),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  //thumbnail
                  Container(
                    height: 150,
                    width: 100,
                    decoration: BoxDecoration(
                      color: Colors.grey[300],
                      borderRadius: BorderRadius.circular(6),
                      image: DecorationImage(
                        image: AssetImage(book.posterPath),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),

                  //text bagian kanan
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(book.title,
                            style: const TextStyle(
                                fontSize: 18, fontWeight: FontWeight.bold)),
                        Text(book.publisher,
                            style: const TextStyle(fontSize: 14)),
                        const SizedBox(height: 6),

                        //rating
                        Row(
                          children: List.generate(
                            5,
                            (index) => Icon(
                              index < book.voteAverage ? Icons.star : Icons.star_border,
                              color: Colors.amber,
                              size: 22,
                            ),
                          ),
                        ),

                        const SizedBox(height: 10),

                      ],
                    ),
                  )
                ],
              ),
            ),

            const SizedBox(height: 16),

            //card 2
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.black54),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text("Sinopsis Buku",
                      style:
                          TextStyle(fontSize: 14, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 6),

                  Text(book.overview, textAlign: TextAlign.justify),

                  const SizedBox(height: 12),

                  const Text(
                    "Status",
                    style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 6),

                  Text(
                    "Available",
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.green,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 10),

                ],
              ),
            ),
          ],
          
        ),
      ),
    );
  }
}
