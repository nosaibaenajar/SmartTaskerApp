import 'package:flutter/material.dart';
import '../core/theme/app_colors.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  Widget _tile(
      IconData icon,
      String title,
      VoidCallback onTap,
      ) {
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
      ),
      child: ListTile(
        leading: Icon(icon, color: AppColors.navy),
        title: Text(title),
        trailing: const Icon(Icons.arrow_forward),
        onTap: onTap,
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
            'الإعدادات',
            style: TextStyle(color: Colors.white),
          ),
          leading: IconButton(
            icon: const Icon(Icons.arrow_back, color: Colors.white),
            onPressed: () => Navigator.pop(context),
          ),
        ),
        body: Container(
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.only(
              topRight: Radius.circular(40),
            ),
          ),
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              _tile(Icons.lock, 'تغيير كلمة المرور', () {}),
              _tile(Icons.notifications, 'الإشعارات', () {}),
              _tile(Icons.info, 'حول التطبيق', () {}),
              _tile(Icons.logout, 'تسجيل الخروج', () {
                Navigator.pushNamedAndRemoveUntil(
                  context,
                  '/',
                      (_) => false,
                );
              }),
            ],
          ),
        ),
      ),
    );
  }
}
