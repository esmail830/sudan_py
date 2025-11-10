// main.dart
/// نقطة الدخول وتكوين التطبيق لعرض مثال Sudan Pay.
///
/// جذر التطبيق هو `MaterialApp` بسيط يضبط الثيم ويعرض `LoginPage` كالشاشة
/// الأولى. تمت إزالة مثال العداد الافتراضي للحفاظ على وضوح الملف وصغر حجمه.
import 'package:flutter/material.dart';
import 'screens/login_page.dart';

void main() {
  runApp(const MyApp());
}

/// ويدجت التطبيق الأعلى (الجذر).
///
/// يحتفظ بالإعدادات بسيطة: يلغي شارة الـ debug ويحدد لونًا أساسيًا موحدًا
/// ليضمن اتساق الثيم عبر التطبيق.
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Sudan Pay',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue.shade700),
        useMaterial3: true,
      ),
      home: const LoginPage(),
    );
  }
}
