// screens/login_page.dart
/// شاشة تسجيل الدخول لمشروع 'محفظة السودان'. الشاشة مهيأة للغة العربية
/// (اتجاه من اليمين لليسار) ومكتفية ذاتياً بحيث يمكن استخدامها كنقطة
/// بداية للتطبيق.
///
/// المسؤوليات الرئيسية:
/// - جمع رقم الهاتف وكلمة المرور.
/// - تقديم تحقق بسيط على جهة العميل (validation).
/// - دعم إظهار/إخفاء كلمة المرور، خيار "تذكرني"، وزرود شبكات اجتماعية
///   كنماذج/نموذجية (placeholders).
/// - تأثير دخول بسيط لرأس الصفحة.
import 'package:flutter/material.dart';

/// A simple, interactive login page in Arabic (RTL).
class LoginPage extends StatefulWidget {
  const LoginPage({Key? key}) : super(key: key);

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage>
    with SingleTickerProviderStateMixin {
  // مفتاح الفورم و controllers لجعل الويجت مكتفي ذاتياً.
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _userController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  // حالة واجهة المستخدم
  bool _obscure = true; // هل كلمة المرور مخفية
  bool _remember = false; // حالة تذكرني

  // أنيميشن دخول بسيط لمنطقة الرأس
  late final AnimationController _animController;
  late final Animation<Offset> _slideAnim;
  late final Animation<double> _fadeAnim;

  @override
  void initState() {
    super.initState();
    _animController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 700),
    );

