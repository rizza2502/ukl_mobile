import 'package:ukl_com/models/book_model.dart';

List<BookModel> bookList = [
  BookModel(
    id: 1, 
    title: "Angkasa Dan 56 Hari", 
    overview: "Kisah cinta segitiga yang rumit antara Nadine, Angkasa, dan Nadira", 
    publisher: "Destashya WDP (Ravinkyu)", 
    status: "Available", 
    voteAverage: 4.0, 
    posterPath: "assets/angkasa.jpg",
  ),
  BookModel(
    id: 2, 
    title: "Dikta dan Hukum", 
    overview: "Kisah perjodohan antara Dikta mahasiswa hukum, dan Nadhira siswa SMA", 
    publisher: "Dhia'an Farah", 
    status: "Available", 
    voteAverage: 4.0, 
    posterPath: "assets/dikta.jpg",  
  ),
  BookModel(
    id: 3, 
    title: "Mariposa", 
    overview: "Perjuangan Natasha untuk mendapatkan cinta Iqbal, seorang siswa yang dingin dan sulit didekati", 
    publisher: "Luluk HF", 
    status: "Available", 
    voteAverage: 4.0, 
    posterPath: "assets/mariposa.jpg",  
  ),
  BookModel(
    id: 4, 
    title: "Rinjani", 
    overview: "Rinjani yang berjuang mengejar impiannya setelah gagal masuk universitas impiannya", 
    publisher: "Nabilla N.", 
    status: "Unavailable", 
    voteAverage: 4.0, 
    posterPath: "assets/rinjani.jpg",  
  ),
  BookModel(
    id: 5, 
    title: "Pulang", 
    overview: "Perjuangan Khansa, seorang gadis yang dibesarkan tanpa kasih sayang karena ayahnya sibuk bekerja", 
    publisher: "Ifha Karima", 
    status: "Unavailable", 
    voteAverage: 4.0, 
    posterPath: "assets/pulang.webp",  
  ),
];

//data khusus rekomendasi
final List<Rekomendasi> recommendedBooks = [
  Rekomendasi(
    title: "Nebula",
    author: "Tere Liye",
    posterPath: "assets/nebula.jpg",
    status: "available",
  ),
  Rekomendasi(
    title: "Bulan",
    author: "Tere Liye",
    posterPath: "assets/bulan.jpg",
    status: "unavailable",
  ),
  Rekomendasi(
    title: "Matahari",
    author: "Tere Liye",
    posterPath: "assets/matahari.jpg",
    status: "unavailable",
  ),
  Rekomendasi(
    title: "Bintang",
    author: "Tere Liye",
    posterPath: "assets/bintang.jpg",
    status: "available",
  ),
  Rekomendasi(
    title: "Bumi",
    author: "Tere Liye",
    posterPath: "assets/bumi.jpg",
    status: "available",
  ),
  Rekomendasi(
    title: "Si Putih",
    author: "Tere Liye",
    posterPath: "assets/siputih.jpg",
    status: "unavailable",
  ),
  Rekomendasi(
    title: "Selena",
    author: "Tere Liye",
    posterPath: "assets/selena.jpg",
    status: "available",
  ),
];

//data khusus popular
List<BookModel> popularBooks = [
  BookModel(
    id: 201,
    title: "Si anak pemberani",
    overview:
        "kisah tentang Eliana, seorang gadis pemberani yang berjuang melindungi tanah, sungai, dan hutan di desanya.",
    publisher: "Tere Liye",
    status: "Available",
    voteAverage: 4.8,
    posterPath: "assets/pemberani.jpg",
  ),
  BookModel(
    id: 202,
    title: "Si anak kuat",
    overview:
        "kisah tentang Eliana, seorang gadis pemberani yang berjuang melindungi tanah, sungai, dan hutan di desanya.",
    publisher: "Tere Liye",
    status: "Available",
    voteAverage: 4.7,
    posterPath: "assets/kuat.jpg",
  ),
  BookModel(
    id: 203,
    title: "Si anak pintar",
    overview:
        "masa kecil Pukat, seorang anak jenius di desanya yang penuh petualangan, kejadian lucu, dan teka-teki yang harus dipecahkan.",
    publisher: "Tere Liye",
    status: "Unavailable",
    voteAverage: 4.9,
    posterPath: "assets/pintar.jpg",
  ),
  BookModel(
    id: 203,
    title: "Si anak cahaya",
    overview:
        "kisah masa kecil Nurmas (Nung) di sebuah kampung pedalaman pada masa awal kemerdekaan Indonesia.",
    publisher: "Tere Liye",
    status: "Unavailable",
    voteAverage: 4.9,
    posterPath: "assets/cahaya.jpg",
  ),
  BookModel(
    id: 203,
    title: "Si anak pelangi",
    overview:
        "kehidupan seorang gadis bernama Rasuna di lingkungan yang multikultural, di mana ia belajar menghargai perbedaan suku, agama, dan warna kulit.",
    publisher: "Tere Liye",
    status: "Unavailable",
    voteAverage: 4.9,
    posterPath: "assets/pelangi.jpg",
  ),
];