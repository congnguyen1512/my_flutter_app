import 'package:flutter/material.dart';
import '../theme/app_colors.dart'; // Dùng AppColors mới
import '../theme/app_theme.dart'; // Dùng AppTheme mới

class TrainingPlanPage extends StatelessWidget {
  const TrainingPlanPage({Key? key}) : super(key: key);

  final List<Map<String, String>> workouts = const [
    {"title": "Cardio nhẹ nhàng", "duration": "30 phút", "level": "Cơ bản"},
    {"title": "Tập bụng 15 phút", "duration": "15 phút", "level": "Trung bình"},
    {"title": "Yoga buổi sáng", "duration": "20 phút", "level": "Mọi cấp độ"},
    {"title": "Full body Strength", "duration": "45 phút", "level": "Nâng cao"},
  ];

  @override
  Widget build(BuildContext context) {
    // Lấy màu từ theme mới
    final AppColorExtension colors = Theme.of(
      context,
    ).extension<AppColorExtension>()!;

    return Scaffold(
      backgroundColor: AppColors.backgroundInput, // Nền xám nhạt
      appBar: AppBar(
        title: const Text('Kế hoạch Luyện tập'),
        backgroundColor: colors.accentWarm, // Cam (Năng lượng)
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            backgroundColor: AppColors.backgroundInput,
            expandedHeight: 150,
            floating: true,
            pinned: false,
            flexibleSpace: FlexibleSpaceBar(
              titlePadding: const EdgeInsets.only(left: 24, bottom: 16),
              title: Text(
                'Kế hoạch của bạn',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  color: AppColors.textPrimary, // Màu chữ đậm
                  fontSize: 22,
                ),
              ),
              centerTitle: false,
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.all(16.0),
            sliver: SliverList(
              delegate: SliverChildBuilderDelegate((context, index) {
                final workout = workouts[index];
                return Card(
                  elevation: 2,
                  shadowColor: Colors.black.withOpacity(0.1),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                  margin: const EdgeInsets.only(bottom: 16),
                  child: InkWell(
                    onTap: () {
                      print('Mở bài tập: ${workout["title"]}');
                    },
                    borderRadius: BorderRadius.circular(15),
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Row(
                        children: [
                          CircleAvatar(
                            backgroundColor: colors.accentWarm!.withOpacity(
                              0.1,
                            ), // Nền Cam nhạt
                            radius: 28,
                            child: Icon(
                              Icons.run_circle_outlined,
                              size: 30,
                              color: colors.accentWarm, // Icon Cam
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  workout["title"]!,
                                  style: const TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.w600,
                                    color: AppColors.textPrimary,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  '${workout["duration"]} • ${workout["level"]}',
                                  style: TextStyle(
                                    fontSize: 14,
                                    color: Colors.grey.shade600,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const Icon(
                            Icons.arrow_forward_ios,
                            color: Colors.grey,
                            size: 18,
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              }, childCount: workouts.length),
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          print('Tạo kế hoạch mới');
        },
        icon: const Icon(Icons.add_circle_outline, color: Colors.white),
        label: const Text(
          'Tạo kế hoạch mới',
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: colors.accentWarm, // Cam
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }
}
