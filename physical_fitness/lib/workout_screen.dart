// import 'package:flutter/material.dart';
// import 'result_screen.dart';

// class WorkoutScreen extends StatefulWidget {
//   final String workoutName;
//   final List<Map<String, String>> exercises;

//   const WorkoutScreen({
//     Key? key,
//     required this.workoutName,
//     required this.exercises,
//   }) : super(key: key);

//   @override
//   _WorkoutScreenState createState() => _WorkoutScreenState();
// }

// class _WorkoutScreenState extends State<WorkoutScreen> {
//   int _currentExerciseIndex = 0;

//   void _nextExercise() {
//     if (_currentExerciseIndex < widget.exercises.length - 1) {
//       setState(() {
//         _currentExerciseIndex++;
//       });
//     } else {
//       Navigator.pushReplacement(
//         context,
//         MaterialPageRoute(
//           builder: (context) => ResultScreen(workoutName: widget.workoutName),
//         ),
//       );
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     final currentExercise = widget.exercises[_currentExerciseIndex];
//     final double progress =
//         (_currentExerciseIndex + 1) / widget.exercises.length;

//     return Scaffold(
//       appBar: AppBar(
//         centerTitle: true,
//         title: Text(
//           widget.workoutName,
//           style: TextStyle(color: Color(0xFFF9F9F9)),
//         ),
//         backgroundColor: const Color(0xFFA8003F),
//         foregroundColor: const Color(0xFFF9F9F9),
//       ),
//       body: Center(
//         child: Padding(
//           padding: const EdgeInsets.all(16.0),
//           child: Column(
//             mainAxisAlignment: MainAxisAlignment.start,
//             children: [
//               ClipRRect(
//                 borderRadius: BorderRadius.circular(10),
//                 child: Directionality(
//                   textDirection: TextDirection.ltr,
//                   child: LinearProgressIndicator(
//                     value: progress,
//                     backgroundColor: Color(0xFFFDE5EB),
//                     valueColor: const AlwaysStoppedAnimation<Color>(
//                       Color(0xFFFFC107),
//                     ),
//                     minHeight: 7,
//                   ),
//                 ),
//               ),
//               const SizedBox(height: 5),
//               Text(
//                 'الخطوة ${(_currentExerciseIndex + 1)} / ${widget.exercises.length}',
//                 style: const TextStyle(fontSize: 15, color: Colors.grey),
//               ),
//               const SizedBox(height: 20),
//               Text(
//                 currentExercise['name']!,
//                 style: const TextStyle(
//                   fontSize: 30,
//                   fontWeight: FontWeight.bold,
//                 ),
//               ),
//               const SizedBox(height: 10),
//               Text(
//                 currentExercise['duration']!,
//                 style: const TextStyle(fontSize: 24, color: Colors.green),
//               ),
//               const SizedBox(height: 50),
//               ElevatedButton(
//                 style: ElevatedButton.styleFrom(
//                   padding: const EdgeInsets.symmetric(
//                     horizontal: 40,
//                     vertical: 15,
//                   ),
//                 ),
//                 onPressed: _nextExercise,
//                 child: Text(
//                   _currentExerciseIndex == widget.exercises.length - 1
//                       ? 'إنهاء'
//                       : 'التالي',
//                   style: const TextStyle(fontSize: 20),
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
import 'dart:async'; // 💡 لاستخدام الـ Timer
import 'package:flutter/material.dart';
import 'result_screen.dart';

class WorkoutScreen extends StatefulWidget {
  final String workoutName;
  // 💡 تم التعديل ليستقبل بيانات ديناميكية (صور وأرقام)
  final List<Map<String, dynamic>> exercises;

  const WorkoutScreen({
    Key? key,
    required this.workoutName,
    required this.exercises,
  }) : super(key: key);

  @override
  _WorkoutScreenState createState() => _WorkoutScreenState();
}

class _WorkoutScreenState extends State<WorkoutScreen> {
  int _currentExerciseIndex = 0;
  Timer? _timer; // 💡 متغير العداد
  int _countdownValue = 0; // 💡 القيمة الحالية للعداد
  bool _isButtonEnabled = false; // 💡 حالة تفعيل الزر

  @override
  void initState() {
    super.initState();
    _startTimerForCurrentExercise(); // 💡 بدء العداد عند فتح الشاشة
  }

  @override
  void dispose() {
    _timer?.cancel(); // 💡 إيقاف العداد عند إغلاق الشاشة
    super.dispose();
  }

