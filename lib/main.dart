import 'package:flutter/material.dart';
import 'theme/app_theme.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyPrivateSchoolApp());
}

class MyPrivateSchoolApp extends StatelessWidget {
  const MyPrivateSchoolApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'مدرستي الخاصة',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      home: Directionality(
        textDirection: TextDirection.rtl,
        child: Scaffold(
          appBar: AppBar(
            backgroundColor: const Color(0xFFFFE5EC),
            title: const Text(
              'مدرستي الخاصة',
              style: TextStyle(fontWeight: FontWeight.w800),
            ),
          ),
          body: const Center(
            child: Padding(
              padding: EdgeInsets.all(20),
              child: Text(
                'أهلاً بك في مدرستي الخاصة\nتم ضبط البنية بنجاح!',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.w800),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
