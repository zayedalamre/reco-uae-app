import 'package:material_ui/material_ui.dart';
import '../../models/reco_models.dart';
import '../../theme/reco_theme.dart';
import '../../widgets/shared_widgets.dart';
import '../../widgets/uae_map_widget.dart';
import 'driver_new_request_screen.dart';

class DriverHomeScreen extends StatelessWidget {
  const DriverHomeScreen({super.key, required this.state});

  final AppState state;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: state,
      builder: (context, _) {
        return ListView(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 20),
          children: [
            // Header with quick role switcher
            Row(
              children: [
                IconButton(
                  onPressed: () {
                    showModalBottomSheet<void>(
                      context: context,
                      backgroundColor: Colors.transparent,
                      builder: (ctx) => RoleSwitcherSheet(
                        currentRoleIndex: state.role.index,
                        onSelectRole: (idx) {
                          Navigator.of(ctx).pop();
                          state.switchRole(AppRole.values[idx]);
                        },
                      ),
                    );
                  },
                  icon: const Icon(Icons.menu_rounded, color: RecoColors.white),
                ),
                const Expanded(
                  child: Text(
                    'لوحة التحكم - السائق',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontFamily: 'Tajawal',
                      fontSize: 19,
                      fontWeight: FontWeight.w800,
                      color: RecoColors.white,
                    ),
                  ),
                ),
                const SizedBox(width: 48),
              ],
            ),
            const SizedBox(height: 8),
            // Driver profile card matching both images
            Container(
              padding: const EdgeInsets.all(14),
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
                        SizedBox(height: 2),
                        Row(
                          children: [
                            Icon(Icons.star_rounded,
                                color: RecoColors.gold, size: 19),
                            SizedBox(width: 4),
                            Text(
                              '4.9  •  سائق معتمد',
                              style: TextStyle(
                                fontFamily: 'Tajawal',
                                fontSize: 13,
                                fontWeight: FontWeight.w700,
                                color: RecoColors.textMutedLight,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            // 2 Stat Cards: أرباح اليوم & عدد الرحلات
            Row(
              children: [
                Expanded(
                  child: _DriverStatBox(
                    value: '${state.driverTodayEarnings} د.إ',
                    label: 'أرباح اليوم',
                    valueColor: RecoColors.gold,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _DriverStatBox(
                    value: '${state.driverTodayTrips}',
                    label: 'عدد الرحلات',
                    valueColor: RecoColors.white,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            // Green Availability Toggle Pill matching both images
            Material(
              color: state.driverOnline
                  ? RecoColors.green
                  : RecoColors.navyElevated,
              borderRadius: BorderRadius.circular(32),
              child: InkWell(
                onTap: () => state.toggleDriverOnline(!state.driverOnline),
                borderRadius: BorderRadius.circular(32),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 12,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const SizedBox(width: 44),
                      Text(
                        state.driverOnline ? 'متاح للعمل' : 'غير متاح حالياً',
                        style: const TextStyle(
                          fontFamily: 'Tajawal',
                          fontSize: 18,
                          fontWeight: FontWeight.w800,
                          color: Colors.white,
                        ),
                      ),
                      Container(
                        width: 34,
                        height: 34,
                        decoration: const BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          state.driverOnline
                              ? Icons.check_rounded
                              : Icons.pause_rounded,
                          color: state.driverOnline
                              ? RecoColors.green
                              : RecoColors.navyDark,
                          size: 22,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 16),
            // High demand heatmap section matching image 2
            Container(
              decoration: BoxDecoration(
                color: RecoColors.navyCard,
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: RecoColors.navyBorder),
              ),
              clipBehavior: Clip.antiAlias,
              child: Column(
                children: [
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 10,
                    ),
                    color: RecoColors.navyPrimary,
                    child: const Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            Icon(Icons.local_fire_department_rounded,
                                color: RecoColors.gold, size: 18),
                            SizedBox(width: 6),
                            Text(
                              'مناطق الطلب العالية',
                              style: TextStyle(
                                fontFamily: 'Tajawal',
                                fontSize: 15,
                                fontWeight: FontWeight.w800,
                                color: RecoColors.white,
                              ),
                            ),
                          ],
                        ),
                        Text(
                          'مباشر',
                          style: TextStyle(
                            fontFamily: 'Tajawal',
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                            color: RecoColors.greenBright,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(
                    height: 190,
                    width: double.infinity,
                    child: UaeStylizedMap(
                      showHeatmap: true,
                      showTruckPins: false,
                      showUserPulse: false,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            GoldButton(
              label: 'محاكاة طلب جديد وارد',
              icon: Icons.notifications_active_rounded,
              onPressed: () {
                Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => DriverNewRequestScreen(state: state),
                  ),
                );
              },
            ),
          ],
        );
      },
    );
  }
}

class _DriverStatBox extends StatelessWidget {
  const _DriverStatBox({
    required this.value,
    required this.label,
    required this.valueColor,
  });

  final String value;
  final String label;
  final Color valueColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 12),
      decoration: BoxDecoration(
        color: RecoColors.navyCard,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: RecoColors.navyBorder),
      ),
      child: Column(
        children: [
          Text(
            value,
            style: TextStyle(
              fontFamily: 'Tajawal',
              fontSize: 22,
              fontWeight: FontWeight.w800,
              color: valueColor,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            style: const TextStyle(
              fontFamily: 'Tajawal',
              fontSize: 13,
              color: RecoColors.textMutedLight,
            ),
          ),
        ],
      ),
    );
  }
}
