import 'package:flutter/material.dart';
import '../theme/app_icons.dart';
import '../theme/app_theme.dart';
import '../screens/training_plan_page.dart';
// THAY THẾ DÒNG NÀY:
import '../screens/diet_plan_list_page.dart'; // <-- Import file mới 14a

class TabHome extends StatelessWidget {
  const TabHome({super.key});

  @override
  Widget build(BuildContext context) {
    final AppColorExtension colors = Theme.of(
      context,
    ).extension<AppColorExtension>()!;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Trang chủ'),
        actions: [
          IconButton(icon: const Icon(AppIcons.notification), onPressed: () {}),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          const Text(
            'Chào mừng trở lại!',
            style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 4),
          Text(
            'Kế hoạch hôm nay của bạn:',
            style: TextStyle(
              fontSize: 16,
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 24),

          // Card Bài tập
          InkWell(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const TrainingPlanPage(),
                ),
              );
            },
            borderRadius: BorderRadius.circular(16),
            child: _buildSectionCard(
              context,
              title: 'Bài tập hôm nay',
              icon: AppIcons.workout,
              color: colors.accentWarm!,
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Bài tập ngực & tay',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
                  ),
                  SizedBox(height: 8),
                  Text('3 bài tập - 30 phút'),
                  SizedBox(height: 16),
                  LinearProgressIndicator(
                    value: 0.2,
                    minHeight: 6,
                    borderRadius: BorderRadius.all(Radius.circular(4)),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),

          // === SỬA PHẦN THỰC ĐƠN ===
          InkWell(
            onTap: () {
              // Đi đến trang Kế hoạch (Danh sách 5 ngày - 14a)
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const DietPlanListPage(),
                ),
              );
            },
            borderRadius: BorderRadius.circular(16),
            child: _buildSectionCard(
              context,
              title: 'Thực đơn theo ngày',
              icon: AppIcons.meal,
              color: colors.accentCool!,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildMealItem('Bữa sáng', 'Yến mạch và hoa quả'),
                  const Divider(),
                  _buildMealItem('Bữa trưa', 'Ức gà và rau củ luộc'),
                  const Divider(),
                  _buildMealItem('Bữa tối', 'Cá hồi áp chảo và salad'),
                ],
              ),
            ),
          ),
          // === KẾT THÚC SỬA ===
        ],
      ),
    );
  }

  // ... (Các hàm helper _buildSectionCard và _buildMealItem giữ nguyên)
  Widget _buildSectionCard(
    BuildContext context, {
    required String title,
    required IconData icon,
    required Color color,
    required Widget child,
  }) {
    return Card(
      elevation: 2,
      shadowColor: Colors.black.withOpacity(0.1),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, color: color, size: 20),
                const SizedBox(width: 8),
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: color,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            child,
          ],
        ),
      ),
    );
  }

  Widget _buildMealItem(String mealTitle, String mealDescription) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            mealTitle,
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
          ),
          Text(
            mealDescription,
            style: const TextStyle(fontSize: 16, color: Colors.black54),
          ),
        ],
      ),
    );
  }
}
