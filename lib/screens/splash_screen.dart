import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart'; // سطر مهم جداً للفحص
import 'package:skin_cancer_app/screens/login_screen.dart';
import 'package:skin_cancer_app/screens/home_screen.dart'; // لازم نستدعي الـ Home هنا

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  @override
  void initState() {
    super.initState();

    // انتظر 3 ثواني (وقت السبيلاش) وبعدين قرر هتروح فين
    Future.delayed(const Duration(seconds: 3), () {
      if (mounted) {
        // فحص حالة المستخدم من الفايربيز
        User? user = FirebaseAuth.instance.currentUser;

        if (user != null) {
          // لو مسجل دخول -> وديه الشاشة الرئيسية
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => const HomeScreen()),
          );
        } else {
          // لو مش مسجل -> وديه شاشة الدخول
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => const LoginScreen()),
          );
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF008080), Color(0xFF004D40)],
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.biotech_rounded,
                size: 100,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 30),
            const Text(
              "SKIN VISION AI",
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.w800,
                color: Colors.white,
                letterSpacing: 2.0,
              ),
            ),
            const SizedBox(height: 10),
            const Text(
              "Advanced Cancer Detection System",
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w300,
                color: Colors.white70,
                letterSpacing: 1.2,
              ),
            ),
            const SizedBox(height: 60),
            const SizedBox(
              width: 40,
              height: 40,
              child: CircularProgressIndicator(
                strokeWidth: 3,
                valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
              ),
            ),
          ],
        ),
      ),
    );
  }
}