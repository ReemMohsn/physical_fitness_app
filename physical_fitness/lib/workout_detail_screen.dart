import 'package:flutter/material.dart';
import 'workout_screen.dart'; // استدعاء شاشة التمرين

class WorkoutDetailScreen extends StatelessWidget {
  final Map<String, dynamic> workout;

  // استقبال بيانات التمرين من الشاشة السابقة
  const WorkoutDetailScreen({Key? key, required this.workout})
    : super(key: key);

  @override
  Widget build(BuildContext context) {
    // استخراج قائمة الخطوات لسهولة القراءة
    final List<Map<String, dynamic>> exercises =
        workout['exercises'] as List<Map<String, dynamic>>;

    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          workout['name'] as String,
          style: TextStyle(color: Color(0xFFF9F9F9)),
        ),
        backgroundColor: const Color(0xFFA8003F),
        foregroundColor: const Color(0xFFF9F9F9),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch, // لتمديد الزر
          children: [
            // الوصف
            Text(
              workout['description'] as String,
              style: const TextStyle(fontSize: 18),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Text(
                  workout['level'] as String,
                  style: const TextStyle(
                    fontSize: 18,
                    color: Color(0xFFE82E51),
                  ),
                ),
                Text(
                  '${exercises.length} خطوات',
                  style: const TextStyle(
                    fontSize: 15,
                    color: Color(0xFFE82E51),
                  ),
                ),
              ],
            ),
            const Divider(height: 40),

            // قائمة الخطوات
            const Text(
              ' : الخطوات',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              textAlign: TextAlign.end,
            ),
            const SizedBox(height: 10),

            // 💡 ودجت متوسط: ListView داخل Column (يجب تحديد حجمه)
            Expanded(
              child: ListView.builder(
                itemCount: exercises.length,
                itemBuilder: (context, index) {
                  return ListTile(
                    leading: CircleAvatar(
                      child: Text(
                        '${index + 1}',
                        style: TextStyle(color: Color(0xFFF9F9F9)),
                      ),
                      backgroundColor: Color(0xFFA8003F),
                    ),
                    title: Text("${exercises[index]['name']!}"),
                    subtitle: Text(
                      "${exercises[index]['reps']!}",
                      style: TextStyle(color: Color(0xFFE82E51)),
                    ),
                  );
                },
              ),
            ),

            // 💡 ودجت بسيط: زر "ابدأ"
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Color(0xFFA8003F),
                padding: const EdgeInsets.symmetric(vertical: 15),
              ),
              child: const Text(
                'ابدأ التمرين الآن!',
                style: TextStyle(color: Color(0xFFF9F9F9), fontSize: 18),
              ),
              onPressed: () {
                // 💡 "الربط": الانتقال لشاشة التمرين وإرسال الخطوات فقط
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => WorkoutScreen(
                      workoutName: workout['name'] as String,
                      exercises: exercises,
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
