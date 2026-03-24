import 'package:flutter/material.dart';

class PersonalInfoFormPage extends StatefulWidget {
  const PersonalInfoFormPage({super.key});

  @override
  State<PersonalInfoFormPage> createState() => _PersonalInfoFormPageState();
}

class _PersonalInfoFormPageState extends State<PersonalInfoFormPage> {
  final _formKey = GlobalKey<FormState>();

  String _name = '';
  int _age = 0;
  String _gender = 'Nam';
  String _maritalStatus = 'Độc thân';
  double _income = 15; // Triệu VND

  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Thông tin:\nTên: $_name\n'
            'Tuổi: $_age\nGiới tính: $_gender\n'
            'Tình trạng: $_maritalStatus\n'
            'Thu nhập: ${_income.toStringAsFixed(1)} triệu VND',
          ),
        ),
      );

      // Reset form
      _formKey.currentState!.reset();
      setState(() {
        _name = '';
        _age = 0;
        _gender = 'Nam';
        _maritalStatus = 'Độc thân';
        _income = 15;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Bài 2: Form Thông Tin Cá Nhân'),
        backgroundColor: Colors.teal,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text(
                'FORM THÔNG TIN CÁ NHÂN',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.teal,
                ),
              ),
              const SizedBox(height: 24),

              // Họ và tên
              TextFormField(
                decoration: InputDecoration(
                  labelText: 'Họ và tên',
                  hintText: 'Nhập tên của bạn',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  prefixIcon: const Icon(Icons.person),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Vui lòng nhập tên';
                  }
                  return null;
                },
                onSaved: (value) => _name = value ?? '',
              ),
              const SizedBox(height: 16),

              // Tuổi
              TextFormField(
                decoration: InputDecoration(
                  labelText: 'Tuổi',
                  hintText: 'Nhập tuổi của bạn',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  prefixIcon: const Icon(Icons.calendar_today),
                ),
                keyboardType: TextInputType.number,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Vui lòng nhập tuổi';
                  }
                  final age = int.tryParse(value);
                  if (age == null || age <= 0) {
                    return 'Tuổi phải lớn hơn 0';
                  }
                  return null;
                },
                onSaved: (value) => _age = int.parse(value ?? '0'),
              ),
              const SizedBox(height: 20),

              // Giới tính - Dropdown
              DropdownButtonFormField<String>(
                value: _gender,
                decoration: InputDecoration(
                  labelText: 'Giới tính',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  prefixIcon: const Icon(Icons.wc),
                ),
                items: const [
                  DropdownMenuItem(value: 'Nam', child: Text('Nam')),
                  DropdownMenuItem(value: 'Nữ', child: Text('Nữ')),
                  DropdownMenuItem(value: 'Khác', child: Text('Khác')),
                ]
                    .map((item) => DropdownMenuItem(
                          value: item.value,
                          child: item.child,
                        ))
                    .toList(),
                onChanged: (value) {
                  setState(() {
                    _gender = value ?? 'Nam';
                  });
                },
              ),
              const SizedBox(height: 20),

              // Tình trạng hôn nhân - Radio
              const Text(
                'Tình trạng hôn nhân',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
              ),
              RadioListTile<String>(
                title: const Text('Độc thân'),
                value: 'Độc thân',
                groupValue: _maritalStatus,
                activeColor: Colors.teal,
                onChanged: (value) {
                  setState(() {
                    _maritalStatus = value ?? 'Độc thân';
                  });
                },
              ),
              RadioListTile<String>(
                title: const Text('Kết hôn'),
                value: 'Kết hôn',
                groupValue: _maritalStatus,
                activeColor: Colors.teal,
                onChanged: (value) {
                  setState(() {
                    _maritalStatus = value ?? 'Độc thân';
                  });
                },
              ),
              RadioListTile<String>(
                title: const Text('Ly hôn'),
                value: 'Ly hôn',
                groupValue: _maritalStatus,
                activeColor: Colors.teal,
                onChanged: (value) {
                  setState(() {
                    _maritalStatus = value ?? 'Độc thân';
                  });
                },
              ),
              const SizedBox(height: 20),

              // Slider cho mức thu nhập
              const Text(
                'Mức thu nhập',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
              ),
              const SizedBox(height: 8),
              Column(
                children: [
                  Slider(
                    value: _income,
                    min: 0,
                    max: 20,
                    divisions: 20,
                    label: '${_income.toStringAsFixed(1)} tr VND',
                    activeColor: Colors.teal,
                    onChanged: (value) {
                      setState(() {
                        _income = value;
                      });
                    },
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: const [
                        Text('0 tr VND', style: TextStyle(fontSize: 12)),
                        Text('10 tr VND', style: TextStyle(fontSize: 12)),
                        Text('20 tr VND', style: TextStyle(fontSize: 12)),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),

              // Nút submit
              ElevatedButton(
                onPressed: _submitForm,
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  backgroundColor: Colors.teal,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: const Text(
                  'Gửi thông tin',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
