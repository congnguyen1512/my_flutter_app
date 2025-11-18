import 'package:flutter/material.dart';
import 'package:intl/intl.dart'; // Thư viện để format ngày tháng
import '../theme/app_colors.dart';
import 'diet_meal_list_page.dart'; // Import trang bữa ăn (14b)

class DietPlanListPage extends StatelessWidget {
  const DietPlanListPage({Key? key}) : super(key: key);

  // Hàm tạo ra 5 ngày (từ hôm nay)
  List<Map<String, String>> _generateFiveDays() {
    final List<Map<String, String>> days = [];
    final DateFormat formatter = DateFormat('dd/MM/yyyy');
    final DateTime today = DateTime.now();

    for (int i = 0; i < 5; i++) {
      final DateTime date = today.add(Duration(days: i));
      days.add({'title': 'Ngày ${i + 1}', 'date': formatter.format(date)});
    }
    return days;
  }

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> fiveDayPlan = _generateFiveDays();

    return Scaffold(
      backgroundColor: AppColors.backgroundInput, // Nền xám nhạt
      appBar: AppBar(
        title: const Text('Kế hoạch Ăn uống (5 ngày)'),
        backgroundColor: AppColors.primary, // Xanh Teal
        foregroundColor: Colors.white,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16.0),
        itemCount: fiveDayPlan.length,
        itemBuilder: (context, index) {
          final day = fiveDayPlan[index];
          return Card(
            elevation: 2,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15),
            ),
            margin: const EdgeInsets.only(bottom: 16),
            child: InkWell(
              onTap: () {
                // SỬA Ở ĐÂY: Chuyển đến trang bữa ăn (14b)
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        DietMealListPage(dayTitle: day['title']!),
                  ),
                );
              },
              borderRadius: BorderRadius.circular(15),
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 24,
                ),
                child: Row(
                  children: [
                    CircleAvatar(
                      backgroundColor: AppColors.primary.withOpacity(0.1),
                      radius: 28,
                      child: Icon(
                        Icons.calendar_today_outlined,
                        color: AppColors.primary,
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            day['title']!,
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
                              color: AppColors.textPrimary,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            day['date']!,
                            style: TextStyle(
                              fontSize: 16,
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
        },
      ),
    );
  }
}
