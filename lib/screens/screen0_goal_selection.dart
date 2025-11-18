import 'package:flutter/material.dart';
import 'package:ai_health_app/screens/screen1_level.dart';
import 'package:ai_health_app/theme/app_colors.dart';
import 'package:ai_health_app/theme/app_icons.dart';

class Screen0GoalSelection extends StatefulWidget {
  const Screen0GoalSelection({Key? key}) : super(key: key);

  @override
  State<Screen0GoalSelection> createState() => _Screen0GoalSelectionState();
}

class _Screen0GoalSelectionState extends State<Screen0GoalSelection> {
  // Biến để lưu trữ lựa chọn, 0: giảm cân, 1: tăng cơ, 2: giữ dáng
  int? _selectedGoal;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mục tiêu của bạn'),
        // === SỬA CHỖ NÀY ===
        // Xóa dòng automaticallyImplyLeading: false để nút Back tự động xuất hiện
        // khi đi từ trang Profile
        // === KẾT THÚC SỬA ===
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'Mục tiêu của bạn là gì?',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
                fontSize: 24,
              ),
            ),
            const SizedBox(height: 16),
            Text(
              'Chọn một mục tiêu để chúng tôi cá nhân hóa kế hoạch.',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyLarge,
            ),
            const SizedBox(height: 40),

            // Các lựa chọn mục tiêu
            _buildGoalCard(
              context: context,
              icon: Icons.monitor_weight_outlined,
              title: 'Giảm cân',
              iconColor: AppColors.accentCool, // Xanh dương
              isSelected: _selectedGoal == 0,
              onTap: () => setState(() => _selectedGoal = 0),
            ),
            const SizedBox(height: 16),
            _buildGoalCard(
              context: context,
              icon: AppIcons.pushup,
              title: 'Xây dựng cơ bắp',
              iconColor: AppColors.accentWarm, // Cam
              isSelected: _selectedGoal == 1,
              onTap: () => setState(() => _selectedGoal = 1),
            ),
            const SizedBox(height: 16),
            _buildGoalCard(
              context: context,
              icon: Icons.self_improvement,
              title: 'Giữ dáng',
              iconColor: AppColors.primary, // Xanh Teal
              isSelected: _selectedGoal == 2,
              onTap: () => setState(() => _selectedGoal = 2),
            ),

            // Đẩy nút xuống dưới cùng
            const Spacer(),

            // Nút Tiếp tục (dùng màu Xanh Teal)
            ElevatedButton(
              onPressed: _selectedGoal == null
                  ? null // Vô hiệu hóa nút nếu chưa chọn
                  : () {
                      // CHUYỂN ĐẾN FLOW 4 (Screen1Level)
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const Screen1Level(),
                        ),
                      );
                    },
              style: ElevatedButton.styleFrom(
                disabledBackgroundColor: Colors.grey.shade300,
              ),
              child: const Text('Tiếp tục'),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  // Widget tùy chỉnh cho thẻ lựa chọn
  Widget _buildGoalCard({
    required BuildContext context,
    required IconData icon,
    required String title,
    required Color iconColor,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: AppColors.backgroundInput,
          borderRadius: BorderRadius.circular(16),
          border: isSelected
              ? Border.all(color: iconColor, width: 2.5)
              : Border.all(color: AppColors.backgroundInput, width: 2.5),
        ),
        child: Row(
          children: [
            Icon(icon, size: 36, color: iconColor),
            const SizedBox(width: 20),
            Text(
              title,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: AppColors.textPrimary,
              ),
            ),
            const Spacer(),
            if (isSelected) Icon(Icons.check_circle, color: iconColor),
          ],
        ),
      ),
    );
  }
}
