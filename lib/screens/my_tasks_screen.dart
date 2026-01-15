import 'package:flutter/material.dart';
import '../core/theme/app_colors.dart';

class MyTasksScreen extends StatefulWidget {
  const MyTasksScreen({super.key});

  @override
  State<MyTasksScreen> createState() => _MyTasksScreenState();
}

class _MyTasksScreenState extends State<MyTasksScreen> {
  final List<Map<String, dynamic>> _tasks = [
    {
      'title': 'مهمة 1',
      'description': 'وصف المهمة 1',
      'status': 'مكتملة',
    },
    {
      'title': 'مهمة 2',
      'description': 'وصف المهمة 2',
      'status': 'قيد التنفيذ',
    },
    {
      'title': 'مهمة 3',
      'description': 'وصف المهمة 3',
      'status': 'معلقة',
    },
  ];

  final Map<String, Map<String, dynamic>> _statusConfig = {
    'مكتملة': {
      'color': Color(0xFF4CAF50),
      'icon': Icons.check_circle,
      'next': 'قيد التنفيذ',
    },
    'قيد التنفيذ': {
      'color': AppColors.teal,
      'icon': Icons.hourglass_empty,
      'next': 'معلقة',
    },
    'معلقة': {
      'color': Color(0xFFFF5722),
      'icon': Icons.pause_circle_filled,
      'next': 'مكتملة',
    },
  };

  String _filter = 'الكل';

  List<Map<String, dynamic>> get _filteredTasks =>
      _filter == 'الكل'
          ? _tasks
          : _tasks.where((t) => t['status'] == _filter).toList();

  Widget _buildFilterChip(String label) {
    final isSelected = _filter == label;

    return GestureDetector(
      onTap: () => setState(() => _filter = label),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.teal : Colors.grey[100],
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isSelected ? AppColors.teal : Colors.grey[300]!,
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: isSelected ? Colors.white : AppColors.navy,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }

  void _toggleTaskStatus(int index) {
    setState(() {
      final current = _tasks[index]['status'];
      _tasks[index]['status'] = _statusConfig[current]!['next'];
    });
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
          iconTheme: const IconThemeData(
            color: Colors.white, //  لون زر الرجوع
          ),
          title: const Text(
            'مهامي',
            style: TextStyle(
              color: Colors.white, //  لون العنوان
              fontWeight: FontWeight.bold,
            ),
          ),
        ),

        body: Container(
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.only(topRight: Radius.circular(40)),
          ),
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              const Text(
                'اضغط على المهمة لتغيير حالتها (معلقة → قيد التنفيذ → مكتملة)',
                style: TextStyle(color: Colors.grey),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _buildFilterChip('الكل'),
                  const SizedBox(width: 10),
                  _buildFilterChip('مكتملة'),
                  const SizedBox(width: 10),
                  _buildFilterChip('قيد التنفيذ'),
                  const SizedBox(width: 10),
                  _buildFilterChip('معلقة'),
                ],
              ),
              const SizedBox(height: 20),
              Expanded(
                child: ListView.builder(
                  itemCount: _filteredTasks.length,
                  itemBuilder: (context, i) {
                    final task = _filteredTasks[i];
                    final config = _statusConfig[task['status']]!;
                    final originalIndex = _tasks.indexOf(task);

                    return Card(
                      margin: const EdgeInsets.only(bottom: 12),
                      elevation: 6,
                      shadowColor: config['color'].withOpacity(0.3),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: ListTile(
                        contentPadding: const EdgeInsets.all(16),
                        leading: CircleAvatar(
                          backgroundColor:
                          config['color'].withOpacity(0.2),
                          child: Icon(
                            config['icon'],
                            color: config['color'],
                          ),
                        ),
                        title: Text(
                          task['title'],
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                        subtitle: Text(task['description']),
                        trailing: Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 12, vertical: 6),
                          decoration: BoxDecoration(
                            color: config['color'].withOpacity(0.15),
                            borderRadius: BorderRadius.circular(15),
                          ),
                          child: Text(
                            task['status'],
                            style: TextStyle(
                              color: config['color'],
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        onTap: () => _toggleTaskStatus(originalIndex),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
