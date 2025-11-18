import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

class MealDetailPage extends StatelessWidget {
  // Chúng ta sẽ nhận dữ liệu món ăn qua constructor
  final Map<String, dynamic> mealData;

  const MealDetailPage({Key? key, required this.mealData}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Lấy dữ liệu từ map
    final String name = mealData['name'];
    final List<String> ingredients = mealData['ingredients'];
    final List<String> instructions = mealData['instructions'];

    return Scaffold(
      backgroundColor: AppColors.backgroundInput, // Nền xám nhạt
      appBar: AppBar(
        title: Text(name),
        backgroundColor: AppColors.primary, // Xanh Teal
        foregroundColor: Colors.white,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          // Phần Nguyên liệu
          _buildSectionTitle(context, 'Nguyên liệu'),
          _buildIngredientsCard(ingredients),
          const SizedBox(height: 24),

          // Phần Công thức
          _buildSectionTitle(context, 'Công thức nấu'),
          _buildInstructionsCard(instructions),
        ],
      ),
    );
  }

  // Widget cho tiêu đề mục
  Widget _buildSectionTitle(BuildContext context, String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: Text(
        title,
        style: Theme.of(context).textTheme.titleLarge?.copyWith(
          fontWeight: FontWeight.bold,
          color: AppColors.textPrimary,
        ),
      ),
    );
  }

  // Widget cho thẻ Nguyên liệu
  Widget _buildIngredientsCard(List<String> ingredients) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: ingredients.map((item) {
            return Padding(
              padding: const EdgeInsets.symmetric(vertical: 8.0),
              child: Row(
                children: [
                  const Icon(
                    Icons.check_circle_outline,
                    color: AppColors.primary,
                    size: 20,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(item, style: const TextStyle(fontSize: 16)),
                  ),
                ],
              ),
            );
          }).toList(),
        ),
      ),
    );
  }

  // Widget cho thẻ Công thức
  Widget _buildInstructionsCard(List<String> instructions) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ListView.separated(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: instructions.length,
          separatorBuilder: (context, index) => const Divider(height: 24),
          itemBuilder: (context, index) {
            return Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '${index + 1}.',
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: AppColors.primary,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    instructions[index],
                    style: const TextStyle(fontSize: 16, height: 1.5),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
