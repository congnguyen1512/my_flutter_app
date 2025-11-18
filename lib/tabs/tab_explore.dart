import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../theme/app_icons.dart';

class TabExplore extends StatelessWidget {
  const TabExplore({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Khám phá'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          // 1. Thanh tìm kiếm
          _buildSearchField(context),
          const SizedBox(height: 24),

          // 2. Banner nổi bật
          _buildFeaturedCard(context),
          const SizedBox(height: 24),

          // 3. Danh mục
          _buildSectionTitle(context, 'Danh mục', null),
          const SizedBox(height: 12),
          _buildCategoryList(),
          const SizedBox(height: 24),

          // 4. Các bài tập mới
          _buildSectionTitle(context, 'Bài tập mới', () {}),
          const SizedBox(height: 12),
          _buildWorkoutList(),
        ],
      ),
    );
  }

  // Widget cho thanh tìm kiếm
  Widget _buildSearchField(BuildContext context) {
    return TextField(
      decoration: InputDecoration(
        hintText: 'Tìm bài tập, kế hoạch...',
        prefixIcon: const Icon(Icons.search),
        contentPadding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: Theme.of(context).colorScheme.surfaceVariant),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: Theme.of(context).colorScheme.surfaceVariant),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: Theme.of(context).primaryColor, width: 2),
        ),
      ),
    );
  }

  // Widget cho banner nổi bật
  Widget _buildFeaturedCard(BuildContext context) {
    final colors = Theme.of(context).extension<AppColorExtension>()!;
    return Container(
      padding: const EdgeInsets.all(20),
      height: 160,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        gradient: LinearGradient(
          colors: [colors.accentWarm!.withOpacity(0.8), colors.accentWarm!],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        boxShadow: [
          BoxShadow(
            color: colors.accentWarm!.withOpacity(0.3),
            blurRadius: 10,
            offset: const Offset(0, 5),
          )
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'THỬ THÁCH 7 NGÀY',
            style: TextStyle(
              color: Colors.white,
              fontSize: 14,
              fontWeight: FontWeight.bold,
              letterSpacing: 1.1,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Giảm mỡ bụng cấp tốc',
            style: TextStyle(
              color: Colors.white,
              fontSize: 22,
              fontWeight: FontWeight.w800,
            ),
          ),
          const Spacer(),
          FilledButton(
            onPressed: () {},
            style: FilledButton.styleFrom(
              backgroundColor: Colors.white,
              foregroundColor: colors.accentWarm,
            ),
            child: const Text('Bắt đầu ngay'),
          )
        ],
      ),
    );
  }

  // Widget cho tiêu đề các mục
  Widget _buildSectionTitle(BuildContext context, String title, VoidCallback? onSeeAll) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
        ),
        if (onSeeAll != null)
          TextButton(
            onPressed: onSeeAll,
            child: const Text('Xem tất cả'),
          ),
      ],
    );
  }

  // Widget cho danh sách danh mục (ngang)
  Widget _buildCategoryList() {
    final categories = [
      {'name': 'Tăng cơ', 'icon': AppIcons.pushup, 'color': Colors.orange},
      {'name': 'Giảm mỡ', 'icon': Icons.local_fire_department_rounded, 'color': Colors.red},
      {'name': 'Yoga', 'icon': Icons.self_improvement_rounded, 'color': Colors.purple},
      {'name': 'Cardio', 'icon': Icons.directions_run_rounded, 'color': Colors.blue},
    ];

    return SizedBox(
      height: 100,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: categories.length,
        itemBuilder: (context, index) {
          final category = categories[index];
          return Container(
            width: 100,
            margin: const EdgeInsets.only(right: 12),
            decoration: BoxDecoration(
              color: (category['color'] as Color).withOpacity(0.1),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(category['icon'] as IconData, color: category['color'] as Color, size: 30),
                const SizedBox(height: 8),
                Text(
                  category['name'] as String,
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    color: (category['color'] as Color).withOpacity(0.9),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  // Widget cho danh sách bài tập (ngang)
  Widget _buildWorkoutList() {
    return SizedBox(
      height: 180,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: 3,
        itemBuilder: (context, index) {
          return Container(
            width: 140,
            margin: const EdgeInsets.only(right: 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  height: 140,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    // Giả lập ảnh
                    image: const DecorationImage(
                      image: NetworkImage('https://images.unsplash.com/photo-1571019613454-1cb2f99b2d8b?fit=crop&w=140&q=80'),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Tập Tay 10 phút',
                  style: TextStyle(fontWeight: FontWeight.w600),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}