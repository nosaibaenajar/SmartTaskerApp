import 'package:flutter/material.dart';
import '../core/constants/app_assets.dart';
import '../core/theme/app_colors.dart';
import '../shared/widgets/app_text_form_field.dart';
import '../shared/widgets/field_label.dart';
import '../shared/widgets/gradient_button.dart';
import '../shared/widgets/logo_box.dart';
import '../screens/admin_dashboard.dart';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final _formKey = GlobalKey<FormState>();
  final _email = TextEditingController();
  final _phone = TextEditingController();
  final _pass = TextEditingController();
  final _confirm = TextEditingController();

  bool _hidePass = true;
  bool _hideConfirm = true;

  @override
  void dispose() {
    _email.dispose();
    _phone.dispose();
    _pass.dispose();
    _confirm.dispose();
    super.dispose();
  }

  // Firebase Signup (مدير او قائد فريق فقط)
  Future<void> _signup() async {
    // form validation
    if (!_formKey.currentState!.validate()) return;

    // تاكيد كلمة المرور
    if (_pass.text != _confirm.text) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('كلمات المرور غير متطابقة ❌')),
      );
      return;
    }

    try {
      //  إنشاء حساب في Firebase Auth
      UserCredential userCredential =
      await FirebaseAuth.instance.createUserWithEmailAndPassword(
        email: _email.text.trim(),
        password: _pass.text.trim(),
      );

      final user = userCredential.user;
      if (user == null) return;

      //  تخزين بيانات المدير او قائد الفريق في Firestore
      await FirebaseFirestore.instance
          .collection('users')
          .doc(user.uid)
          .set({
        'uid': user.uid,
        'email': _email.text.trim(),
        'phone': _phone.text.trim(),
        'role': 'admin',
        'createdAt': FieldValue.serverTimestamp(),
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('تم إنشاء حساب المدير بنجاح ✅')),
      );

      // التوجيه لواجهة المدير
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const AdminDashboardScreen()),
      );
    } on FirebaseAuthException catch (e) {
      String message = 'حدث خطأ';

      if (e.code == 'email-already-in-use') {
        message = 'البريد مستخدم بالفعل';
      } else if (e.code == 'weak-password') {
        message = 'كلمة المرور ضعيفة';
      } else if (e.code == 'invalid-email') {
        message = 'بريد إلكتروني غير صالح';
      }

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(message)),
      );
    } catch (e) {
      print('SIGNUP ERROR: $e');
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('خطأ: $e')),
      );
    }

  }

  Widget _passwordField({
    required String label,
    required TextEditingController controller,
    required bool hidden,
    required VoidCallback toggle,
    required String hint,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        FieldLabel(label),
        const SizedBox(height: 4),
        AppTextFormField(
          controller: controller,
          hint: hint,
          isPassword: true,
          obscureText: hidden,
          suffixIcon: IconButton(
            icon: Icon(
              hidden ? Icons.visibility_off : Icons.visibility,
              size: 20,
              color: Colors.grey[700],
            ),
            onPressed: toggle,
          ),
          validator: (v) =>
          v == null || v.isEmpty ? 'هذا الحقل مطلوب' : null,
        ),
        const SizedBox(height: 12),
      ],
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
          leading: IconButton(
            icon: const Icon(Icons.arrow_back, color: Colors.white),
            onPressed: () => Navigator.pop(context),
          ),
        ),
        body: Column(
          children: [
            //  Header
            Container(
              height: 120,
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 20),
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xFF1E3A5F), AppColors.navy],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
              ),
              child: SafeArea(
                bottom: false,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: const [
                    LogoBox(assetPath: AppAssets.icon),
                    SizedBox(height: 8),
                    Text(
                      'إنشاء حساب مدير جديد',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            //  Form
            Expanded(
              child: Container(
                padding:
                const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius:
                  BorderRadius.only(topLeft: Radius.circular(25)),
                ),
                child: SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'قم بإنشاء حساب جديد لإدارة الفريق ومتابعة المهام',
                          style:
                          TextStyle(fontSize: 12, color: Colors.grey),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 12),

                        const FieldLabel('البريد الإلكتروني'),
                        const SizedBox(height: 4),
                        AppTextFormField(
                          controller: _email,
                          hint: 'example@email.com',
                          keyboardType: TextInputType.emailAddress,
                          validator: (v) =>
                          v!.contains('@') ? null : 'بريد غير صحيح',
                        ),
                        const SizedBox(height: 12),

                        const FieldLabel('رقم الهاتف'),
                        const SizedBox(height: 4),
                        AppTextFormField(
                          controller: _phone,
                          hint: '0912345678',
                          keyboardType: TextInputType.phone,
                          validator: (v) =>
                          v!.length < 10 ? 'رقم غير صحيح' : null,
                        ),
                        const SizedBox(height: 12),

                        _passwordField(
                          label: 'كلمة المرور',
                          controller: _pass,
                          hidden: _hidePass,
                          toggle: () =>
                              setState(() => _hidePass = !_hidePass),
                          hint: 'كلمة مرور الحساب',
                        ),

                        _passwordField(
                          label: 'تأكيد كلمة المرور',
                          controller: _confirm,
                          hidden: _hideConfirm,
                          toggle: () =>
                              setState(() => _hideConfirm = !_hideConfirm),
                          hint: 'أعد إدخال كلمة المرور',
                        ),

                        Padding(
                          padding: const EdgeInsets.only(bottom: 16),
                          child: Text(
                            'استخدم 6 أحرف على الأقل مع مزيج من الحروف والأرقام',
                            style: TextStyle(
                                fontSize: 10, color: Colors.grey[600]),
                          ),
                        ),

                        GradientButton(
                          text: 'إنشاء حساب',
                          begin: Alignment.centerRight,
                          end: Alignment.centerLeft,
                          height: 48,
                          onPressed: _signup,
                        ),

                        const SizedBox(height: 16),
                        Center(
                          child: Column(
                            children: [
                              Text(
                                'هل لديك حساب بالفعل؟',
                                style: TextStyle(
                                    fontSize: 12,
                                    color: Colors.grey[600]),
                              ),
                              const SizedBox(height: 4),
                              GestureDetector(
                                onTap: () => Navigator.pop(context),
                                child: Text(
                                  'تسجيل الدخول',
                                  style: TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.bold,
                                    decoration: TextDecoration.underline,
                                    color: Colors.grey[700],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
