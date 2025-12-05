import 'package:flutter/material.dart';
import 'pages/splash_view.dart';
import 'pages/login_view.dart';
import 'pages/home_view.dart';
import 'pages/profile_view.dart';
import 'pages/linimasa_view.dart';
import 'pages/detail_view.dart';
import 'pages/review_view.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Perpustakaan Digital',
      debugShowCheckedModeBanner: false,

      //halaman 1 saat aplikasi dibuka
      home: const SplashView(),

      //semua halaman yang butuh navigasi
      routes: {
        '/login': (context) => const LoginView(),
        '/home': (context) => const HomeView(),
        '/profile': (context) => const ProfileView(),
        '/linimasa': (context) => const LinimasaView(),
      },
    );
  }
}