    _slideAnim = Tween<Offset>(
      begin: const Offset(0, -0.2),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _animController, curve: Curves.easeOut));

    _fadeAnim = CurvedAnimation(parent: _animController, curve: Curves.easeIn);

    // بدء أنيميشن دخول الرأس.
    _animController.forward();
  }

  @override
  void dispose() {
    _animController.dispose();
    _userController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  /// عرض رسالة قصيرة عبر SnackBar. دالة مساعدة لتجنب التكرار.
  void _showMessage(String message) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(message)));
  }

  /// تحقق من صحة النموذج ونفّذ إجراء تسجيل دخول تجريبي (محاكاة).
  ///
  /// في تطبيق حقيقي، هنا يتم استدعاء خدمة المصادقة ومعالجة الأخطاء والنجاح.
  void _submit() {
    if (_formKey.currentState?.validate() ?? false) {
      // Dismiss the keyboard and show a success placeholder.
      FocusScope.of(context).unfocus();
      _showMessage('تم تسجيل الدخول بنجاح');
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      resizeToAvoidBottomInset: true,
      body: SafeArea(
        child: Directionality(
          textDirection: TextDirection.rtl,
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const SizedBox(height: 12),

                // رأس الصفحة مع تأثير دخول (انزلاق وظهور تدريجي)
                SlideTransition(
                  position: _slideAnim,
                  child: FadeTransition(
                    opacity: _fadeAnim,
                    child: _buildHeader(),
                  ),
                ),

                const SizedBox(height: 20),

                // بطاقة تحتوي الحقول وإجراءات النموذج.
                Card(
                  elevation: 6,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Form(
                      key: _formKey,
                      child: Column(
                        children: [
                          // حقل رقم الهاتف
                          TextFormField(
                            controller: _userController,
                            keyboardType: TextInputType.phone,
                            decoration: const InputDecoration(
                              prefixIcon: Icon(Icons.phone_android),
                              labelText: 'رقم الهاتف',
                              hintText: '09xxxxxxx',
                            ),
                            validator: (v) {
                              if (v == null || v.trim().isEmpty) {
                                return 'الرجاء إدخال رقم الهاتف';
                              }
                              if (v.trim().length < 8) {
                                return 'رجاءَ التحقق من رقم الهاتف';
                              }
                              return null;
                            },
                          ),

                          const SizedBox(height: 12),

                          // حقل كلمة المرور مع زر إظهار/إخفاء
                          TextFormField(
                            controller: _passwordController,
                            obscureText: _obscure,
                            decoration: InputDecoration(
                              prefixIcon: const Icon(Icons.lock),
                              labelText: 'كلمة المرور',
                              suffixIcon: IconButton(
                                icon: Icon(
                                  _obscure
                                      ? Icons.visibility
                                      : Icons.visibility_off,
                                ),
                                onPressed:
                                    () => setState(() => _obscure = !_obscure),
                              ),
                            ),
                            validator: (v) {
                              if (v == null || v.isEmpty) {
                                return 'الرجاء إدخال كلمة المرور';
                              }
                              if (v.length < 6) return 'الحد الأدنى 6 أحرف';
                              return null;
                            },
                          ),

                          const SizedBox(height: 8),

                          // صف خيارات: تذكرني ونسيت كلمة المرور
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Row(
                                children: [
                                  Checkbox(
                                    value: _remember,
                                    onChanged:
                                        (v) => setState(
                                          () => _remember = v ?? false,
                                        ),
                                  ),
                                  const Text('تذكرني'),
                                ],
                              ),
                              TextButton(
                                onPressed:
                                    () => _showMessage('استعادة كلمة المرور'),
                                child: const Text('نسيت كلمة المرور؟'),
                              ),
                            ],
                          ),

                          const SizedBox(height: 8),

                          // الزر الأساسي: تسجيل الدخول
                          SizedBox(
                            width: double.infinity,
                            height: 48,
                            child: ElevatedButton(
                              onPressed: _submit,
                              style: ElevatedButton.styleFrom(
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                elevation: 3,
                              ),
                              child: const Text(
                                'تسجيل الدخول',
                                style: TextStyle(fontSize: 16),
                              ),
                            ),
                          ),

                          const SizedBox(height: 12),

                          // فاصل وكلمة "أو"
                          Row(
                            children: const [
                              Expanded(child: Divider()),
                              SizedBox(width: 8),
                              Text('أو'),
                              SizedBox(width: 8),
                              Expanded(child: Divider()),
                            ],
                          ),

                          const SizedBox(height: 12),

                          // أزرار شبكات اجتماعية (نماذج)
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              _socialButton(Icons.g_mobiledata, 'جوجل'),
                              const SizedBox(width: 12),
                              _socialButton(Icons.facebook, 'فيسبوك'),
                              const SizedBox(width: 12),
                              _socialButton(Icons.alternate_email, 'بريد'),
                            ],
                          ),

                          const SizedBox(height: 12),

                          TextButton(
                            onPressed: () => _showMessage('سجل الآن'),
                            child: const Text('إنشاء حساب جديد'),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                // Footer note
                Text(
                  ' محفظة السودان',
                  textAlign: TextAlign.center,
                  style: theme.textTheme.bodySmall,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  /// Simple social button used as a placeholder for real OAuth flows.
  Widget _socialButton(IconData icon, String label) {
    return ElevatedButton.icon(
      onPressed: () => _showMessage('تسجيل عبر $label'),
      icon: Icon(icon, size: 18),
      label: Text(label),
      style: ElevatedButton.styleFrom(
        elevation: 0,
        backgroundColor: Colors.grey.shade100,
        foregroundColor: Colors.black87,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
    );
  }

  /// Build the header area with gradient, icon and short subtitle.
  Widget _buildHeader() {
    return Column(
      children: [
        Container(
          height: 140,
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFF0D47A1), Color(0xFF1976D2)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.15),
                blurRadius: 8,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Center(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.2),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.account_balance_wallet,
                    color: Colors.white,
                    size: 36,
                  ),
                ),
                const SizedBox(width: 12),
                const Text(
                  'محفظة السودان',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 14),
        const Text(
          'سجل دخولك لتتمكن من إدارة أموالك بسهولة وأمان',
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 14),
        ),
      ],
    );
  }
}
