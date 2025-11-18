import 'package:flutter/material.dart';
import '../tabs/tab_home.dart';
import '../tabs/tab_explore.dart';
import '../tabs/tab_report.dart';
import '../tabs/tab_ai_chat.dart';
import '../theme/app_icons.dart';
import '../tabs/tab_profile.dart';

class MainAppScreen extends StatefulWidget {
  const MainAppScreen({super.key});

  @override
  State<MainAppScreen> createState() => _MainAppScreenState();
}

class _MainAppScreenState extends State<MainAppScreen> {
  int _selectedIndex = 0;

  static const List<Widget> _widgetOptions = <Widget>[
    TabHome(),
    TabExplore(),
    TabReport(),
    TabAIChat(),
    TabProfile(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(child: _widgetOptions.elementAt(_selectedIndex)),

      bottomNavigationBar: BottomNavigationBar(
        // Màu sắc được tự động lấy từ BottomNavigationBarTheme trong app_theme.dart
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: Icon(AppIcons.home),
            label: 'Trang chủ',
          ),
          BottomNavigationBarItem(
            icon: Icon(AppIcons.explore),
            label: 'Khám phá',
          ),
          BottomNavigationBarItem(
            icon: Icon(AppIcons.report),
            label: 'Báo cáo',
          ),
          BottomNavigationBarItem(
            icon: Icon(AppIcons.aiChat),
            label: 'AI Chat',
          ),
          BottomNavigationBarItem(
            icon: Icon(AppIcons.profile),
            label: 'Cá nhân',
          ),
        ],
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
      ),
    );
  }
}
