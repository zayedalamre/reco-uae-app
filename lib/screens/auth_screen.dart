import 'package:material_ui/material_ui.dart';
import '../models/reco_models.dart';
import '../theme/reco_theme.dart';
import '../widgets/reco_logo.dart';
import '../widgets/shared_widgets.dart';

class AuthScreen extends StatelessWidget {
  const AuthScreen({super.key, required this.state});

  final AppState state;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: RecoColors.navyDark,
      body: Stack(
        children: [
          // Background hero photography
          Positioned.fill(
            child: Image.asset(
              'assets/images/hero_banner.jpg',
              fit: BoxFit.cover,
              alignment: Alignment.topCenter,
            ),
          ),
          // Deep navy cinematic gradient overlay
          Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    RecoColors.navyDark.withValues(alpha: 0.72),
                    RecoColors.navyDark.withValues(alpha: 0.42),
                    RecoColors.navyDark.withValues(alpha: 0.88),
                    RecoColors.navyDark,
                  ],
                  stops: const [0.0, 0.34, 0.56, 0.76],
                ),
              ),
            ),
          ),
          SafeArea(
            child: LayoutBuilder(
              builder: (context, constraints) {
                return SingleChildScrollView(
                  child: ConstrainedBox(
                    constraints: BoxConstraints(minHeight: constraints.maxHeight),
                    child: IntrinsicHeight(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
                        child: Column(
                          children: [
                            // Subtle UAE badge top-right
                            Align(
                              alignment: Alignment.centerRight,
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 12,
                                  vertical: 6,
                                ),
                                decoration: BoxDecoration(
                                  color: RecoColors.navyDark.withValues(alpha: 0.65),
                                  borderRadius: BorderRadius.circular(20),
                                  border: Border.all(
                                    color: RecoColors.gold.withValues(alpha: 0.45),
                                  ),
                                ),
                                child: const Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Icon(
                                      Icons.verified_rounded,
                                      size: 14,
                                      color: RecoColors.gold,
                                    ),
                                    SizedBox(width: 6),
                                    Text(
                                      'خدمة إماراتية 24/7',
                                      style: TextStyle(
                                        fontFamily: 'Tajawal',
                                        fontSize: 12,
                                        fontWeight: FontWeight.w700,
                                        color: RecoColors.white,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            const SizedBox(height: 18),
                            const RecoLogo(
                              scale: 1.15,
                              showArabicSubtitle: true,
                              showTagline: false,
                            ),
                            const SizedBox(height: 12),
                            const Text(
                              'مرحباً بك في ريكو',
                              style: TextStyle(
                                fontFamily: 'Tajawal',
                                fontSize: 24,
                                fontWeight: FontWeight.w800,
                                color: RecoColors.white,
                              ),
                            ),
                            const SizedBox(height: 4),
                            const Text(
                              'سهلنا عليك طلب السطحة .. أسرع وأضمن وأقرب إليك',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontFamily: 'Tajawal',
                                fontSize: 14,
                                color: RecoColors.textMutedLight,
                              ),
                            ),
                            const Spacer(),
                            const SizedBox(height: 180),
                            // Primary Gold CTA: تسجيل الدخول
                            GoldButton(
                              label: 'تسجيل الدخول',
                              icon: Icons.login_rounded,
                              onPressed: () => _showLoginModal(context),
                            ),
                            const SizedBox(height: 14),
                            // Social login divider
                            Row(
                              children: [
                                Expanded(
                                  child: Divider(
                                    color: Colors.white.withValues(alpha: 0.18),
                                  ),
                                ),
                                const Padding(
                                  padding: EdgeInsets.symmetric(horizontal: 12),
                                  child: Text(
                                    'أو المتابعة عبر',
                                    style: TextStyle(
                                      fontFamily: 'Tajawal',
                                      fontSize: 13,
                                      color: RecoColors.textMutedLight,
                                    ),
                                  ),
                                ),
                                Expanded(
                                  child: Divider(
                                    color: Colors.white.withValues(alpha: 0.18),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 12),
                            // Google & Apple buttons matching Image 1
                            _SocialButton(
                              label: 'تسجيل الدخول عبر Google',
                              leading: const _GoogleBadge(),
                              onPressed: () => state.signIn(),
                            ),
                            const SizedBox(height: 10),
                            _SocialButton(
                              label: 'تسجيل الدخول عبر Apple',
                              leading: const Icon(
                                Icons.apple_rounded,
                                color: Color(0xFF111111),
                                size: 24,
                              ),
                              onPressed: () => state.signIn(),
                            ),
                            const SizedBox(height: 12),
                            // Create account outlined button
                            SizedBox(
                              width: double.infinity,
                              height: 50,
                              child: OutlinedButton(
                                onPressed: () => _showLoginModal(context, isSignUp: true),
                                style: OutlinedButton.styleFrom(
                                  foregroundColor: RecoColors.gold,
                                  side: const BorderSide(
                                    color: RecoColors.gold,
                                    width: 1.4,
                                  ),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(14),
                                  ),
                                  textStyle: const TextStyle(
                                    fontFamily: 'Tajawal',
                                    fontSize: 16,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                child: const Text('إنشاء حساب جديد'),
                              ),
                            ),
                            const SizedBox(height: 6),
                            // Continue as Guest
                            TextButton(
                              onPressed: () => state.signIn(guest: true),
                              child: const Text(
                                'متابعة كضيف',
                                style: TextStyle(
                                  fontFamily: 'Tajawal',
                                  fontSize: 15,
                                  fontWeight: FontWeight.w700,
                                  color: RecoColors.white,
                                ),
                              ),
                            ),
                            const SizedBox(height: 4),
                            // Quick demo role hint
                            TextButton.icon(
                              onPressed: () {
                                state.switchRole(AppRole.driver);
                                state.signIn();
                              },
                              icon: const Icon(
                                Icons.local_shipping_outlined,
                                size: 16,
                                color: RecoColors.gold,
                              ),
                              label: const Text(
                                'الدخول المباشر كسائق (تجربة)',
                                style: TextStyle(
                                  fontFamily: 'Tajawal',
                                  fontSize: 13,
                                  color: RecoColors.goldSoft,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  void _showLoginModal(BuildContext context, {bool isSignUp = false}) {
    final phoneController = TextEditingController(text: '+971 50 123 4567');
    final nameController = TextEditingController(text: 'راشد الكتبي');

    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: RecoColors.navyPrimary,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (ctx) {
        return Padding(
          padding: EdgeInsets.fromLTRB(
            22,
            18,
            22,
            MediaQuery.of(ctx).viewInsets.bottom + 24,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Center(
                child: Container(
                  width: 44,
                  height: 4,
                  decoration: BoxDecoration(
                    color: RecoColors.navyBorder,
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Text(
                isSignUp ? 'إنشاء حساب جديد' : 'تسجيل الدخول',
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontFamily: 'Tajawal',
                  fontSize: 20,
                  fontWeight: FontWeight.w800,
                  color: RecoColors.white,
                ),
              ),
              const SizedBox(height: 16),
              if (isSignUp) ...[
                _DarkTextField(
                  controller: nameController,
                  label: 'الاسم الكامل',
                  icon: Icons.person_outline_rounded,
                ),
                const SizedBox(height: 12),
              ],
              _DarkTextField(
                controller: phoneController,
                label: 'رقم الهاتف الإماراتي',
                icon: Icons.phone_android_rounded,
                keyboardType: TextInputType.phone,
              ),
              const SizedBox(height: 18),
              GoldButton(
                label: isSignUp ? 'إنشاء الحساب والمتابعة' : 'متابعة',
                onPressed: () {
                  Navigator.of(ctx).pop();
                  state.signIn();
                },
              ),
            ],
          ),
        );
      },
    );
  }
}

class _SocialButton extends StatelessWidget {
  const _SocialButton({
    required this.label,
    required this.leading,
    required this.onPressed,
  });

  final String label;
  final Widget leading;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 50,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: RecoColors.white,
          foregroundColor: RecoColors.textDark,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
          textStyle: const TextStyle(
            fontFamily: 'Tajawal',
            fontSize: 15,
            fontWeight: FontWeight.w700,
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            leading,
            const SizedBox(width: 10),
            Text(label),
          ],
        ),
      ),
    );
  }
}

class _GoogleBadge extends StatelessWidget {
  const _GoogleBadge();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 24,
      height: 24,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: const Color(0xFFF3F6FA),
        shape: BoxShape.circle,
        border: Border.all(color: const Color(0xFFE1E6EE)),
      ),
      child: const Text(
        'G',
        style: TextStyle(
          fontSize: 15,
          fontWeight: FontWeight.w900,
          color: Color(0xFF4285F4),
          height: 1.0,
        ),
      ),
    );
  }
}

class _DarkTextField extends StatelessWidget {
  const _DarkTextField({
    required this.controller,
    required this.label,
    required this.icon,
    this.keyboardType,
  });

  final TextEditingController controller;
  final String label;
  final IconData icon;
  final TextInputType? keyboardType;

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      keyboardType: keyboardType,
      style: const TextStyle(
        fontFamily: 'Tajawal',
        color: RecoColors.white,
        fontSize: 15,
      ),
      decoration: InputDecoration(
        labelText: label,
        labelStyle: const TextStyle(
          fontFamily: 'Tajawal',
          color: RecoColors.textMutedLight,
        ),
        prefixIcon: Icon(icon, color: RecoColors.gold),
        filled: true,
        fillColor: RecoColors.navyCard,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: RecoColors.navyBorder),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: RecoColors.navyBorder),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: RecoColors.gold, width: 1.5),
        ),
      ),
    );
  }
}
