import 'package:flutter/material.dart';
import 'apps/bai1/registration_form.dart';
import 'apps/bai2/personal_info_form.dart';
import 'apps/bai3/survey_form.dart';
import 'apps/bai4/booking_form.dart';
import 'apps/bai5/file_upload_form.dart';
import 'apps/bai6/advanced_registration_form.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'BTLT4 - Form Validation',
      theme: ThemeData(primarySwatch: Colors.blue),
      debugShowCheckedModeBanner: false,
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('BTLT4 - Form Validation')),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text('Sinh viên: Le Thai Bao - MSSV: 6451071003', style: TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(height: 24),
              
              const SizedBox(height: 24),
              const Text('BTLT4 - Form Validation', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: Colors.teal)),
              const SizedBox(height: 8),
              _navButton(context, 'Bài 1: Form Đăng Ký', const RegistrationFormPage()),
              _navButton(context, 'Bài 2: Form Thông Tin Cá Nhân', const PersonalInfoFormPage()),
              _navButton(context, 'Bài 3: Form Khảo Sát', const SurveyFormPage()),
              _navButton(context, 'Bài 4: Form Đặt Lịch', const BookingFormPage()),
              _navButton(context, 'Bài 5: Form Upload Hồ Sơ', const FileUploadFormPage()),
              _navButton(context, 'Bài 6: Form Đăng Ký Nâng Cao', const AdvancedRegistrationFormPage()),
            ],
          ),
        ),
      ),
    );
  }

  Widget _navButton(BuildContext context, String label, Widget page) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: ElevatedButton(
        onPressed: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => page)),
        child: Text(label),
      ),
    );
  }
}
