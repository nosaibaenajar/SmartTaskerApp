import 'package:flutter/material.dart';
import 'package:task_management_system_app/screens/add_employee_screen.dart';
import 'package:task_management_system_app/screens/add_task_screen.dart';
import 'package:task_management_system_app/screens/view_tasks_screen.dart';
import '../core/theme/app_colors.dart';
import '../screens/login_screen.dart';
import '../shared/helpers/dialogs.dart';
import '../shared/widgets/dashboard/circular_stat_card.dart';

class AdminDashboardScreen extends StatelessWidget {
  const AdminDashboardScreen({super.key});

  //  Logout
  Future<void> _logout(BuildContext context) async {
    final confirm = await AppDialogs.showConfirmCancelDialog(
      context: context,
      title: 'تأكيد تسجيل الخروج',
      message: 'هل أنت متأكد من رغبتك في تسجيل الخروج؟',
      stayText: 'إلغاء',
      cancelText: 'تسجيل الخروج',
    );

    if (confirm) {
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (_) => const LoginScreen()),
            (_) => false,
      );
    }
  }

  void _goTo(BuildContext context, Widget screen) {
    Navigator.push(context, MaterialPageRoute(builder: (_) => screen));
  }

  // Stats
  static final List<Map<String, dynamic>> _stats = [
    {
      'title': 'إتمام المهام',
      'percentage': 70,
      'completed': 29,
      'total': 47,
      'color': Color(0xFF4CAF50),
      'icon': Icons.check_circle,
    },
    {
      'title': 'الإنتاجية',
      'percentage': 85,
      'completed': 18,
      'total': 24,
      'color': Color(0xFF2196F3),
      'icon': Icons.trending_up,
    },
    {
      'title': 'المهام النشطة',
      'percentage': 25,
      'completed': 18,
      'total': 47,
      'color': Color(0xFFFF9800),
      'icon': Icons.timelapse,
    },
    {
      'title': 'المهام المعلقة',
      'percentage': 5,
      'completed': 5,
      'total': 47,
      'color': Color(0xFFF44336),
      'icon': Icons.pause_circle,
    },
  ];


  //  Build
  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: AppColors.navy,
        body: SafeArea(
          bottom: false,
          child: Column(
            children: [
              _buildHeader(context),
              Expanded(
                child: Container(
                  width: double.infinity,
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.only(
                      topRight: Radius.circular(40),
                    ),
                  ),
                  child: _buildContent(),
                ),
              ),
            ],
          ),
        ),
        bottomNavigationBar: _buildBottomNavigationBar(context),
      ),
    );
  }

  //  Header
  Widget _buildHeader(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF1A2F4D), AppColors.navy],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(20),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'مرحبا، المدير',
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.w800,
                  color: Colors.white,
                ),
              ),
              SizedBox(height: 6),
              Text(
                'لوحة التحكم الإدارية',
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.white70,
                ),
              ),
            ],
          ),
          Container(
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: IconButton(
              onPressed: () => _logout(context),
              icon: const Icon(Icons.logout, color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }

  //  Content
  Widget _buildContent() {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 24, 20, 80),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'نظرة عامة على الأداء',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.w800,
                color: AppColors.navy,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              'آخر تحديث: منذ ٢ ساعة',
              style: TextStyle(fontSize: 14, color: Colors.grey[600]),
            ),
            const SizedBox(height: 24),

            // ===== Cards Only =====
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                childAspectRatio: 0.65,
              ),
              itemCount: _stats.length,
              itemBuilder: (_, i) {
                final s = _stats[i];
                return CircularStatCard(
                  title: s['title'],
                  percentage: s['percentage'],
                  completed: s['completed'],
                  total: s['total'],
                  color: s['color'],
                  icon: s['icon'],
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  //  Bottom Nav
  Widget _buildBottomNavigationBar(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border(top: BorderSide(color: Colors.grey[300]!)),
      ),
      child: SafeArea(
        top: false,
        child: SizedBox(
          height: 60,
          child: Row(
            children: [
              _navItem(Icons.home_outlined, Icons.home, 'الرئيسية', true, () {}),
              _navItem(Icons.person_add_outlined, Icons.person_add, 'موظف', false,
                      () => _goTo(context, const AddEmployeeScreen())),
              _navItem(Icons.add_task_outlined, Icons.add_task, 'مهمة', false,
                      () => _goTo(context, const AddTaskScreen())),
              _navItem(Icons.list_alt_outlined, Icons.list_alt, 'المهام', false,
                      () => _goTo(context, const ViewTasksScreen())),
            ],
          ),
        ),
      ),
    );
  }

  Widget _navItem(
      IconData icon,
      IconData activeIcon,
      String label,
      bool active,
      VoidCallback onTap,
      ) {
    return Expanded(
      child: InkWell(
        onTap: onTap,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              active ? activeIcon : icon,
              color: active ? AppColors.navy : Colors.grey[600],
              size: 22,
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: TextStyle(
                fontSize: 10,
                fontWeight: active ? FontWeight.w700 : FontWeight.w500,
                color: active ? AppColors.navy : Colors.grey[600],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
