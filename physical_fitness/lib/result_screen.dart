import 'package:flutter/material.dart';

class ResultScreen extends StatelessWidget {
  final String workoutName;

  const ResultScreen({Key? key, required this.workoutName}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text('أحسنتِ!', style: TextStyle(color: Color(0xFFF9F9F9))),
        backgroundColor: const Color(0xFFA8003F),
        foregroundColor: const Color(0xFFF9F9F9),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.star, color: Colors.amber, size: 100),
            const SizedBox(height: 20),
            Text(': لقد أكملتِ تمرين', style: const TextStyle(fontSize: 24)),
            Text(
              workoutName,
              style: const TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
                color: Color(0xFFEE5C74),
              ),
            ),
            const SizedBox(height: 40),
               ElevatedButton(
  
              style: ElevatedButton.styleFrom(
                backgroundColor: Color(0xFFA8003F),
                padding: const EdgeInsets.symmetric(horizontal: 30,vertical: 15),
              ),
              child: const Text(
                'العودة للرئيسية',
                style: TextStyle(color: Color(0xFFF9F9F9), fontSize: 18),
              ),
              onPressed: () {
                // 💡 "الربط": الانتقال لشاشة التمرين وإرسال الخطوات فقط
                   // "الربط": العودة إلى أول شاشة في التطبيق
                Navigator.popUntil(context, (route) => route.isFirst);
              },
            ),
          ],
        ),
      ),
    );
  }
}
