import 'package:flutter/material.dart';
import 'package:ukl_com/pages/login_view.dart';

class SplashView extends StatefulWidget {
  const SplashView({super.key});

  @override
  State<SplashView> createState() => _SplashViewState();
}

//proses yg berjln 3 dtik
class _SplashViewState extends State<SplashView> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 3), () {
      Navigator.pushReplacement(
        context, 
        MaterialPageRoute(builder: (_) => const LoginView()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF7C93C3),
      body: Center(
        child: Image.asset(
          "assets/bookLogo.png",
          width: 300,
        ),
      ),
    );
  }
} 