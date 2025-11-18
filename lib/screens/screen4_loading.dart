import 'dart:async';
import 'package:flutter/material.dart';
import 'main_app_screen.dart';

class Screen4Loading extends StatefulWidget {
  const Screen4Loading({super.key});

  @override
  State<Screen4Loading> createState() => _Screen4LoadingState();
}

class _Screen4LoadingState extends State<Screen4Loading> {

  @override
  void initState() {
    super.initState();
    _startLoadingAndNavigate();
  }

  void _startLoadingAndNavigate() {
    Timer(const Duration(seconds: 4), () {
      Navigator.of(context).pushAndRemoveUntil(
        MaterialPageRoute(builder: (context) => const MainAppScreen()),
        (Route<dynamic> route) => false,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: theme.primaryColorDark, 
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircularProgressIndicator(
              valueColor: AlwaysStoppedAnimation<Color>(theme.colorScheme.onPrimary),
            ),
            const SizedBox(height: 24),
            Text(
              'AI đang tính toán...',
              style: theme.textTheme.titleLarge?.copyWith(color: theme.colorScheme.onPrimary), 
            ),
            const SizedBox(height: 8),
            Text(
              'Đang tạo bài tập và thực đơn phù hợp cho bạn',
              textAlign: TextAlign.center,
              style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onPrimary.withOpacity(0.7)),
            ),
          ],
        ),
      ),
    );
  }
}