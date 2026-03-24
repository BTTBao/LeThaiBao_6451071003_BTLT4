import 'package:flutter/material.dart';

class SurveyFormPage extends StatefulWidget {
  const SurveyFormPage({super.key});

  @override
  State<SurveyFormPage> createState() => _SurveyFormPageState();
}

class _SurveyFormPageState extends State<SurveyFormPage> {
  final _formKey = GlobalKey<FormState>();

  // Checkbox - Sở thích
  bool _likeMovies = false;
  bool _likeSports = false;
  bool _likeMusic = false;
  bool _likeTravel = false;

  // Radio - Mức độ hài lòng
  String _satisfaction = 'Hài lòng';

  // Text - Ghi chú
  String _comments = '';

  bool get _hasSelectedInterest => _likeMovies || _likeSports || _likeMusic || _likeTravel;

  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();

      if (!_hasSelectedInterest) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Vui lòng chọn ít nhất 1 sở thích')),
        );
        return;
      }

      final interests = <String>[];
      if (_likeMovies) interests.add('Phim ảnh');
      if (_likeSports) interests.add('Thể thao');
      if (_likeMusic) interests.add('Âm nhạc');
      if (_likeTravel) interests.add('Du lịch');

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Khảo sát:\nSở thích: ${interests.join(", ")}\n'
            'Mức độ: $_satisfaction\n'
            'Ghi chú: $_comments',
          ),
        ),
      );

      // Reset form
      _formKey.currentState!.reset();
      setState(() {
        _likeMovies = false;
        _likeSports = false;
        _likeMusic = false;
        _likeTravel = false;
        _satisfaction = 'Hài lòng';
        _comments = '';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Bài 3: Form Khảo Sát'),
        backgroundColor: Colors.blue,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text(
                'Survey',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              const Text(
                'SỞ THÍCH (INTERESTS)',
                style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Colors.grey),
              ),
              const SizedBox(height: 12),

              // Checkbox - Sở thích
              CheckboxListTile(
                value: _likeMovies,
                onChanged: (value) {
                  setState(() {
                    _likeMovies = value ?? false;
                  });
                },
                title: const Text('Phim ảnh (Movies)'),
                activeColor: Colors.blue,
                controlAffinity: ListTileControlAffinity.leading,
              ),
              CheckboxListTile(
                value: _likeSports,
                onChanged: (value) {
                  setState(() {
                    _likeSports = value ?? false;
                  });
                },
                title: const Text('Thể thao (Sports)'),
                activeColor: Colors.blue,
                controlAffinity: ListTileControlAffinity.leading,
              ),
              CheckboxListTile(
                value: _likeMusic,
                onChanged: (value) {
                  setState(() {
                    _likeMusic = value ?? false;
                  });
                },
                title: const Text('Âm nhạc (Music)'),
                activeColor: Colors.blue,
                controlAffinity: ListTileControlAffinity.leading,
              ),
              CheckboxListTile(
                value: _likeTravel,
                onChanged: (value) {
                  setState(() {
                    _likeTravel = value ?? false;
                  });
                },
                title: const Text('Du lịch (Travel)'),
                activeColor: Colors.blue,
                controlAffinity: ListTileControlAffinity.leading,
              ),

              const SizedBox(height: 20),
              const Text(
                'MỨC ĐỘ HÀI LÒNG (SATISFACTION LEVEL)',
                style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Colors.grey),
              ),
              const SizedBox(height: 12),

              // Radio - Mức độ hài lòng
              RadioListTile<String>(
                value: 'Hài lòng',
                groupValue: _satisfaction,
                onChanged: (value) {
                  setState(() {
                    _satisfaction = value ?? 'Hài lòng';
                  });
                },
                title: const Text('Hài lòng (Satisfied)'),
                activeColor: Colors.blue,
              ),
              RadioListTile<String>(
                value: 'Bình thường',
                groupValue: _satisfaction,
                onChanged: (value) {
                  setState(() {
                    _satisfaction = value ?? 'Hài lòng';
                  });
                },
                title: const Text('Bình thường (Neutral)'),
                activeColor: Colors.blue,
              ),
              RadioListTile<String>(
                value: 'Chưa hài lòng',
                groupValue: _satisfaction,
                onChanged: (value) {
                  setState(() {
                    _satisfaction = value ?? 'Hài lòng';
                  });
                },
                title: const Text('Chưa hài lòng (Unsatisfied)'),
                activeColor: Colors.blue,
              ),

              const SizedBox(height: 20),
              const Text(
                'GHI CHÚ THÊM (ADDITIONAL NOTES)',
                style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Colors.grey),
              ),
              const SizedBox(height: 12),

              // Text - Ghi chú
              TextFormField(
                decoration: InputDecoration(
                  hintText: 'Ghi chú thêm...',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                maxLines: 3,
                onSaved: (value) => _comments = value ?? '',
              ),

              const SizedBox(height: 24),

              // Validate error message
              if (!_hasSelectedInterest)
                Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.red[100],
                      border: Border.all(color: Colors.red, width: 1),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Row(
                      children: [
                        Icon(Icons.error, color: Colors.red[700]),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            'Validate\nBạn phải chọn ít nhất 1 sở thích',
                            style: TextStyle(color: Colors.red[700], fontSize: 12),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

              // Nút gửi
              ElevatedButton(
                onPressed: _submitForm,
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  backgroundColor: Colors.blue,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: const Text(
                  'Gửi Khảo Sát',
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
