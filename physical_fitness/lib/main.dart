import 'package:flutter/material.dart';
import 'app_shell.dart'; // استدعاء الواجهة الرئيسية

void main() {
  runApp(const FitnessApp());
}

class FitnessApp extends StatelessWidget {
  const FitnessApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Fitness App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        // // 1. اللون الأساسي: الأحمر الداكن المائل للوردي
        primarySwatch: const MaterialColor(0xFFA8003F, <int, Color>{
          50: Color(0xFFFDE5EB),
          100: Color(0xFFF9B8C8),
          200: Color(0xFFF38A9D),
          300: Color(0xFFEE5C74),
          400: Color(0xFFE82E51),
          500: Color(0xFFA8003F), // القيمة الأساسية
          600: Color(0xFF980037),
          700: Color(0xFF80002F),
          800: Color(0xFF670027),
          900: Color(0xFF4C001C),
        }),
        // // 2. لون التباين (الذهبي/الكهرماني)
        // colorScheme: ColorScheme.fromSwatch(
        //   primarySwatch: const MaterialColor(0xFFA8003F, <int, Color>{
        //     500: Color(0xFFA8003F),
        //   }),
        //   accentColor: const Color(0xFFFFC107), // لون التمييز
        // ),
        // 3. الخط العربي المقترح
        fontFamily:
            'ElMessiri', // يجب التأكد من إضافة هذا الخط إلى ملف pubspec.yaml
        // 4. لون الخلفية
        scaffoldBackgroundColor: const Color(0xFFF9F9F9),

        // // 5. لون الخطوط العامة
        textTheme: const TextTheme(
          bodyLarge: TextStyle(color: Color(0xFF333333)),
        ),
        //   bodyMedium: TextStyle(color: Color(0xFF333333)),
        //   headlineLarge: TextStyle(color: Color(0xFF333333)),
        //   headlineMedium: TextStyle(color: Color(0xFF333333)),
        // ),
      ),
      home: const AppShell(), // البدء بالواجهة الرئيسية (الحاوية)
    );
  }
}
