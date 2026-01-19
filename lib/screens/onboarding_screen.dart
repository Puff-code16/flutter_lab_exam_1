// AI-ASSISTED: Onboarding PageView

import 'package:flutter/material.dart';

class OnboardingScreen extends StatelessWidget {
  final VoidCallback onFinish;

  const OnboardingScreen({super.key, required this.onFinish});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PageView(
        children: [
          page("ยินดีต้อนรับ", "แอปจัดการงาน"),
          page("เพิ่มงาน", "ไม่ลืมงานสำคัญ"),
          page("พร้อมใช้งาน", "เริ่มเลย", isLast: true),
        ],
      ),
    );
  }

  Widget page(String title, String desc, {bool isLast = false}) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(title, style: const TextStyle(fontSize: 28)),
          Text(desc),
          if (isLast)
            ElevatedButton(
              onPressed: onFinish,
              child: const Text("เริ่มใช้งาน"),
            ),
        ],
      ),
    );
  }
}
