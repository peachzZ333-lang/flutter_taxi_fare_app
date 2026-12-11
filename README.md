# 🚕 flutter_taxi_fare_app

แอปคำนวณค่าโดยสารแท็กซี่ (Taxi Fare Calculator) พัฒนาด้วย Flutter ตามดีไซน์จาก Figma

**พัฒนาโดย:** ปริญญา แซกกระโทก รหัสนักศึกษา 6952D10028 มหาวิทยาลัยเอเชียอาคเนย์

## หน้าจอของแอป (Screenshots)

| Splash Screen | หน้าคำนวณ | กรอกข้อมูลไม่ครบ | ผลการคำนวณ |
|:---:|:---:|:---:|:---:|
| <img src="screenshots/01_splash.png" width="200"> | <img src="screenshots/02_taxi_fare.png" width="200"> | <img src="screenshots/03_warning.png" width="200"> | <img src="screenshots/04_result.png" width="200"> |

## การทำงานของแอป

1. เปิดแอปจะแสดงหน้า **SplashScreenUi** 3 วินาที แล้วเปิดไปหน้า **TaxiFareUi** แบบย้อนกลับไม่ได้
2. หน้า **TaxiFareUi** ให้ผู้ใช้ป้อน
   - ระยะทาง (กิโลเมตร)
   - เวลารถติด (นาที)
3. กดปุ่ม **คำนวณค่าโดยสาร**
   - ถ้ากรอกข้อมูลไม่ครบ แสดงข้อความเตือน "กรุณากรอกข้อมูลให้ครบถ้วน"
   - ถ้ากรอกครบ แสดงค่าโดยสารแท็กซี่ (บาท)
4. กดปุ่ม **ยกเลิก** เพื่อล้างข้อมูลและรีเซ็ตค่าโดยสารเป็น 0.00

## อัตราค่าโดยสารแท็กซี่มิเตอร์

| ระยะทาง | อัตรา |
|---|---|
| กิโลเมตรแรก | 35 บาท |
| กิโลเมตรที่ 2–10 | กิโลเมตรละ 6.50 บาท |
| กิโลเมตรที่ 10–20 | กิโลเมตรละ 7.00 บาท |
| กิโลเมตรที่ 20–40 | กิโลเมตรละ 8.00 บาท |
| กิโลเมตรที่ 40–60 | กิโลเมตรละ 8.50 บาท |
| กิโลเมตรที่ 60–80 | กิโลเมตรละ 9.00 บาท |
| เกิน 80 กม. ขึ้นไป | กิโลเมตรละ 10.50 บาท |
| **กรณีรถติด** | นาทีละ 3.00 บาท |

ตัวอย่าง: ระยะทาง 25 กม. รถติด 7 นาที
= 35 + (9 × 6.50) + (10 × 7.00) + (5 × 8.00) + (7 × 3.00) = **224.50 บาท**

## โครงสร้างโปรเจ็กต์

```
lib/
├── main.dart
└── views/
    ├── splash_screen_ui.dart   # SplashScreenUi
    └── taxi_fare_ui.dart       # TaxiFareUi
assets/images/
└── taxi.png
```

## วิธีรัน

```bash
flutter pub get
flutter run
```

## Package ที่ใช้

- [google_fonts](https://pub.dev/packages/google_fonts) – ฟอนต์ Kanit

## ดีไซน์ (Figma)

[Project: flutter_taxi_fare_app](https://www.figma.com/design/QOtOM4iI0aLiIYD0JkBug2/Project--flutter_taxi_fare_app?node-id=0-1)

<img src="docs/figma_design.jpg" width="700">
