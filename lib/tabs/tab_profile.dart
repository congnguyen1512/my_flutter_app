import 'package:flutter/material.dart';
import '../theme/app_icons.dart';
import '../theme/app_theme.dart';
// THÊM IMPORT NÀY:
import 'package:ai_health_app/screens/screen0_goal_selection.dart';

class TabProfile extends StatelessWidget {
  const TabProfile({super.key});

  @override
  Widget build(BuildContext context) {
    final AppColorExtension colors = Theme.of(
      context,
    ).extension<AppColorExtension>()!;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Thông tin cá nhân')),
      body: ListView(
        padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 16),
        children: [
          ListTile(
            leading: Icon(
              AppIcons.editProfile,
              color: textTheme.bodyLarge?.color,
            ),
            title: Text(
              'Chỉnh sửa hồ sơ',
              style: textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w500),
            ),
            trailing: const Icon(Icons.arrow_forward_ios, size: 16),
            onTap: () {},
          ),

          // === THÊM NÚT MỚI TẠI ĐÂY ===
          ListTile(
            leading: Icon(AppIcons.target, color: textTheme.bodyLarge?.color),
            title: Text(
              'Thay đổi mục tiêu',
              style: textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w500),
            ),
            trailing: const Icon(Icons.arrow_forward_ios, size: 16),
            onTap: () {
              // Chuyển đến Flow 3 (Chọn mục tiêu)
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const Screen0GoalSelection(),
                ),
              );
            },
          ),

          // === KẾT THÚC THÊM ===
          const Divider(),
          ListTile(
            leading: Icon(AppIcons.settings, color: textTheme.bodyLarge?.color),
            title: Text(
              'Cài đặt',
              style: textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w500),
            ),
            trailing: const Icon(Icons.arrow_forward_ios, size: 16),
            onTap: () {},
          ),
          const SizedBox(height: 40),
          ListTile(
            leading: Icon(AppIcons.logout, color: colors.danger),
            title: Text(
              'Đăng xuất',
              style: textTheme.bodyLarge?.copyWith(
                fontWeight: FontWeight.w500,
                color: colors.danger,
              ),
            ),
            tileColor: colors.dangerBackground,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            onTap: () {
              // Quay về màn hình đầu tiên (LoginPage)
              Navigator.of(context).popUntil((route) => route.isFirst);
            },
          ),
        ],
      ),
    );
  }
}
