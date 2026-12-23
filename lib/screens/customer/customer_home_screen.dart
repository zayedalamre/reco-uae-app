import 'package:material_ui/material_ui.dart';
import '../../models/reco_models.dart';
import '../../theme/reco_theme.dart';
import '../../widgets/reco_logo.dart';
import '../../widgets/shared_widgets.dart';
import '../../widgets/uae_map_widget.dart';
import 'select_service_screen.dart';

class CustomerHomeScreen extends StatelessWidget {
  const CustomerHomeScreen({super.key, required this.state});

  final AppState state;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Top Dark App Bar matching both images
        Container(
          color: RecoColors.navyDark,
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
          child: Row(
            children: [
              IconButton(
                onPressed: () => _openRoleSwitcher(context),
                tooltip: 'تبديل الواجهة',
                icon: const Icon(
                  Icons.menu_rounded,
                  color: RecoColors.white,
                  size: 26,
                ),
              ),
              const Expanded(
                child: Center(
                  child: RecoLogo(
                    scale: 0.62,
                    showArabicSubtitle: false,
                  ),
                ),
              ),
              Stack(
                children: [
                  IconButton(
                    onPressed: () => _showNotifications(context),
                    icon: const Icon(
                      Icons.notifications_none_rounded,
                      color: RecoColors.white,
                      size: 26,
                    ),
                  ),
                  Positioned(
                    right: 11,
                    top: 11,
                    child: Container(
                      width: 8,
                      height: 8,
                      decoration: const BoxDecoration(
                        color: RecoColors.gold,
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        // Map + Floating Bottom Service Sheet
        Expanded(
          child: Stack(
            children: [
              const Positioned.fill(
                child: UaeStylizedMap(
                  showTruckPins: true,
                  showUserPulse: true,
                ),
              ),
              // Floating location search pill
              Positioned(
                top: 14,
                left: 16,
                right: 16,
                child: Material(
                  color: RecoColors.navyDark.withValues(alpha: 0.90),
                  borderRadius: BorderRadius.circular(14),
                  elevation: 4,
                  child: InkWell(
                    borderRadius: BorderRadius.circular(14),
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (_) => SelectServiceScreen(state: state),
                        ),
                      );
                    },
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 12,
                      ),
                      child: Row(
                        children: [
                          const Icon(
                            Icons.my_location_rounded,
                            color: RecoColors.gold,
                            size: 20,
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  'موقعك الحالي',
                                  style: TextStyle(
                                    fontFamily: 'Tajawal',
                                    fontSize: 11,
                                    color: RecoColors.textMutedLight,
                                  ),
                                ),
                                Text(
                                  state.pickupLocation,
                                  style: const TextStyle(
                                    fontFamily: 'Tajawal',
                                    fontSize: 14,
                                    fontWeight: FontWeight.w700,
                                    color: RecoColors.white,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 5,
                            ),
                            decoration: BoxDecoration(
                              color: RecoColors.green.withValues(alpha: 0.2),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: const Text(
                              '4 سطحات قريبة',
                              style: TextStyle(
                                fontFamily: 'Tajawal',
                                fontSize: 11,
                                fontWeight: FontWeight.w700,
                                color: RecoColors.greenBright,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
              // Floating recenter button
              Positioned(
                left: 16,
                bottom: 186,
                child: FloatingActionButton.small(
                  heroTag: 'recenter_home',
                  backgroundColor: RecoColors.navyDark,
                  foregroundColor: RecoColors.gold,
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('تم تحديد موقعك: دبي - شارع الشيخ زايد'),
                        duration: Duration(seconds: 1),
                      ),
                    );
                  },
                  child: const Icon(Icons.gps_fixed_rounded),
                ),
              ),
              // Bottom dark navy card with 3 services matching both mockups
              Positioned(
                left: 0,
                right: 0,
                bottom: 0,
                child: Container(
                  padding: const EdgeInsets.fromLTRB(14, 16, 14, 14),
                  decoration: BoxDecoration(
                    color: RecoColors.navyDark,
                    borderRadius: const BorderRadius.vertical(
                      top: Radius.circular(24),
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.35),
                        blurRadius: 18,
                        offset: const Offset(0, -4),
                      ),
                    ],
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Row(
                        children: [
                          for (final service in ServiceType.values) ...[
                            Expanded(
                              child: _QuickServiceCard(
                                service: service,
                                isSelected: state.selectedService == service,
                                onTap: () {
                                  state.selectService(service);
                                  Navigator.of(context).push(
                                    MaterialPageRoute<void>(
                                      builder: (_) =>
                                          SelectServiceScreen(state: state),
                                    ),
                                  );
                                },
                              ),
                            ),
                            if (service != ServiceType.values.last)
                              const SizedBox(width: 10),
                          ],
                        ],
                      ),
                      const SizedBox(height: 12),
                      SizedBox(
                        width: double.infinity,
                        height: 46,
                        child: ElevatedButton.icon(
                          onPressed: () {
                            Navigator.of(context).push(
                              MaterialPageRoute<void>(
                                builder: (_) => SelectServiceScreen(state: state),
                              ),
                            );
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: RecoColors.gold,
                            foregroundColor: RecoColors.navyDark,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            textStyle: const TextStyle(
                              fontFamily: 'Tajawal',
                              fontSize: 16,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          icon: const Icon(Icons.local_shipping_rounded, size: 20),
                          label: const Text('اطلب سطحة الآن'),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  void _openRoleSwitcher(BuildContext context) {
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
  }

  void _showNotifications(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: RecoColors.navyPrimary,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(22)),
      ),
      builder: (ctx) {
        return const Padding(
          padding: EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'الإشعارات',
                style: TextStyle(
                  fontFamily: 'Tajawal',
                  fontSize: 18,
                  fontWeight: FontWeight.w800,
                  color: RecoColors.white,
                ),
              ),
              SizedBox(height: 14),
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: CircleAvatar(
                  backgroundColor: RecoColors.greenSoft,
                  child: Icon(Icons.local_shipping_rounded, color: RecoColors.green),
                ),
                title: Text(
                  'السائق في الطريق إليك',
                  style: TextStyle(fontFamily: 'Tajawal', fontWeight: FontWeight.w700),
                ),
                subtitle: Text(
                  'أحمد محمد سيصل خلال 8 دقائق للطلب #4826',
                  style: TextStyle(fontFamily: 'Tajawal', color: RecoColors.textMutedLight),
                ),
              ),
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: CircleAvatar(
                  backgroundColor: RecoColors.goldSoft,
                  child: Icon(Icons.local_offer_rounded, color: RecoColors.navyDark),
                ),
                title: Text(
                  'خصم 20% على نقل السيارات السليمة',
                  style: TextStyle(fontFamily: 'Tajawal', fontWeight: FontWeight.w700),
                ),
                subtitle: Text(
                  'استخدم الكود RECO20 عند الطلب بين الإمارات',
                  style: TextStyle(fontFamily: 'Tajawal', color: RecoColors.textMutedLight),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _QuickServiceCard extends StatelessWidget {
  const _QuickServiceCard({
    required this.service,
    required this.isSelected,
    required this.onTap,
  });

  final ServiceType service;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: isSelected ? RecoColors.navyElevated : RecoColors.navyCard,
      borderRadius: BorderRadius.circular(14),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(14),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 6),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
              color: isSelected
                  ? RecoColors.gold
                  : RecoColors.navyBorder.withValues(alpha: 0.7),
              width: isSelected ? 1.6 : 1,
            ),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: RecoColors.gold, width: 1.8),
                  color: RecoColors.gold.withValues(alpha: 0.12),
                ),
                child: Icon(
                  service.icon,
                  color: RecoColors.gold,
                  size: 24,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                service.shortTitle,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontFamily: 'Tajawal',
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  color: RecoColors.white,
                  height: 1.25,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
