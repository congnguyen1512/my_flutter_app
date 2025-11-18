import 'package:flutter/material.dart';
import 'screen2_focus.dart'; 
import '../theme/app_icons.dart'; 

class Screen1Level extends StatefulWidget {
  const Screen1Level({super.key});

  @override
  State<Screen1Level> createState() => _Screen1LevelState();
}

class _Screen1LevelState extends State<Screen1Level> {
  int? _sessionsPerWeek;
  String? _pushupAbility = '1-5'; // Giá trị mặc định
  String? _lifestyle = 'Học sinh/Sinh viên'; // Giá trị mặc định

  final List<String> _lifestyleOptions = [
    'Học sinh/Sinh viên',
    'Dân văn phòng (ít vận động)',
    'Lao động (vận động nhiều)',
    'Khác',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Hãy cho chúng tôi biết'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // 1. Bao nhiêu buổi trong tuần
            _buildSectionTitle('Bạn muốn tập bao nhiêu buổi/tuần?', AppIcons.calendar),
            Wrap(
              spacing: 12.0,
              runSpacing: 8.0,
              children: [2, 3, 4, 5].map((session) {
                final isSelected = _sessionsPerWeek == session;
                return ChoiceChip(
                  label: Text('$session buổi'),
                  selected: isSelected,
                  onSelected: (selected) {
                    setState(() {
                      _sessionsPerWeek = selected ? session : null;
                    });
                  },
                );
              }).toList(),
            ),
            const SizedBox(height: 24),

            // 2. Khả năng hít đất
            _buildSectionTitle('Khả năng hít đất của bạn?', AppIcons.pushup), 
            RadioListTile<String>(
              title: const Text('Mới bắt đầu (1-5 cái)'),
              value: '1-5',
              groupValue: _pushupAbility,
              onChanged: (value) {
                setState(() {
                  _pushupAbility = value;
                });
              },
            ),
            RadioListTile<String>(
              title: const Text('Trung bình (5-10 cái)'),
              value: '5-10',
              groupValue: _pushupAbility,
              onChanged: (value) {
                setState(() {
                  _pushupAbility = value;
                });
              },
            ),
            RadioListTile<String>(
              title: const Text('Nâng cao (>10 cái)'),
              value: '>10',
              groupValue: _pushupAbility,
              onChanged: (value) {
                setState(() {
                  _pushupAbility = value;
                });
              },
            ),
            const SizedBox(height: 24),

            // 3. Đang là...
            _buildSectionTitle('Lối sống hiện tại của bạn?', AppIcons.lifestyle), 
            DropdownButtonFormField<String>(
              value: _lifestyle,
              items: _lifestyleOptions.map((String value) {
                return DropdownMenuItem<String>(
                  value: value,
                  child: Text(value),
                );
              }).toList(),
              onChanged: (newValue) {
                setState(() {
                  _lifestyle = newValue;
                });
              },
              decoration: const InputDecoration(
                contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              ),
            ),
            const SizedBox(height: 40),

            // Nút Tiếp theo
            ElevatedButton(
              child: const Text('Tiếp theo'),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const Screen2Focus()),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  // Widget helper cho tiêu đề
  Widget _buildSectionTitle(String title, IconData icon) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: Row(
        children: [
          Icon(icon, color: Theme.of(context).colorScheme.onSurfaceVariant, size: 20),
          const SizedBox(width: 8),
          Text(
            title,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
          ),
        ],
      ),
    );
  }
}