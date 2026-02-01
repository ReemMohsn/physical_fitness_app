import 'package:flutter/material.dart';
import 'package:flutter/services.dart'; // نحتاجها لاستخدام input formatters

class BmiScreen extends StatefulWidget {
  const BmiScreen({Key? key}) : super(key: key);

  @override
  _BmiScreenState createState() => _BmiScreenState();
}

class _BmiScreenState extends State<BmiScreen> {
  // 💡 1. إنشاء مفتاح للفورم (Form Key)
  // هذا المفتاح سيعطينا وصولاً لحالة الفورم للتحقق من الحقول
  final _formKey = GlobalKey<FormState>();

  final _heightController = TextEditingController();
  final _weightController = TextEditingController();

  String _result = 'الرجاء إدخال الطول والوزن';
  String _classification = ''; // 💡 المتغير الجديد لتخزين تصنيف BMI
  Color _classificationColor =
      Colors.black; // 💡 المتغير الجديد لتخزين لون التصنيف

  // 💡 دالة لتحديد التصنيف بناءً على قيمة BMI
  String _getBmiClassification(double bmi) {
    if (bmi < 16.0) {
      return 'نقص شديد في الوزن';
    } else if (bmi >= 16.0 && bmi <= 18.4) {
      return 'نقص في الوزن';
    } else if (bmi >= 18.5 && bmi <= 24.9) {
      return 'الوزن الطبيعي';
    } else if (bmi >= 25.0 && bmi <= 29.9) {
      return 'زيادة في الوزن';
    } else if (bmi >= 30.0 && bmi <= 34.9) {
      return 'السمنة (الدرجة الأولى)';
    } else if (bmi >= 35.0 && bmi <= 39.9) {
      return 'السمنة (الدرجة الثانية)';
    } else {
      // bmi >= 40.0
      return 'السمنة (الدرجة الثالثة)';
    }
  }

  // 💡 دالة لإرجاع لون مناسب لكل تصنيف
  Color _getClassificationColor(String classification) {
    if (classification.contains('نقص شديد')) {
      return Colors.blue.shade900;
    } else if (classification.contains('نقص في الوزن')) {
      return Colors.blue.shade700;
    } else if (classification.contains('الطبيعي')) {
      return Colors.green.shade700;
    } else if (classification.contains('زيادة')) {
      return Colors.orange.shade700;
    } else if (classification.contains('السمنة')) {
      return Colors.red.shade700;
    }
    return Colors.black;
  }

  void _calculateBmi() {
    // 💡 2. التحقق من الفورم أولاً
    // .validate() ستقوم بتشغيل كل دوال "validator" في الحقول
    if (_formKey.currentState!.validate()) {
      // .validate() رجعت "true"، يعني كل الحقول صالحة
      final double height = double.parse(_heightController.text);
      final double weight = double.parse(_weightController.text);

      double heightInMeters = height / 100;
      double bmi = weight / (heightInMeters * heightInMeters);

      // 💡 تحديد التصنيف واللون
      final String classification = _getBmiClassification(bmi);
      final Color classificationColor = _getClassificationColor(classification);

      setState(() {
        _result = 'مؤشر كتلة الجسم: ${bmi.toStringAsFixed(1)}';
        _classification = classification; // تحديث التصنيف
        _classificationColor = classificationColor; // تحديث اللون
      });
    } else {
      // .validate() رجعت "false"، يعني هناك حقل غير صالح
      setState(() {
        _result = 'الرجاء تصحيح الأخطاء في الحقول';
         _classification = ''; // مسح التصنيف في حالة الخطأ
        _classificationColor = Colors.black;
      });
    }
  }

  @override
  void dispose() {
    _heightController.dispose();
    _weightController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          'حاسبة مؤشر كتلة الجسم (BMI)',
          style: TextStyle(color: Color(0xFFF9F9F9)),
        ),
        backgroundColor: const Color(0xFFA8003F),
        foregroundColor: const Color(0xFFF9F9F9),
      ),
      // 💡 3. استخدام ودجت Form وتعيين المفتاح
      body: Form(
        key: _formKey,
        child: SingleChildScrollView(
          // لتجنب خطأ المساحة عند ظهور الكيبورد
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              TextFormField(
                controller: _heightController,
                keyboardType: TextInputType.number, // لوحة مفاتيح أرقام
                // 💡 5. فلتر لإجبار إدخال الأرقام فقط
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                // 💡 6. دالة التحقق (Validator)
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'حقل الطول مطلوب'; // رسالة الخطأ
                  }
                  return null; // يعني القيمة صالحة
                },
                decoration: InputDecoration(
                  fillColor: Color.fromARGB(255, 247, 247, 247),
                  filled: true,
                  isDense: true,
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 12,
                  ),
                  hintText: 'الطول (سم)',
                  hintStyle: const TextStyle(
                    color: Color.fromARGB(255, 182, 181, 181),
                    fontSize: 15,
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: const BorderSide(
                      color: Color.fromARGB(255, 182, 182, 182),
                      width: 1.5,
                    ),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: const BorderSide(
                      color: Color(0xFFEE5C74),
                      width: 1.5,
                    ),
                  ),
                  errorBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: const BorderSide(color: Colors.red, width: 1.5),
                  ),

                  errorStyle: const TextStyle(color: Colors.red, fontSize: 12),
                ),
                style: const TextStyle(fontSize: 16),
              ),

              const SizedBox(height: 20),
              TextFormField(
                controller: _weightController,
                keyboardType: TextInputType.number,
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'حقل الوزن مطلوب';
                  }
                  return null;
                },
                decoration: InputDecoration(
                  fillColor: Color.fromARGB(255, 247, 247, 247),
                  filled: true,
                  isDense: true,
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 12,
                  ),
                  hintText: 'الوزن (كجم)',
                  hintStyle: const TextStyle(
                    color: Color(0xFFC8C8C8),
                    fontSize: 15,
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: const BorderSide(
                      color: Color.fromARGB(255, 182, 182, 182),
                      width: 1.5,
                    ),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: const BorderSide(
                      color: Color(0xFFEE5C74),
                      width: 1.5,
                    ),
                  ),
                  errorBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: const BorderSide(color: Colors.red, width: 1.5),
                  ),

                  errorStyle: const TextStyle(color: Colors.red, fontSize: 12),
                ),
                style: const TextStyle(fontSize: 16),
              ),

              const SizedBox(height: 30),

              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color(0xFFA8003F),
                  padding: const EdgeInsets.symmetric(vertical: 15),
                ),
                onPressed: _calculateBmi,
                child: const Text(
                  'احسب',
                  style: TextStyle(color: Color(0xFFF9F9F9), fontSize: 15),
                ),
              ),

              const SizedBox(height: 30),
              Text(
                _result,

                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
               if (_classification.isNotEmpty) ...[
                const SizedBox(height: 10),
                const Text(
                  'تصنيف الحالة:',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
                ),
                const SizedBox(height: 5),
                Text(
                  _classification,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w800,
                    color: _classificationColor, // استخدام اللون المخصص
                  ),
                ),
              ]
            ],
          ),
        ),
      ),
    );
  }
}
