import 'package:material_ui/material_ui.dart';
import '../../models/reco_models.dart';
import '../../theme/reco_theme.dart';
import '../../widgets/shared_widgets.dart';
import 'add_car_screen.dart';

class CustomerMoreScreen extends StatelessWidget {
  const CustomerMoreScreen({super.key, required this.state});

  final AppState state;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: state,
      builder: (context, _) {
        return ListView(
          padding: const EdgeInsets.fromLTRB(16, 18, 16, 24),
          children: [
            const Text(
              'الحساب والمزيد',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontFamily: 'Tajawal',
                fontSize: 20,
                fontWeight: FontWeight.w800,
                color: RecoColors.white,
              ),
            ),
            const SizedBox(height: 18),
            // Profile card
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: RecoColors.navyCard,
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: RecoColors.navyBorder),
              ),
              child: Row(
                children: [
                  const CircleAvatar(
                    radius: 28,
                    backgroundColor: RecoColors.gold,
                    child: Icon(Icons.person_rounded,
                        color: RecoColors.navyDark, size: 32),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          state.isGuest ? 'مستخدم ضيف' : 'راشد الكتبي',
                          style: const TextStyle(
                            fontFamily: 'Tajawal',
                            fontSize: 17,
                            fontWeight: FontWeight.w800,
                            color: RecoColors.white,
                          ),
                        ),
                        const Text(
                          'دبي، الإمارات العربية المتحدة',
                          style: TextStyle(
                            fontFamily: 'Tajawal',
                            fontSize: 13,
                            color: RecoColors.textMutedLight,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 18),
            // Prominent mode switcher banner
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    RecoColors.gold.withValues(alpha: 0.22),
                    RecoColors.navyCard,
                  ],
                ),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: RecoColors.gold.withValues(alpha: 0.6)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Row(
                    children: [
                      Icon(Icons.swap_horiz_rounded, color: RecoColors.gold),
                      SizedBox(width: 8),
                      Text(
                        'التبديل بين أوضاع تطبيق ريكو',
                        style: TextStyle(
                          fontFamily: 'Tajawal',
                          fontSize: 15,
                          fontWeight: FontWeight.w800,
                          color: RecoColors.white,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Expanded(
                        child: GoldButton(
                          label: 'لوحة السائق',
                          height: 42,
                          icon: Icons.local_shipping_rounded,
                          onPressed: () => state.switchRole(AppRole.driver),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: GoldButton(
                          label: 'لوحة الإدارة',
                          height: 42,
                          icon: Icons.dashboard_rounded,
                          backgroundColor: RecoColors.navyElevated,
                          foregroundColor: RecoColors.gold,
                          onPressed: () => state.switchRole(AppRole.admin),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 18),
            _MenuRow(
              icon: Icons.directions_car_rounded,
              title: 'سياراتي المحفوظة',
              subtitle:
                  '${state.vehicle.name} (${state.vehicle.emirateCode} ${state.vehicle.plateNumber})',
              onTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) =>
                        AddCarScreen(state: state, returnOnly: true),
                  ),
                );
              },
            ),
            _MenuRow(
              icon: Icons.headset_mic_rounded,
              title: 'الدعم الفني 24/7',
              subtitle: 'تواصل معنا عبر الهاتف أو الدردشة الفورية',
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('الدعم الفني متاح على مدار الساعة: 800-RECO'),
                  ),
                );
              },
            ),
            _MenuRow(
              icon: Icons.shield_outlined,
              title: 'الأمان والموثوقية',
              subtitle: 'تغطية تأمينية شاملة أثناء النقل',
              onTap: () {},
            ),
            _MenuRow(
              icon: Icons.settings_outlined,
              title: 'الإعدادات واللغة',
              subtitle: 'العربية (الإمارات)',
              onTap: () {},
            ),
            const SizedBox(height: 8),
            _MenuRow(
              icon: Icons.logout_rounded,
              title: 'تسجيل الخروج',
              subtitle: 'العودة إلى شاشة الترحيب',
              iconColor: RecoColors.red,
              onTap: state.signOut,
            ),
          ],
        );
      },
    );
  }
}

class _MenuRow extends StatelessWidget {
  const _MenuRow({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
    this.iconColor = RecoColors.gold,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;
  final Color iconColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: RecoColors.navyCard,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: RecoColors.navyBorder),
      ),
      child: ListTile(
        onTap: onTap,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        leading: Icon(icon, color: iconColor),
        title: Text(
          title,
          style: const TextStyle(
            fontFamily: 'Tajawal',
            fontSize: 15,
            fontWeight: FontWeight.w700,
            color: RecoColors.white,
          ),
        ),
        subtitle: Text(
          subtitle,
          style: const TextStyle(
            fontFamily: 'Tajawal',
            fontSize: 12,
            color: RecoColors.textMutedLight,
          ),
        ),
        trailing: const Icon(
          Icons.chevron_left_rounded,
          color: RecoColors.textMutedLight,
        ),
      ),
    );
  }
}
