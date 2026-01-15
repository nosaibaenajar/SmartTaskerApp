import 'package:flutter/material.dart';
import '../core/theme/app_colors.dart';

class ReportScreen extends StatelessWidget {
  const ReportScreen({super.key});

  Widget _sectionTitle(String text) {
    return Text(
      text,
      style: const TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.bold,
      ),
    );
  }

  Widget _progressItem(String label, double value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontWeight: FontWeight.w600)),
        const SizedBox(height: 6),
        ClipRRect(
          borderRadius: BorderRadius.circular(10),
          child: LinearProgressIndicator(
            value: value,
            minHeight: 10,
            backgroundColor: Colors.grey[300],
            valueColor:
            AlwaysStoppedAnimation<Color>(AppColors.navy),
          ),
        ),
        const SizedBox(height: 4),
        Text('${(value * 100).toInt()}%',
            style: const TextStyle(color: Colors.black54)),
      ],
    );
  }

  Widget _cardItem(IconData icon, String text) {
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
      ),
      child: ListTile(
        leading: Icon(icon, color: AppColors.navy),
        title: Text(text),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: AppColors.navy,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          title: const Text(
            'التقرير',
            style: TextStyle(color: Colors.white),
          ),
          leading: IconButton(
            icon: const Icon(Icons.arrow_back, color: Colors.white),
            onPressed: () => Navigator.pop(context),
          ),
        ),
        body: Container(
          width: double.infinity,
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.only(
              topRight: Radius.circular(40),
            ),
          ),
          padding: const EdgeInsets.all(20),
          child: ListView(
            children: [
              _sectionTitle('ملخص الأسبوع'),
              const SizedBox(height: 10),
              const Text(
                'نظرة عامة على أدائك خلال هذا الأسبوع.',
                style: TextStyle(color: Colors.black54),
              ),

              const SizedBox(height: 20),
              _sectionTitle('التقدم'),
              const SizedBox(height: 12),
              _progressItem('المهام المكتملة', 0.75),
              const SizedBox(height: 12),
              _progressItem('قيد التنفيذ', 0.5),
              const SizedBox(height: 12),
              _progressItem('المهام المعلقة', 0.25),

              const SizedBox(height: 20),
              _sectionTitle('الإنجازات'),
              const SizedBox(height: 12),
              _cardItem(Icons.star, 'إكمال 15 مهمة'),
              _cardItem(Icons.star, 'تحسين سرعة التنفيذ'),

              const SizedBox(height: 20),
              _sectionTitle('الأهداف القادمة'),
              const SizedBox(height: 12),
              _cardItem(Icons.flag, 'إكمال 20 مهمة الأسبوع القادم'),
            ],
          ),
        ),
      ),
    );
  }
}
