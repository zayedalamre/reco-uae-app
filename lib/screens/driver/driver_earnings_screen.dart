import 'package:material_ui/material_ui.dart';
import '../../models/reco_models.dart';
import '../../theme/reco_theme.dart';
import '../../widgets/shared_widgets.dart';

class DriverEarningsScreen extends StatelessWidget {
  const DriverEarningsScreen({super.key, required this.state});

  final AppState state;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: state,
      builder: (context, _) {
        final period = state.driverEarningsPeriod;
        final gross = switch (period) {
          0 => state.driverTodayEarnings,
          1 => 2850,
          _ => 11400,
        };
        final commission = (gross * 0.14).round();
        final net = gross - commission;

        return ListView(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 20),
          children: [
            const Text(
              'أرباح السائق',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontFamily: 'Tajawal',
                fontSize: 20,
                fontWeight: FontWeight.w800,
                color: RecoColors.white,
              ),
            ),
            const SizedBox(height: 16),
            // Period Tabs: اليوم / هذا الأسبوع / هذا الشهر
            Container(
              padding: const EdgeInsets.all(4),
              decoration: BoxDecoration(
                color: RecoColors.navyCard,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: RecoColors.navyBorder),
              ),
              child: Row(
                children: [
                  _PeriodTab(
                    label: 'اليوم',
                    active: period == 0,
                    onTap: () => state.setDriverEarningsPeriod(0),
                  ),
                  _PeriodTab(
                    label: 'هذا الأسبوع',
                    active: period == 1,
                    onTap: () => state.setDriverEarningsPeriod(1),
                  ),
                  _PeriodTab(
                    label: 'هذا الشهر',
                    active: period == 2,
                    onTap: () => state.setDriverEarningsPeriod(2),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 18),
            // White earnings summary card matching both images
            Container(
              decoration: BoxDecoration(
                color: RecoColors.surfaceLight,
                borderRadius: BorderRadius.circular(22),
              ),
              clipBehavior: Clip.antiAlias,
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  Text(
                    '$gross د.إ',
                    style: const TextStyle(
                      fontFamily: 'Tajawal',
                      fontSize: 38,
                      fontWeight: FontWeight.w800,
                      color: RecoColors.textDark,
                      height: 1.05,
                    ),
                  ),
                  const Text(
                    'إجمالي الأرباح',
                    style: TextStyle(
                      fontFamily: 'Tajawal',
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                      color: RecoColors.textMutedDark,
                    ),
                  ),
                  const SizedBox(height: 18),
                  const Divider(color: Color(0xFFDDE4EE)),
                  const SizedBox(height: 10),
                  _EarningRow(label: 'المبالغ الإجمالية', value: '$gross د.إ'),
                  const SizedBox(height: 8),
                  _EarningRow(
                    label: 'عمولة الشركة (14%)',
                    value: '- $commission د.إ',
                  ),
                  const SizedBox(height: 16),
                  // Highlighted Net Profit Strip
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 14,
                    ),
                    decoration: BoxDecoration(
                      color: RecoColors.goldSoft,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'صافي الأرباح',
                          style: TextStyle(
                            fontFamily: 'Tajawal',
                            fontSize: 16,
                            fontWeight: FontWeight.w800,
                            color: RecoColors.textDark,
                          ),
                        ),
                        Text(
                          '$net د.إ',
                          style: const TextStyle(
                            fontFamily: 'Tajawal',
                            fontSize: 20,
                            fontWeight: FontWeight.w800,
                            color: RecoColors.textDark,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 18),
                  GoldButton(
                    label: 'طلب سحب الأرباح',
                    icon: Icons.account_balance_rounded,
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            'تم إرسال طلب تحويل مبلغ $net د.إ إلى حسابك البنكي',
                          ),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}

class _PeriodTab extends StatelessWidget {
  const _PeriodTab({
    required this.label,
    required this.active,
    required this.onTap,
  });

  final String label;
  final bool active;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Material(
        color: active ? RecoColors.navyElevated : Colors.transparent,
        borderRadius: BorderRadius.circular(10),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(10),
          child: Container(
            padding: const EdgeInsets.symmetric(vertical: 10),
            alignment: Alignment.center,
            child: Text(
              label,
              style: TextStyle(
                fontFamily: 'Tajawal',
                fontSize: 14,
                fontWeight: active ? FontWeight.w800 : FontWeight.w600,
                color: active ? RecoColors.gold : RecoColors.textMutedLight,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _EarningRow extends StatelessWidget {
  const _EarningRow({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontFamily: 'Tajawal',
            fontSize: 15,
            color: RecoColors.textMutedDark,
          ),
        ),
        Text(
          value,
          style: const TextStyle(
            fontFamily: 'Tajawal',
            fontSize: 16,
            fontWeight: FontWeight.w800,
            color: RecoColors.textDark,
          ),
        ),
      ],
    );
  }
}
