import 'package:flutter/material.dart';
import 'screens/login_page.dart'; // <-- Sửa ở đây
import 'theme/app_theme.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'AI Health App',
      debugShowCheckedModeBanner: false,

      // Chỉ cần gọi theme của bạn tại đây
      theme: AppTheme.lightTheme,

      home: const LoginPage(), // <-- Sửa ở đây
    );
  }
}
