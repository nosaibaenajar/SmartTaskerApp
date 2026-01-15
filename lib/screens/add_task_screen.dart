import 'package:flutter/material.dart';
import '../core/theme/app_colors.dart';
import '../shared/helpers/dialogs.dart';
import '../shared/widgets/app_bar.dart';
import '../shared/widgets/field_label.dart';

class AddTaskScreen extends StatefulWidget {
  const AddTaskScreen({super.key});

  @override
  State<AddTaskScreen> createState() => _AddTaskScreenState();
}

class _AddTaskScreenState extends State<AddTaskScreen> {
  final _formKey = GlobalKey<FormState>();

  String _title = '';
  String _description = '';
  String _employee = '';
  DateTime? _deadline;

  String _priority = 'غير عاجلة';
  final List<String> _priorities = ['غير عاجلة', 'عاجلة', 'طارئة'];

  final List<String> _employees = [
    'أحمد محمد',
    'سارة خالد',
    'محمد علي',
    'فاطمة حسن',
    'عبدالله سعيد',
  ];

  //  Date Picker
  Future<void> _selectDate(BuildContext context) async {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);

    final firstDate = today;
    final lastDate = DateTime(now.year + 1, now.month, now.day);

    DateTime initialDate;
    if (_deadline != null) {
      final d = DateTime(_deadline!.year, _deadline!.month, _deadline!.day);
      if (d.isBefore(firstDate)) {
        initialDate = firstDate;
      } else if (d.isAfter(lastDate)) {
        initialDate = lastDate;
      } else {
        initialDate = d;
      }
    } else {
      final suggested = today.add(const Duration(days: 3));
      if (suggested.isAfter(lastDate)) {
        initialDate = lastDate;
      } else {
        initialDate = suggested;
      }
    }

    final picked = await showDatePicker(
      context: context,
      initialDate: initialDate,
      firstDate: firstDate,
      lastDate: lastDate,
      builder: (context, child) {
        return Theme(
          data: ThemeData.light().copyWith(
            colorScheme: const ColorScheme.light(
              primary: AppColors.navy,
              onPrimary: Colors.white,
            ),
          ),
          child: child!,
        );
      },
    );

