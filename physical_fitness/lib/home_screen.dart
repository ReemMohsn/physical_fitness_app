import 'package:flutter/material.dart';
import 'workout_detail_screen.dart'; // استدعاء شاشة التفاصيل
// 💡 تم تحديث البيانات بالكامل بروابط صور من الإنترنت
final List<Map<String, dynamic>> workoutList = [
  
  {
    'name': 'إحماء سريع (5 دقائق)',
    'icon': Icons.whatshot,
    'level': 'مبتدئ',
    'description':
        'تمرين إحماء بسيط وسريع لتجهيز العضلات والمفاصل. يساعد هذا التمرين على رفع معدل ضربات القلب وتحسين تدفق الدم قبل البدء في التمارين الأكثر شدة.',
    'exercises': [
      {
        'name': 'Jumping Jacks',
        'reps': 'لمدة 45 ثانية',
        'durationInSeconds': 3,
        'imageUrl': 'assets/images/Jumping_Jacks.png' 
      },
      {
        'name': 'High Knees',
        'reps': 'لمدة 45 ثانية',
        'durationInSeconds': 4,
        'imageUrl': 'assets/images/High_Knees.png' 
      },
      {
        'name': 'Squats (سكوات)',
        'reps': '15 تكرار',
        'durationInSeconds': 2,
        'imageUrl': 'assets/images/Squats.png' 
      },
      {
        'name': 'Arm Circles',
        'reps': 'لمدة 30 ثانية',
        'durationInSeconds': 2,
        'imageUrl': 'assets/images/Arm_Circles.png' 
      },
    ]
  },
    {
    'name': 'تمرين صدر (متقدم)',
    'icon': Icons.accessibility_new,
    'level': 'متقدم',
    'description':
        'تمرين متقدم لتقوية وبناء عضلات الصدر. يركز هذا التمرين على استخدام الأوزان (مثل الدمبل) لزيادة المقاومة وتحقيق أقصى نمو عضلي.',
    'exercises': [
      {
        'name': 'Push-ups (ضغط)',
        'reps': '15 تكرار',
        'durationInSeconds': 4,
        'imageUrl': 'assets/images/Push_ups.png' 
      },
      {
        'name': 'Dumbbell Bench Press',
        'reps': '10 تكرارات',
        'durationInSeconds': 3,
        'imageUrl': 'assets/images/Dumbbell_Bench_Press.png' 
      },
      {
        'name': 'Dumbbell Flys',
        'reps': '12 تكرار',
        'durationInSeconds': 2,
        'imageUrl': 'assets/images/Dumbbell_Flys.png' 
      },
    ]
  },
  {
    'name': 'تمارين البطن الأساسية',
    'icon': Icons.fitness_center,
    'level': 'متوسط',
    'description':
        'تمرين مركز لتقوية عضلات البطن الأساسية (Core). يستهدف هذا الروتين عضلات البطن العلوية والسفلية والجانبية لبناء بطن مشدود وقوي.',
    'exercises': [
      {
        'name': 'Crunches',
        'reps': '20 تكرار',
        'durationInSeconds': 3,
        'imageUrl': 'assets/images/Crunches.png' 
      },
      {
        'name': 'Leg Raises',
        'reps': '15 تكرار',
        'durationInSeconds': 3,
        
        'imageUrl': 'assets/images/Leg_Raises.png' 
      },
      {
        'name': 'Plank (بلانك)',
        'reps': 'لمدة 45 ثانية',
        'durationInSeconds': 2,
        'imageUrl': 'assets/images/Plank.png' 
      },
      {
        'name': 'Bicycle Crunches',
        'reps': '20 تكرار',
        'durationInSeconds': 2,
        'imageUrl': 'assets/images/Bicycle_Crunches.png' 
      },
    ]
  },
  // {
  //   'name': 'تمرين الأرجل',
  //   'icon': Icons.airline_seat_legroom_normal,
  //   'level': 'متوسط',
  //   'description':
  //       'تمرين شامل لتقوية عضلات الجزء السفلي من الجسم، بما في ذلك الأرداف والفخذين والساقين. هذا التمرين أساسي لبناء القوة وتحسين التوازن.',
  //   'exercises': [
  //     {
  //       'name': 'Squats (سكوات)',
  //       'reps': '20 تكرار',
  //       'durationInSeconds': 40,
  //       'imageUrl': 'https://upload.wikimedia.org/wikipedia/commons/e/e0/Bodyweight_Squats.gif' // إعادة استخدام
  //     },
  //     {
  //       'name': 'Lunges (طعنات)',
  //       'reps': '15 تكرار (لكل رجل)',
  //       'durationInSeconds': 45,
  //       'imageUrl': 'https://upload.wikimedia.org/wikipedia/commons/3/37/Lunge-CDC_strength_training_for_older_adults.gif'
  //     },
  //     {
  //       'name': 'Glute Bridge',
  //       'reps': '20 تكرار',
  //       'durationInSeconds': 30,
  //       'imageUrl': 'https://upload.wikimedia.org/wikipedia/commons/0/07/Glute-bridge.png' // صورة ثابتة
  //     },
  //     {
  //       'name': 'Calf Raises',
  //       'reps': '25 تكرار',
  //       'durationInSeconds': 30,
  //       'imageUrl': 'https://media.self.com/photos/57d88b4846d0cb351c8c4c4e/master/w_1600%2Cc_limit/CALF-RAISES_thumb.gif'
  //     },
  //   ]
  // },
  // {
  //   'name': 'يوغا وإطالة',
  //   'icon': Icons.self_improvement,
  //   'level': 'مبتدئ',
  //   'description':
  //       'جلسة يوغا خفيفة لزيادة المرونة والاسترخاء. تركز هذه الجلسة على التنفس العميق وإطالة العضلات الرئيسية لتخفيف التوتر وتحسين المزاج.',
  //   'exercises': [
  //     {
  //       'name': 'Downward-Facing Dog',
  //       'reps': 'لمدة 45 ثانية',
  //       'durationInSeconds': 45,
  //       'imageUrl': 'https://upload.wikimedia.org/wikipedia/commons/a/a2/Downward-Facing-Dog.gif'
  //     },
  //     {
  //       'name': 'Cobra Stretch',
  //       'reps': 'لمدة 30 ثانية',
  //       'durationInSeconds': 30,
  //       'imageUrl': 'https://upload.wikimedia.org/wikipedia/commons/f/fb/Bhujangasana_Yoga-300px.gif'
  //     },
  //     {
  //       'name': 'Cat-Cow Stretch',
  //       'reps': '10 تكرارات',
  //       'durationInSeconds': 40,
  //       'imageUrl': 'https://upload.wikimedia.org/wikipedia/commons/8/8e/Marjaryasana-Bitilasana.gif'
  //     },
  //     {
  //       'name': 'Child\'s Pose',
  //       'reps': 'لمدة 60 ثانية',
  //       'durationInSeconds': 60,
  //       'imageUrl': 'https://upload.wikimedia.org/wikipedia/commons/5/54/Childs-Pose.gif'
  //     },
  //   ]
  // },
];

