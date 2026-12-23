import 'package:material_ui/material_ui.dart';
import '../../models/reco_models.dart';
import '../../theme/reco_theme.dart';
import '../../widgets/shared_widgets.dart';

class DriverSettingsScreen extends StatelessWidget {
  const DriverSettingsScreen({super.key, required this.state});

  final AppState state;

  @override
  Widget build(BuildContext context) {
    final items = [
      (Icons.local_shipping_rounded, 'مركباتي وقدرات السطحة', RecoColors.white),
      (Icons.history_rounded, 'سجل الرحلات', RecoColors.white),
      (Icons.account_balance_wallet_rounded, 'المحفظة والمدفوعات', RecoColors.gold),
      (Icons.star_rounded, 'التقييمات', RecoColors.gold),
      (Icons.help_outline_rounded, 'الدعم والمساعدة', RecoColors.white),
      (Icons.settings_rounded, 'الإعدادات', RecoColors.white),
    ];

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
      children: [
        const Text(
          'الإعدادات والحساب',
          textAlign: TextAlign.center,
          style: TextStyle(
            fontFamily: 'Tajawal',
            fontSize: 20,
            fontWeight: FontWeight.w800,
            color: RecoColors.white,
          ),
        ),
        const SizedBox(height: 16),
        // Driver header matching Image 2
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: RecoColors.navyCard,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: RecoColors.navyBorder),
          ),
          child: const Row(
            children: [
              DriverAvatar(radius: 30, showBorder: true),
              SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'أحمد محمد',
                      style: TextStyle(
                        fontFamily: 'Tajawal',
                        fontSize: 19,
                        fontWeight: FontWeight.w800,
                        color: RecoColors.white,
                      ),
                    ),
                    Text(
                      'سائق معتمد • سطحة هيدروليك',
                      style: TextStyle(
                        fontFamily: 'Tajawal',
                        fontSize: 13,
                        color: RecoColors.gold,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),
        // Switch back to Customer / Admin
        Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: RecoColors.navyCard,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: RecoColors.gold.withValues(alpha: 0.45)),
          ),
          child: Row(
            children: [
              Expanded(
                child: GoldButton(
                  label: 'وضع العميل',
                  height: 42,
                  icon: Icons.person_rounded,
                  onPressed: () => state.switchRole(AppRole.customer),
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
        ),
        const SizedBox(height: 14),
        // Menu items matching Image 2
        Container(
          decoration: BoxDecoration(
            color: RecoColors.navyCard,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: RecoColors.navyBorder),
          ),
          child: Column(
            children: [
              for (var i = 0; i < items.length; i++) ...[
                ListTile(
                  leading: Icon(items[i].$1, color: items[i].$3),
                  title: Text(
                    items[i].$2,
                    style: const TextStyle(
                      fontFamily: 'Tajawal',
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                      color: RecoColors.white,
                    ),
                  ),
                  trailing: const Icon(
                    Icons.chevron_left_rounded,
                    color: RecoColors.textMutedLight,
                  ),
                  onTap: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('فتح قسم: ${items[i].$2}'),
                        duration: const Duration(seconds: 1),
                      ),
                    );
                  },
                ),
                if (i < items.length - 1)
                  const Divider(
                    color: RecoColors.navyBorder,
                    height: 1,
                    indent: 56,
                  ),
              ],
            ],
          ),
        ),
        const SizedBox(height: 14),
        Container(
          decoration: BoxDecoration(
            color: RecoColors.navyCard,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: RecoColors.navyBorder),
          ),
          child: ListTile(
            leading: const Icon(Icons.logout_rounded, color: RecoColors.red),
            title: const Text(
              'تسجيل الخروج',
              style: TextStyle(
                fontFamily: 'Tajawal',
                fontSize: 15,
                fontWeight: FontWeight.w700,
                color: RecoColors.red,
              ),
            ),
            onTap: state.signOut,
          ),
        ),
      ],
    );
  }
}