    if (picked != null && mounted) {
      setState(() => _deadline = picked);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: const CustomAppBar(title: 'إضافة مهمة جديدة'),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 500),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 40),

                    _buildTextField(
                      label: 'عنوان المهمة',
                      hintText: 'أدخل عنوان المهمة',
                      icon: Icons.title,
                      onSaved: (v) => _title = v!.trim(),
                      validator: (v) =>
                      v == null || v.trim().isEmpty ? 'الرجاء إدخال عنوان المهمة' : null,
                    ),
                    const SizedBox(height: 20),

                    _buildTextAreaField(
                      label: 'وصف المهمة',
                      hintText: 'أدخل وصفاً مفصلاً للمهمة',
                      icon: Icons.description,
                      onSaved: (v) => _description = v!.trim(),
                      validator: (v) =>
                      v == null || v.trim().isEmpty ? 'الرجاء إدخال وصف المهمة' : null,
                    ),
                    const SizedBox(height: 20),

                    _buildDropdownField(
                      label: 'الموظف المسؤول',
                      hintText: 'اختر الموظف المسؤول',
                      icon: Icons.person_outline,
                      items: _employees,
                      value: _employee,
                      onChanged: (v) => setState(() => _employee = v ?? ''),
                      validator: (v) =>
                      v == null || v.isEmpty ? 'الرجاء اختيار موظف' : null,
                    ),
                    const SizedBox(height: 20),

                    _buildDateField(
                      label: 'التاريخ النهائي',
                      hintText: 'اختر تاريخ التسليم',
                      value: _deadline,
                      onTap: () => _selectDate(context),
                      validator: (_) =>
                      _deadline == null ? 'الرجاء اختيار تاريخ التسليم' : null,
                    ),
                    const SizedBox(height: 20),

                    _buildPriorityField(
                      label: 'أولوية المهمة',
                      items: _priorities,
                      value: _priority,
                      onChanged: (v) => setState(() => _priority = v!),
                    ),
                    const SizedBox(height: 40),

                    Row(
                      children: [
                        Expanded(
                          child: ElevatedButton(
                            onPressed: () => _cancel(context),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.grey[100],
                              foregroundColor: Colors.grey[800],
                              padding: const EdgeInsets.symmetric(vertical: 18),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                                side: BorderSide(color: Colors.grey[300]!),
                              ),
                              elevation: 0,
                            ),
                            child: const Text(
                              'إلغاء',
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: ElevatedButton(
                            onPressed: () => _submitForm(context),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColors.navy,
                              foregroundColor: Colors.white,
                              padding: const EdgeInsets.symmetric(vertical: 18),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                            child: const Text(
                              'حفظ المهمة',
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  //  Widgets

  Widget _buildTextField({
    required String label,
    required String hintText,
    required IconData icon,
    required FormFieldSetter<String> onSaved,
    FormFieldValidator<String>? validator,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        FieldLabel(label, isRequired: true),
        const SizedBox(height: 8),
        TextFormField(
          decoration: _inputDecoration(hintText, icon),
          validator: validator,
          onSaved: onSaved,
        ),
      ],
    );
  }

  Widget _buildTextAreaField({
    required String label,
    required String hintText,
    required IconData icon,
    required FormFieldSetter<String> onSaved,
    FormFieldValidator<String>? validator,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        FieldLabel(label, isRequired: true),
        const SizedBox(height: 8),
        TextFormField(
          maxLines: 4,
          decoration: _inputDecoration(hintText, icon),
          validator: validator,
          onSaved: onSaved,
        ),
      ],
    );
  }

  Widget _buildDropdownField({
    required String label,
    required String hintText,
    required IconData icon,
    required List<String> items,
    required String value,
    required ValueChanged<String?> onChanged,
    FormFieldValidator<String>? validator,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        FieldLabel(label, isRequired: true),
        const SizedBox(height: 8),
        DropdownButtonFormField<String>(
          decoration: _inputDecoration(hintText, icon),
          value: value.isEmpty ? null : value,
          items: items
              .map((e) => DropdownMenuItem(value: e, child: Text(e)))
              .toList(),
          validator: validator,
          onChanged: onChanged,
          onSaved: (v) => _employee = v ?? '',
        ),
      ],
    );
  }

  Widget _buildDateField({
    required String label,
    required String hintText,
    required DateTime? value,
    required VoidCallback onTap,
    FormFieldValidator<String>? validator,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        FieldLabel(label, isRequired: true),
        const SizedBox(height: 8),
        TextFormField(
          readOnly: true,
          onTap: onTap,
          decoration: _inputDecoration(hintText, Icons.calendar_today),
          controller: TextEditingController(
            text: value != null ? '${value.day}/${value.month}/${value.year}' : '',
          ),
          validator: validator,
        ),
      ],
    );
  }

  Widget _buildPriorityField({
    required String label,
    required List<String> items,
    required String value,
    required ValueChanged<String?> onChanged,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        FieldLabel(label, isRequired: true),
        const SizedBox(height: 8),
        DropdownButtonFormField<String>(
          decoration: _inputDecoration(
            '',
            Icons.flag,
            iconColor: _getPriorityColor(value),
          ),
          value: value,
          items: items
              .map(
                (p) => DropdownMenuItem(
              value: p,
              child: Row(
                children: [
                  Icon(Icons.circle, size: 12, color: _getPriorityColor(p)),
                  const SizedBox(width: 8),
                  Text(p),
                ],
              ),
            ),
          )
              .toList(),
          onChanged: onChanged,
          onSaved: (v) => _priority = v ?? 'غير عاجلة',
        ),
      ],
    );
  }

  InputDecoration _inputDecoration(
      String hint,
      IconData icon, {
        Color? iconColor,
      }) {
    return InputDecoration(
      hintText: hint,
      prefixIcon: Icon(icon, color: iconColor ?? AppColors.navy.withOpacity(0.7)),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: Colors.grey[300]!),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: AppColors.navy, width: 2),
      ),
      filled: true,
      fillColor: Colors.grey[50],
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
    );
  }

  Color _getPriorityColor(String priority) {
    switch (priority) {
      case 'طارئة':
        return Colors.red;
      case 'عاجلة':
        return Colors.orange;
      case 'غير عاجلة':
        return Colors.green;
      default:
        return Colors.grey;
    }
  }

  // Submit
  Future<void> _submitForm(BuildContext context) async {
    if (!_formKey.currentState!.validate()) return;
    _formKey.currentState!.save();

    await AppDialogs.showSuccessDialog(
      context: context,
      title: 'تمت الإضافة بنجاح',
      message: 'تم إضافة المهمة الجديدة بنجاح إلى النظام.',
      popTimes: 1,
    );

    if (!mounted) return;

    Navigator.pop(context, {
      'title': _title,
      'employee': _employee,
      'deadline': _deadline != null
          ? '${_deadline!.day}/${_deadline!.month}/${_deadline!.year}'
          : '',
      'priority': _priority,
    });
  }

  Future<void> _cancel(BuildContext context) async {
    Navigator.pop(context);
  }
}