class HomeScreen extends StatelessWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text('التمارين',style: TextStyle(color: Color(0xFFF9F9F9)),),
        backgroundColor: const Color(0xFFA8003F),
      ),
      // 💡 ودجت متوسط: GridView.builder لعرض شبكة
      body: GridView.builder(
        padding: const EdgeInsets.all(10),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2, // عمودين
          crossAxisSpacing: 10,
          mainAxisSpacing: 10,
          childAspectRatio: 0.8, // نسبة العرض للارتفاع
        ),
        itemCount: workoutList.length,
        itemBuilder: (context, index) {
          final workout = workoutList[index];
          
          // 💡 ودجت متوسط: Card
          return Card(
            shadowColor: Color(0xFFE82E51),
            elevation: 4,
            child: InkWell( // لجعل البطاقة قابلة للضغط
              onTap: () {
                // 💡 "الربط": الانتقال لشاشة التفاصيل وإرسال بيانات التمرين
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => WorkoutDetailScreen(workout: workout),
                  ),
                );
              },
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(workout['icon'] as IconData, size: 50, color: const Color(0xFFA8003F)),
                  const SizedBox(height: 10),
                  Text(
                    workout['name'] as String,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 5),
                  Text(
                    workout['level'] as String,
                    style: const TextStyle(fontWeight: FontWeight.bold,color: Color(0xFFE82E51),),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}