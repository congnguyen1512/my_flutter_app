import 'package:flutter/material.dart';
import 'screen3_info.dart'; 

class Screen2Focus extends StatefulWidget {
  const Screen2Focus({super.key});

  @override
  State<Screen2Focus> createState() => _Screen2FocusState();
}

class _Screen2FocusState extends State<Screen2Focus> {
  // Dùng Map để lưu trạng thái của từng checkbox
  final Map<String, bool> _focusAreas = {
    'Tay': false,
    'Chân': false,
    'Ngực': false,
    'Bụng': false,
    'Toàn thân': false,
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mục tiêu của bạn'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'Bạn muốn tập trung vào đâu?',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
            ),
            const SizedBox(height: 12),
            // Tạo danh sách Checkbox
            ..._focusAreas.keys.map((String key) {
              return CheckboxListTile(
                title: Text(key),
                value: _focusAreas[key],
                onChanged: (bool? value) {
                  setState(() {
                    _focusAreas[key] = value!;
                  });
                },
                controlAffinity: ListTileControlAffinity.leading,
                contentPadding: EdgeInsets.zero,
              );
            }).toList(),

            const SizedBox(height: 40),

            // Nút điều hướng
            ElevatedButton(
              child: const Text('Tiếp theo'),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const Screen3Info()),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}