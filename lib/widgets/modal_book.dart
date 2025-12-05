import 'package:flutter/material.dart';
import '../models/book_model.dart';

class BookModal extends StatefulWidget {
  final BookModel? book;
  final Function(BookModel) onSave;

  const BookModal({super.key, this.book, required this.onSave});

  @override
  State<BookModal> createState() => _BookModalState();
}

class _BookModalState extends State<BookModal> {
  late TextEditingController titleCtrl;
  late TextEditingController overviewCtrl;
  late TextEditingController publisherCtrl;
  late TextEditingController statusCtrl;
  late TextEditingController posterCtrl;

  double vote = 4.0;

  bool titleError = false;
  bool overviewError = false;
  bool publisherError = false;
  bool statusError = false;
  bool posterError = false;

  @override
  void initState() {
    super.initState();
    titleCtrl = TextEditingController(text: widget.book?.title ?? '');
    overviewCtrl = TextEditingController(text: widget.book?.overview ?? '');
    publisherCtrl = TextEditingController(text: widget.book?.publisher ?? '');
    statusCtrl = TextEditingController(text: widget.book?.status ?? 'Available');
    posterCtrl = TextEditingController(text: widget.book?.posterPath ?? 'assets/img1.jpeg');

    vote = widget.book?.voteAverage ?? 4.0;
  }

  @override
  void dispose() {
    titleCtrl.dispose();
    overviewCtrl.dispose();
    publisherCtrl.dispose();
    statusCtrl.dispose();
    posterCtrl.dispose();
    super.dispose();
  }

  // ===== VALIDASI + SIMPAN =====
  void save() {
    setState(() {
      titleError = titleCtrl.text.trim().isEmpty;
      overviewError = overviewCtrl.text.trim().isEmpty;
      publisherError = publisherCtrl.text.trim().isEmpty;
      statusError = statusCtrl.text.trim().isEmpty;
      posterError = posterCtrl.text.trim().isEmpty;
    });

    if (titleError ||
        overviewError ||
        publisherError ||
        statusError ||
        posterError) {
      return; // hentikan jika ada field kosong
    }

    final id = widget.book?.id ?? DateTime.now().millisecondsSinceEpoch;

    final newBook = BookModel(
      id: id,
      title: titleCtrl.text.trim(),
      overview: overviewCtrl.text.trim(),
      publisher: publisherCtrl.text.trim(),
      status: statusCtrl.text.trim(),
      voteAverage: vote,
      posterPath: posterCtrl.text.trim(),
    );

    widget.onSave(newBook);
    Navigator.pop(context);
  }

  Widget errorText(bool condition) {
    return condition
        ? const Padding(
            padding: EdgeInsets.only(top: 4, left: 4),
            child: Text(
              "Data tidak boleh kosong",
              style: TextStyle(color: Colors.red, fontSize: 12),
            ),
          )
        : const SizedBox.shrink();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
      child: SingleChildScrollView(
        child: Container(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                widget.book == null ? "Tambah Buku" : "Edit Buku",
                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),

              // JUDUL
              TextField(
                controller: titleCtrl,
                decoration: const InputDecoration(label: Text('Judul'), border: OutlineInputBorder()),
              ),
              errorText(titleError),
              const SizedBox(height: 8),

              // DESKRIPSI
              TextField(
                controller: overviewCtrl,
                maxLines: 3,
                decoration: const InputDecoration(label: Text('Deskripsi'), border: OutlineInputBorder()),
              ),
              errorText(overviewError),
              const SizedBox(height: 8),

              // PENERBIT
              TextField(
                controller: publisherCtrl,
                decoration: const InputDecoration(label: Text('Penerbit'), border: OutlineInputBorder()),
              ),
              errorText(publisherError),
              const SizedBox(height: 8),

              // STATUS
              TextField(
                controller: statusCtrl,
                decoration: const InputDecoration(label: Text('Status (Available/Unavailable)'), border: OutlineInputBorder()),
              ),
              errorText(statusError),
              const SizedBox(height: 12),

              // RATING
              Align(
                alignment: Alignment.centerLeft,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text("Rating", style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600)),
                    const SizedBox(height: 8),
                    Row(
                      children: List.generate(5, (index) {
                        final starValue = (index + 1).toDouble();
                        final filled = vote >= starValue;

                        return GestureDetector(
                          onTap: () {
                            setState(() {
                              vote = starValue;
                            });
                          },
                          child: Icon(
                            filled ? Icons.star : Icons.star_border,
                            color: Colors.amber,
                            size: 32,
                          ),
                        );
                      }),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 12),

              // POSTER PATH
              TextField(
                controller: posterCtrl,
                decoration: const InputDecoration(
                  label: Text('Poster Path (contoh: assets/img1.jpeg)'),
                  border: OutlineInputBorder(),
                ),
              ),
              errorText(posterError),
              const SizedBox(height: 12),

              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => Navigator.pop(context),
                      child: const Text("Batal"),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: save,
                      child: const Text("Simpan"),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
