import 'package:flutter/material.dart';
import 'home_screen.dart';
import 'bmi_screen.dart';

class AppShell extends StatefulWidget {
  const AppShell({Key? key}) : super(key: key);

  @override
  _AppShellState createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  // 💡 "الحالة" (State): تتبع الصفحة المختارة
  int _selectedIndex = 0;

  // قائمة الشاشات (Tabs)
  static const List<Widget> _pages = <Widget>[
    HomeScreen(), // شاشة التمارين
    BmiScreen(),  // شاشة حاسبة BMI
  ];

  // 💡 "الفنكشن": يتم استدعاؤها عند الضغط على أي تاب
  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        // 💡 ودجت متوسط: IndexedStack يحافظ على حالة الشاشات عند التنقل
        child: IndexedStack(
          index: _selectedIndex,
          children: _pages,
        ),
      ),
      // 💡 ودجت متوسط: شريط التنقل السفلي (هذا هو الربط)
      bottomNavigationBar: BottomNavigationBar(
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: Icon(Icons.fitness_center),
            label: 'التمارين',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.calculate),
            label: 'حاسبة BMI',
          ),
        ],
        currentIndex: _selectedIndex,
        // backgroundColor: const Color(0xFFA8003F),
        selectedItemColor: const Color(0xFFA8003F),
        onTap: _onItemTapped, // 💡 استدعاء الفنكشن عند الضغط
      ),
    );
  }
}