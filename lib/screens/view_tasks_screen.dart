// screens/view_tasks_screen.dart
import 'package:flutter/material.dart';
import '../shared/widgets/app_bar.dart';
import 'add_task_screen.dart';
import '../core/theme/app_colors.dart';

class ViewTasksScreen extends StatefulWidget {
  const ViewTasksScreen({super.key});

  @override
  State<ViewTasksScreen> createState() => _ViewTasksScreenState();
}

class _ViewTasksScreenState extends State<ViewTasksScreen> {
  //  Tasks

  List<Map<String, dynamic>> _tasks = [
    {
      'id': 1,
      'title': 'تطوير صفحة تسجيل الدخول',
      'employee': 'أحمد محمد',
      'deadline': '2024-01-20',
      'priority': 'طارئة',
      'status': 'قيد التنفيذ',
    },
    {
      'id': 2,
      'title': 'تصميم واجهة المستخدم',
      'employee': 'سارة خالد',
      'deadline': '2024-01-22',
      'priority': 'عاجلة',
      'status': 'مكتملة',
    },
    {
      'id': 3,
      'title': 'إصلاح الأخطاء',
      'employee': 'محمد علي',
      'deadline': '2024-01-18',
      'priority': 'غير عاجلة',
      'status': 'معلقة',
    },
  ];

  //  Navigation

  Future<void> _goToAddTask() async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const AddTaskScreen(),
      ),
    );

    if (!mounted || result == null) return;

    setState(() {
      _tasks.add({
        'id': _tasks.length + 1,
        'title': result['title'],
        'employee': result['employee'],
        'deadline': result['deadline'],
        'priority': result['priority'],
        'status': 'قيد التنفيذ',
      });
    });
  }

  //  Helpers

  static const _priorityColors = {
    'طارئة': Color(0xFFFF4757),
    'عاجلة': Color(0xFFFFA502),
    'غير عاجلة': Color(0xFF2ED573),
  };

  Color _getPriorityColor(String priority) {
    return _priorityColors[priority] ?? Colors.grey;
  }

  Color _getStatusColor(String status) {
    switch (status) {
      case 'مكتملة':
        return const Color(0xFF2ED573);
      case 'قيد التنفيذ':
        return const Color(0xFFFFA502);
      case 'معلقة':
        return const Color(0xFFFF4757);
      default:
        return Colors.grey;
    }
  }

  //  Task Card

  Widget _buildTaskCard(final Map<String, dynamic> task) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.08),
            blurRadius: 15,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Priority bar
            Container(
              height: 4,
              width: 60,
              decoration: BoxDecoration(
                color: _getPriorityColor(task['priority']),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(height: 16),

            // Title
            Row(
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: AppColors.navy.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Icon(
                    Icons.task_alt,
                    color: AppColors.navy,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    task['title'],
                    style: const TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w700,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 18),

            // Employee & Date
            Row(
              children: [
                Expanded(
                  child: _infoItem(
                    'الموظف',
                    Icons.person_outline,
                    task['employee'],
                  ),
                ),
                const SizedBox(width: 20),
                Expanded(
                  child: _infoItem(
                    'تاريخ التسليم',
                    Icons.calendar_today,
                    task['deadline'],
                  ),
                ),
              ],
            ),

            const SizedBox(height: 20),

            // Priority & Status
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _tag(
                  Icons.flag,
                  task['priority'],
                  _getPriorityColor(task['priority']),
                ),
                _statusTag(
                  task['status'],
                  _getStatusColor(task['status']),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _infoItem(String label, IconData icon, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(fontSize: 12, color: Colors.grey[600]),
        ),
        const SizedBox(height: 6),
        Row(
          children: [
            Icon(icon, size: 16, color: Colors.grey[600]),
            const SizedBox(width: 6),
            Expanded(
              child: Text(
                value,
                style: const TextStyle(fontWeight: FontWeight.w600),
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _tag(IconData icon, String text, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(
        color: color.withOpacity(0.08),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withOpacity(0.2), width: 1.5),
      ),
      child: Row(
        children: [
          Icon(icon, size: 16, color: color),
          const SizedBox(width: 8),
          Text(
            text,
            style: TextStyle(fontWeight: FontWeight.w700, color: color),
          ),
        ],
      ),
    );
  }

  Widget _statusTag(String text, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [color.withOpacity(0.1), color.withOpacity(0.05)],
        ),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Container(
            width: 10,
            height: 10,
            decoration: BoxDecoration(color: color, shape: BoxShape.circle),
          ),
          const SizedBox(width: 8),
          Text(
            text,
            style: TextStyle(fontWeight: FontWeight.w700, color: color),
          ),
        ],
      ),
    );
  }

  //  UI

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: const Color(0xFFF8FAFD),
        appBar: CustomAppBar(
          title: 'المهام',
          actions: [
            IconButton(
              onPressed: _goToAddTask,
              icon: const Icon(Icons.add, color: Colors.white, size: 26),
            ),
          ],
        ),
        body: Column(
          children: [
            _header(),
            Expanded(
              child: _tasks.isEmpty
                  ? _emptyState()
                  : SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                child: Column(
                  children: [
                    const SizedBox(height: 20),
                    for (final task in _tasks) _buildTaskCard(task),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _header() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(25),
          bottomRight: Radius.circular(25),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const Text(
            'نظرة عامة',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
          ),
          Column(
            children: [
              Text(
                _tasks.length.toString(),
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w800,
                  color: AppColors.navy,
                ),
              ),
              const Text('مهمة'),
            ],
          ),
        ],
      ),
    );
  }

  Widget _emptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.task_alt_outlined,
              size: 80, color: AppColors.navy.withOpacity(0.3)),
          const SizedBox(height: 20),
          const Text(
            'لا توجد مهام حالياً',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),
          ElevatedButton(
            onPressed: _goToAddTask,
            child: const Text('إضافة مهمة جديدة'),
          ),
        ],
      ),
    );
  }
}
