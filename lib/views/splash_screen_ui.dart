import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'taxi_fare_ui.dart';

class SplashScreenUi extends StatefulWidget {
  const SplashScreenUi({super.key});

  @override
  State<SplashScreenUi> createState() => _SplashScreenUiState();
}

class _SplashScreenUiState extends State<SplashScreenUi> {
  @override
  void initState() {
    super.initState();
    // แสดงหน้า Splash 3 วินาที แล้วไปหน้า TaxiFareUi แบบย้อนกลับไม่ได้
    Future.delayed(const Duration(seconds: 3), () {
      if (!mounted) return;
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const TaxiFareUi()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Image.asset('assets/images/taxi.png', width: 170),
                    const SizedBox(height: 30),
                    Text(
                      'Taxi Fare Calculator',
                      style: GoogleFonts.kanit(
                        fontSize: 24,
                        fontWeight: FontWeight.w500,
                        color: Colors.blue,
                      ),
                    ),
                    Text(
                      'คำนวณค่าโดยสารแท็กซี่',
                      style: GoogleFonts.kanit(
                        fontSize: 14,
                        color: Colors.blue[300],
                      ),
                    ),
                    const SizedBox(height: 30),
                    const SizedBox(
                      width: 30,
                      height: 30,
                      child: CircularProgressIndicator(
                        color: Colors.amber,
                        strokeWidth: 3,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            // ใส่รูปตัวเองได้: วางไฟล์ assets/images/developer.png แล้วเปลี่ยนเป็น
            // ClipOval(child: Image.asset('assets/images/developer.png', width: 70, height: 70, fit: BoxFit.cover))
            CircleAvatar(
              radius: 35,
              backgroundColor: Colors.amber[100],
              child: const Icon(Icons.person, size: 42, color: Colors.amber),
            ),
            const SizedBox(height: 10),
            Text(
              'พัฒนาโดย',
              style: GoogleFonts.kanit(fontSize: 12, color: Colors.grey[800]),
            ),
            Text(
              '6952D10028 ปริญญา แซกกระโทก',
              style: GoogleFonts.kanit(fontSize: 12, color: Colors.grey[800]),
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }
}
