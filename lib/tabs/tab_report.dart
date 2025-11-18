import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import '../theme/app_theme.dart';

class TabReport extends StatelessWidget {
  const TabReport({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Báo cáo'),
          bottom: TabBar(
            tabs: const [
              Tab(text: 'Tuần'),
              Tab(text: 'Tháng'),
              Tab(text: 'Năm'),
            ],
            indicatorColor: Theme.of(context).primaryColor,
            labelColor: Theme.of(context).primaryColor,
            unselectedLabelColor: Colors.grey,
          ),
        ),
        body: const TabBarView(
          children: [
            ReportView(period: 'Tuần'),
            ReportView(period: 'Tháng'),
            ReportView(period: 'Năm'),
          ],
        ),
      ),
    );
  }
}

class ReportView extends StatelessWidget {
  final String period;
  const ReportView({super.key, required this.period});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<AppColorExtension>()!;
    final primaryColor = Theme.of(context).primaryColor;

    // Dữ liệu mẫu cho biểu đồ
    final List<double> weeklyData = [10, 25, 15, 40, 30, 50, 20];

    return ListView(
      padding: const EdgeInsets.all(16.0),
      children: [
        Text(
          'Tổng quan $period này',
          style: Theme.of(
            context,
          ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 16),

        // 1. Các thẻ thống kê
        GridView.count(
          crossAxisCount: 2,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          childAspectRatio: 1.8,
          children: [
            _buildStatCard('Tổng buổi tập', '8', colors.accentCool!),
            _buildStatCard('Tổng thời gian', '3h 20m', colors.accentWarm!),
            _buildStatCard('Calo tiêu thụ', '1,250', Colors.red.shade400),
            _buildStatCard('Cân nặng', '65.2 kg', primaryColor),
          ],
        ),
        const SizedBox(height: 24),

        // 2. Biểu đồ
        Text(
          'Lịch sử tập luyện',
          style: Theme.of(
            context,
          ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 16),
        Container(
          height: 250,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: BarChart(
            _buildBarChartData(context, weeklyData, primaryColor),
          ),
        ),
      ],
    );
  }

  // Widget cho thẻ thống kê
  Widget _buildStatCard(String title, String value, Color color) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            title,
            style: TextStyle(fontSize: 14, color: color.withOpacity(0.9)),
          ),
          const SizedBox(height: 8),
          Text(
            value,
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
        ],
      ),
    );
  }

  // Hàm tạo dữ liệu cho BarChart
  BarChartData _buildBarChartData(
    BuildContext context,
    List<double> data,
    Color primaryColor,
  ) {
    return BarChartData(
      alignment: BarChartAlignment.spaceAround,
      maxY: data.reduce((a, b) => a > b ? a : b) * 1.2,
      barTouchData: BarTouchData(
        enabled: true,
        touchTooltipData: BarTouchTooltipData(
          tooltipBgColor: Colors.grey.shade800,
          tooltipRoundedRadius: 8,
          getTooltipItem: (group, groupIndex, rod, rodIndex) {
            return BarTooltipItem(
              '${rod.toY.toStringAsFixed(1)} phút',
              const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
            );
          },
        ),
      ),
      titlesData: FlTitlesData(
        leftTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
        topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
        rightTitles: const AxisTitles(
          sideTitles: SideTitles(showTitles: false),
        ),
        bottomTitles: AxisTitles(
          sideTitles: SideTitles(
            showTitles: true,
            reservedSize: 38,
            getTitlesWidget: (double value, TitleMeta meta) {
              final style = TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 14,
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              );
              String text;
              switch (value.toInt()) {
                case 0:
                  text = 'T2';
                  break;
                case 1:
                  text = 'T3';
                  break;
                case 2:
                  text = 'T4';
                  break;
                case 3:
                  text = 'T5';
                  break;
                case 4:
                  text = 'T6';
                  break;
                case 5:
                  text = 'T7';
                  break;
                case 6:
                  text = 'CN';
                  break;
                default:
                  text = '';
              }
              return SideTitleWidget(
                axisSide: meta.axisSide,
                child: Text(text, style: style),
              );
            },
          ),
        ),
      ),
      borderData: FlBorderData(show: false),
      gridData: const FlGridData(show: false),
      barGroups: data
          .asMap()
          .entries
          .map(
            (entry) => BarChartGroupData(
              x: entry.key,
              barRods: [
                BarChartRodData(
                  toY: entry.value,
                  color: primaryColor,
                  width: 16,
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(4),
                    topRight: Radius.circular(4),
                  ),
                ),
              ],
            ),
          )
          .toList(),
    );
  }
}
