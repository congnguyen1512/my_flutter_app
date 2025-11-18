import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../theme/app_icons.dart';
import 'meal_detail_page.dart'; // Import trang chi tiết

class DietMealListPage extends StatelessWidget {
  final String dayTitle; // Nhận tiêu đề (ví dụ: "Ngày 1")

  DietMealListPage({Key? key, required this.dayTitle}) : super(key: key);

  // --- DỮ LIỆU GIẢ (PLACEHOLDER DATA) ---
  // Mỗi món ăn giờ sẽ có thêm công thức
  static const Map<String, dynamic> breakfastData = {
    'name': 'Bữa sáng: Trứng ốp la và bánh mì đen',
    'calories': '250 kcal',
    'ingredients': [
      '2 quả trứng',
      '2 lát bánh mì đen',
      '1/2 quả bơ',
      'Muối, tiêu',
    ],
    'instructions': [
      'Làm nóng chảo, cho một ít dầu oliu.',
      'Đập trứng vào chảo, ốp la 3-4 phút.',
      'Nướng bánh mì đen.',
      'Cắt lát bơ, xếp lên bánh mì cùng trứng. Rắc muối tiêu và thưởng thức.',
    ],
  };

  static const Map<String, dynamic> lunchData = {
    'name': 'Bữa trưa: Salad gà nướng',
    'calories': '350 kcal',
    'ingredients': [
      '150g ức gà',
      '1/2 cây xà lách',
      '10 quả cà chua bi',
      'Dầu oliu, dấm, muối',
    ],
    'instructions': [
      'Ướp ức gà với muối, tiêu, tỏi.',
      'Nướng hoặc áp chảo ức gà đến khi chín, cắt lát.',
      'Rửa sạch rau củ, cà chua bi cắt đôi.',
      'Trộn đều gà và rau với sốt dầu dấm.',
    ],
  };

  static const Map<String, dynamic> dinnerData = {
    'name': 'Bữa tối: Cá hồi áp chảo với rau luộc',
    'calories': '450 kcal',
    'ingredients': [
      '150g cá hồi phi lê',
      '100g bông cải xanh',
      '1/2 củ cà rốt',
      'Muối, tiêu, chanh',
    ],
    'instructions': [
      'Rửa sạch, cắt khúc bông cải và cà rốt. Luộc chín tới.',
      'Ướp cá hồi với muối và tiêu.',
      'Áp chảo cá hồi trên chảo nóng, mỗi mặt 4-5 phút cho đến khi chín.',
      'Vắt chanh lên cá và ăn kèm rau củ luộc.',
    ],
  };
  // ----------------------------------------

  // Mảng chứa các bữa ăn
  final List<Map<String, dynamic>> meals = [
    breakfastData,
    lunchData,
    dinnerData,
    // Bạn có thể thêm bữa phụ nếu muốn
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundInput, // Nền xám nhạt
      appBar: AppBar(
        title: Text('Thực đơn - $dayTitle'), // Tiêu đề động
        backgroundColor: AppColors.primary, // Xanh Teal
        foregroundColor: Colors.white,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16.0),
        itemCount: meals.length,
        itemBuilder: (context, index) {
          final meal = meals[index];
          return Card(
            elevation: 2,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15),
            ),
            margin: const EdgeInsets.only(bottom: 16),
            color: AppColors.background,
            child: InkWell(
              onTap: () {
                // SỬA Ở ĐÂY: Chuyển đến trang chi tiết (14c)
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => MealDetailPage(mealData: meal),
                  ),
                );
              },
              borderRadius: BorderRadius.circular(15),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Row(
                  children: [
                    CircleAvatar(
                      backgroundColor: AppColors.primary.withOpacity(0.1),
                      radius: 28,
                      child: Icon(
                        AppIcons.meal,
                        size: 30,
                        color: AppColors.primary,
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            meal["name"]!,
                            style: const TextStyle(
                              fontSize: 17,
                              fontWeight: FontWeight.w600,
                              color: AppColors.textPrimary,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'Ước tính: ${meal["calories"]}',
                            style: TextStyle(
                              fontSize: 14,
                              color: Colors.grey.shade600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
