import 'package:flutter/material.dart';
import '../core/constants/app_assets.dart';
import '../core/theme/app_colors.dart';
import '../shared/widgets/app_text_form_field.dart';
import '../shared/widgets/field_label.dart';
import '../shared/widgets/gradient_button.dart';
import '../shared/widgets/logo_box.dart';
import '../screens/start_screen.dart';
import '../screens/signup_screen.dart';
import '../screens/admin_dashboard.dart';
import '../screens/employee_dashboard.dart';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';


class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _userCtrl = TextEditingController();
  final _passCtrl = TextEditingController();

  bool _hidePass = true;

  @override
  void dispose() {
    _userCtrl.dispose();
    _passCtrl.dispose();
    super.dispose();
  }

  void _navigate(Widget page) {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => page),
    );
  }

  Future<void> _login() async {
    if (!_formKey.currentState!.validate()) return;

    try {
      //  تسجيل الدخول من Firebase Auth
      UserCredential userCredential =
      await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: _userCtrl.text.trim(),
        password: _passCtrl.text.trim(),
      );

      final user = userCredential.user;
      if (user == null) return;

      //  جلب بيانات المستخدم من Firestore
      final doc = await FirebaseFirestore.instance
          .collection('users')
          .doc(user.uid)
          .get();

      if (!doc.exists) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('المستخدم غير موجود في النظام')),
        );
        return;
      }

      final role = doc['role'];

      // التوجيه حسب user role
      if (role == 'admin') {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => const AdminDashboardScreen()),
        );
      } else {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => const EmployeeDashboardScreen()),
        );
      }
    } on FirebaseAuthException catch (e) {
      String message = 'فشل تسجيل الدخول';

      if (e.code == 'user-not-found') {
        message = 'الحساب غير موجود';
      } else if (e.code == 'wrong-password') {
        message = 'كلمة المرور غير صحيحة';
      }

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(message)),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('خطأ غير متوقع ❌')),
      );
    }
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
            onPressed: () => _navigate(const StartScreen()),
          ),
        ),
        body: Column(
          children: [
            //  Header
            Expanded(
              flex: 3,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 30),
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Color(0xFF1E3A5F), AppColors.navy],
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                  ),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Center(child: LogoBox(assetPath: AppAssets.icon)),
                    SizedBox(height: 30),
                    Text(
                      'هل أنت عضو في الفريق ؟',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    SizedBox(height: 15),
                  ],
                ),
              ),
            ),

            //  Form
            Expanded(
              flex: 4,
              child: Container(
                padding:
                const EdgeInsets.symmetric(horizontal: 30, vertical: 30),
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(50),
                  ),
                ),
                child: SingleChildScrollView(
                  child: Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'يمكنك تسجيل الدخول للاطلاع على مهامك وتتبع تقدمك في العمل',
                          style: TextStyle(
                              fontSize: 14, color: Colors.grey, height: 1.5),
                        ),
                        const SizedBox(height: 30),

                        const FieldLabel('البريد الإلكتروني'),
                        const SizedBox(height: 8),
                        AppTextFormField(
                          controller: _userCtrl,
                          hint: 'example@email.com',
                          textInputAction: TextInputAction.next,
                          onFieldSubmitted: (_) =>
                              FocusScope.of(context).nextFocus(),
                          validator: (v) {
                            if (v == null || v.trim().isEmpty) {
                              return 'أدخل البريد الإلكتروني';
                            }
                            if (!v.contains('@')) {
                              return 'بريد إلكتروني غير صحيح';
                            }
                            return null;
                          },

                        ),

                        const SizedBox(height: 20),
                        const FieldLabel('كلمة المرور'),
                        const SizedBox(height: 8),
                        AppTextFormField(
                          controller: _passCtrl,
                          hint: 'password',
                          isPassword: true,
                          obscureText: _hidePass,
                          suffixIcon: IconButton(
                            icon: Icon(
                              _hidePass
                                  ? Icons.visibility_off
                                  : Icons.visibility,
                            ),
                            onPressed: () =>
                                setState(() => _hidePass = !_hidePass),
                          ),
                          validator: (v) => v!.length < 6
                              ? 'كلمة المرور 6 أحرف على الأقل'
                              : null,
                        ),

                        const SizedBox(height: 40),
                        GradientButton(
                          text: 'تسجيل دخول',
                          begin: Alignment.centerRight,
                          end: Alignment.centerLeft,
                          onPressed: _login,
                        ),

                        const SizedBox(height: 20),
                        Center(
                          child: Column(
                            children: [
                              Text('هل أنت مدير جديد؟',
                                  style:
                                  TextStyle(color: Colors.grey[600])),
                              GestureDetector(
                                onTap: () => Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (_) => const SignupScreen()),
                                ),
                                child: const Text(
                                  'إنشاء حساب مدير',
                                  style: TextStyle(
                                    decoration: TextDecoration.underline,
                                    fontWeight: FontWeight.bold,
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