  // 💡 دالة لبدء العداد للتمرين الحالي
  void _startTimerForCurrentExercise() {
    // جلب المدة من بيانات التمرين
    final int duration =
        widget.exercises[_currentExerciseIndex]['durationInSeconds'] as int;

    setState(() {
      _countdownValue = duration; // ضبط العداد على المدة المطلوبة
      _isButtonEnabled = false; // تعطيل الزر
    });

    _timer?.cancel(); // إلغاء أي عداد قديم
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_countdownValue > 0) {
        // إذا كان العداد لم ينتهِ
        setState(() {
          _countdownValue--; // إنقاص ثانية واحدة
        });
      } else {
        // إذا وصل العداد إلى 0
        timer.cancel(); // إيقاف العداد
        setState(() {
          _isButtonEnabled = true; // تفعيل الزر
        });
      }
    });
  }

  /// 💡 دالة الانتقال للتمرين التالي
  void _nextExercise() {
    if (_currentExerciseIndex < widget.exercises.length - 1) {
      // إذا لم يكن التمرين الأخير
      setState(() {
        _currentExerciseIndex++;
      });
      _startTimerForCurrentExercise(); // إعادة تشغيل العداد للتمرين الجديد
    } else {
      // إذا كان التمرين الأخير، اذهب لشاشة النتائج
      _timer?.cancel();
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => ResultScreen(workoutName: widget.workoutName),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    // 💡 جلب بيانات التمرين الحالي
    final currentExercise = widget.exercises[_currentExerciseIndex];
    final double progress =
        (_currentExerciseIndex + 1) / widget.exercises.length;

    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          widget.workoutName,
          style: const TextStyle(color: Color(0xFFF9F9F9)),
        ),
        backgroundColor: const Color(0xFFA8003F),
        foregroundColor: const Color(0xFFF9F9F9),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                // ... شريط التقدم (كما هو) ...
                ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: Directionality(
                    textDirection: TextDirection.ltr,
                    child: LinearProgressIndicator(
                      value: progress,
                      backgroundColor: const Color(0xFFFDE5EB),
                      valueColor: const AlwaysStoppedAnimation<Color>(
                        Color(0xFFFFC107),
                      ),
                      minHeight: 7,
                    ),
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  'الخطوة ${(_currentExerciseIndex + 1)} / ${widget.exercises.length}',
                  style: const TextStyle(fontSize: 15, color: Colors.grey),
                ),
                // 💡 إضافة الصورة هنا
                const SizedBox(height: 20),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(12.0),
                    child: Image.asset(
                      currentExercise['imageUrl'] as String,
                      width: double.infinity,
                      height: 300, // يمكنك تعديل الارتفاع
                      fit: BoxFit.cover,
                      // 💡 معالجة الخطأ إذا لم يتم العثور على الصورة
                      errorBuilder: (context, error, stackTrace) {
                        return Container(
                          height: 200,
                          color: Colors.grey[200],
                          child: const Icon(
                            Icons.image_not_supported,
                            color: Colors.grey,
                            size: 50,
                          ),
                        );
                      },
                    ),
                  ),
                ),
                const SizedBox(height: 10),

                // 💡 اسم التمرين
                Text(
                  currentExercise['name']!,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 5),

                // 💡 عرض التكرار/المدة (النص)
                Text(
                  currentExercise['reps'] as String,
                  style: const TextStyle(
                    fontSize: 15,
                    color: Color(0xFFEE5C74),
                  ),
                ),
                const SizedBox(height: 5),

                // 💡 عرض العداد الزمني (Timer)
                Text(
                  _countdownValue.toString(),
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFFA8003F),
                  ),
                ),
                const SizedBox(height: 5),
                // 💡 زر التالي المعدل
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    // 💡 تغيير اللون حسب حالة التفعيل
                    backgroundColor: _isButtonEnabled
                        ? const Color(0xFFE82E51) // لون فاقع عند التفعيل
                        : Colors.grey.shade400, // لون رمادي عند التعطيل
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 60,
                      vertical: 15,
                    ),
                    textStyle: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  // 💡 تفعيل/تعطيل الضغط
                  onPressed: _isButtonEnabled ? _nextExercise : null,
                  child: Text(
                  
                    _currentExerciseIndex == widget.exercises.length - 1
                        ? 'إنهاء'
                        : 'التالي',
                  ),
                ),
                const SizedBox(height: 20), // هامش سفلي
              ],
            ),
          ),
        ),
      ),
    );
  }
}
