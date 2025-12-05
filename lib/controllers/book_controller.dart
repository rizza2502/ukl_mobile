import '../models/book_model.dart';
import '../data/dummy_data.dart';

class BookController {
  List<BookModel> getAll() => bookList;

  //tambah
  void add(BookModel b) {
    bookList.add(b);
  }

  //update
  void update(int index, BookModel b) {
    bookList[index] = b;
  }

  //hapus
  void removeAt(int index) {
    bookList.removeAt(index);
  }

  //mencari buku
  int indexOfId(int id) {
    return bookList.indexWhere((e) => e.id == id);
  }
}
