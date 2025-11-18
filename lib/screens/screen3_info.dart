import 'package:flutter/material.dart';
import 'screen4_loading.dart';
import '../theme/app_icons.dart'; 

class Screen3Info extends StatefulWidget {
  const Screen3Info({super.key});

  @override
  State<Screen3Info> createState() => _Screen3InfoState();
}

class _Screen3InfoState extends State<Screen3Info> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController _dobController = TextEditingController();
  final TextEditingController _heightController = TextEditingController();
  final TextEditingController _currentWeightController = TextEditingController();
  final TextEditingController _targetWeightController = TextEditingController();

  DateTime? _selectedDate;

  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate ?? DateTime.now(),
      firstDate: DateTime(1920),
      lastDate: DateTime.now(),
    );
    if (picked != null && picked != _selectedDate) {
      setState(() {
        _selectedDate = picked;
        _dobController.text = "${picked.day}/${picked.month}/${picked.year}";
      });
    }
  }

  @override
  void dispose() {
    _dobController.dispose();
    _heightController.dispose();
    _currentWeightController.dispose();
    _targetWeightController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Thông tin cơ bản'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Ngày tháng năm sinh
              TextFormField(
                controller: _dobController,
                decoration: const InputDecoration(
                  labelText: 'Ngày tháng năm sinh',
                  prefixIcon: Icon(AppIcons.dob), 
                  suffixIcon: Icon(Icons.calendar_today),
                ),
                readOnly: true, 
                onTap: () => _selectDate(context),
              ),
              const SizedBox(height: 20),

              // Chiều cao
              TextFormField(
                controller: _heightController,
                decoration: const InputDecoration(
                  labelText: 'Chiều cao (cm)',
                  prefixIcon: Icon(AppIcons.height), 
                ),
                keyboardType: TextInputType.number,
              ),
              const SizedBox(height: 20),

              // Cân nặng hiện tại
              TextFormField(
                controller: _currentWeightController,
                decoration: const InputDecoration(
                  labelText: 'Cân nặng hiện tại (kg)',
                  prefixIcon: Icon(AppIcons.weight), 
                ),
                keyboardType: const TextInputType.numberWithOptions(decimal: true),
              ),
              const SizedBox(height: 20),

              // Cân nặng mong muốn
              TextFormField(
                controller: _targetWeightController,
                decoration: const InputDecoration(
                  labelText: 'Cân nặng mong muốn (kg)',
                  prefixIcon: Icon(AppIcons.target), 
                ),
                keyboardType: const TextInputType.numberWithOptions(decimal: true),
              ),
              const SizedBox(height: 40),

              // Nút Hoàn tất
              ElevatedButton(
                child: const Text('Hoàn tất'),
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Đang tạo kế hoạch tập luyện cho bạn...')),
                    );
                    
                    Navigator.of(context).pushAndRemoveUntil(
                      MaterialPageRoute(builder: (context) => const Screen4Loading()),
                      (Route<dynamic> route) => false, 
                    );
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}