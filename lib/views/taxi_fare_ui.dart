import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class TaxiFareUi extends StatefulWidget {
  const TaxiFareUi({super.key});

  @override
  State<TaxiFareUi> createState() => _TaxiFareUiState();
}

class _TaxiFareUiState extends State<TaxiFareUi> {
  final TextEditingController distanceCtrl = TextEditingController();
  final TextEditingController trafficCtrl = TextEditingController();

  double fare = 0;

  @override
  void dispose() {
    distanceCtrl.dispose();
    trafficCtrl.dispose();
    super.dispose();
  }

  /// อัตราค่าโดยสารแท็กซี่มิเตอร์
  /// - กิโลเมตรแรก: 35 บาท
  /// - กิโลเมตรที่ 2–10: กิโลเมตรละ 6.50 บาท
  /// - กิโลเมตรที่ 10–20: กิโลเมตรละ 7.00 บาท
  /// - กิโลเมตรที่ 20–40: กิโลเมตรละ 8.00 บาท
  /// - กิโลเมตรที่ 40–60: กิโลเมตรละ 8.50 บาท
  /// - กิโลเมตรที่ 60–80: กิโลเมตรละ 9.00 บาท
  /// - ระยะทางเกิน 80 กม. ขึ้นไป: กิโลเมตรละ 10.50 บาท
  /// กรณีรถติด: คิดนาทีละ 3.00 บาท
  double calculateFare(double distance, double trafficMinutes) {
    if (distance <= 0) return trafficMinutes * 3.00;

    double total = 35.00; // กิโลเมตรแรก

    // [จาก กม., ถึง กม., บาท/กม.]
    const List<List<double>> rates = [
      [1, 10, 6.50],
      [10, 20, 7.00],
      [20, 40, 8.00],
      [40, 60, 8.50],
      [60, 80, 9.00],
      [80, double.infinity, 10.50],
    ];

    for (final rate in rates) {
      final from = rate[0];
      final to = rate[1];
      if (distance > from) {
        final km = (distance < to ? distance : to) - from;
        total += km * rate[2];
      }
    }

    total += trafficMinutes * 3.00;
    return total;
  }

  void showWarning(String msg) {
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        backgroundColor: Colors.red,
        content: Row(
          children: [
            const Icon(Icons.warning_rounded, color: Colors.amber),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                msg,
                style: GoogleFonts.kanit(color: Colors.white),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void onCalculate() {
    FocusScope.of(context).unfocus();
    ScaffoldMessenger.of(context).hideCurrentSnackBar();

    if (distanceCtrl.text.trim().isEmpty || trafficCtrl.text.trim().isEmpty) {
      showWarning('กรุณากรอกข้อมูลให้ครบถ้วน');
      return;
    }

    final distance = double.tryParse(distanceCtrl.text.trim());
    final traffic = double.tryParse(trafficCtrl.text.trim());

    if (distance == null || traffic == null || distance < 0 || traffic < 0) {
      showWarning('กรุณากรอกข้อมูลเป็นตัวเลขให้ถูกต้อง');
      return;
    }

    setState(() {
      fare = calculateFare(distance, traffic);
    });
  }

  void onCancel() {
    FocusScope.of(context).unfocus();
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    setState(() {
      distanceCtrl.clear();
      trafficCtrl.clear();
      fare = 0;
    });
  }

  InputDecoration inputDecoration(String hint) {
    return InputDecoration(
      hintText: hint,
      hintStyle: GoogleFonts.kanit(color: Colors.grey[600], fontSize: 14),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(4)),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(4),
        borderSide: const BorderSide(color: Colors.grey),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(4),
        borderSide: const BorderSide(color: Colors.amber, width: 2),
      ),
    );
  }

  Widget label(String text) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Padding(
        padding: const EdgeInsets.only(bottom: 8),
        child: Text(
          text,
          style: GoogleFonts.kanit(fontSize: 15, fontWeight: FontWeight.w500),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.amber,
        centerTitle: true,
        title: Text(
          'Taxi Fare',
          style: GoogleFonts.kanit(color: Colors.white, fontSize: 20),
        ),
      ),
      body: GestureDetector(
        onTap: () => FocusScope.of(context).unfocus(),
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 30),
          child: Column(
            children: [
              Image.asset('assets/images/taxi.png', width: 160),
              const SizedBox(height: 30),
              Text(
                'คำนวณค่าโดยสารแท็กซี่',
                style: GoogleFonts.kanit(
                  fontSize: 22,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 16),
              label('ระยะทาง (กิโลเมตร) 🛣️'),
              TextField(
                controller: distanceCtrl,
                keyboardType:
                    const TextInputType.numberWithOptions(decimal: true),
                decoration: inputDecoration('กรุณากรอกระยะทาง'),
              ),
              const SizedBox(height: 20),
              label('เวลารถติด (นาที) ⏰'),
              TextField(
                controller: trafficCtrl,
                keyboardType:
                    const TextInputType.numberWithOptions(decimal: true),
                decoration: inputDecoration('กรุณากรอกเวลารถติด'),
              ),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                height: 45,
                child: ElevatedButton(
                  onPressed: onCalculate,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.amber,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: Text(
                    'คำนวณค่าโดยสาร',
                    style: GoogleFonts.kanit(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                height: 45,
                child: ElevatedButton(
                  onPressed: onCancel,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.grey,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: Text(
                    'ยกเลิก',
                    style: GoogleFonts.kanit(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 24),
                decoration: BoxDecoration(
                  color: Colors.amber[100],
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Column(
                  children: [
                    Text(
                      'ค่าโดยสารแท็กซี่',
                      style: GoogleFonts.kanit(
                        fontSize: 16,
                        color: Colors.grey[800],
                      ),
                    ),
                    Text(
                      fare.toStringAsFixed(2),
                      style: GoogleFonts.kanit(
                        fontSize: 36,
                        fontWeight: FontWeight.w600,
                        color: Colors.red,
                      ),
                    ),
                    Text(
                      'บาท',
                      style: GoogleFonts.kanit(
                        fontSize: 16,
                        color: Colors.grey[800],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
