import 'package:material_ui/material_ui.dart';
import '../../models/reco_models.dart';
import '../../theme/reco_theme.dart';
import '../../widgets/reco_logo.dart';
import '../../widgets/shared_widgets.dart';
import '../../widgets/uae_map_widget.dart';

class AdminDashboardScreen extends StatelessWidget {
  const AdminDashboardScreen({super.key, required this.state});

  final AppState state;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: state,
      builder: (context, _) {
        return Scaffold(
          backgroundColor: RecoColors.navyDark,
          body: SafeArea(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
              children: [
                // Admin Top Header matching Image 1's bottom dashboard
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
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.workspace_premium_rounded,
                              color: RecoColors.gold, size: 22),
                          SizedBox(width: 6),
                          Text(
                            'لوحة التحكم - Reco Admin',
                            style: TextStyle(
                              fontFamily: 'Tajawal',
                              fontSize: 18,
                              fontWeight: FontWeight.w800,
                              color: RecoColors.white,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const DriverAvatar(radius: 17, showBorder: true),
                  ],
                ),
                const SizedBox(height: 14),
                // 4 KPI Cards matching Image 1 exactly
                GridView.count(
                  crossAxisCount: 2,
                  mainAxisSpacing: 12,
                  crossAxisSpacing: 12,
                  childAspectRatio: 1.48,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  children: const [
                    _KpiCard(
                      value: '1,248',
                      label: 'إجمالي الطلبات',
                      trend: '+12% ↑',
                      icon: Icons.directions_car_rounded,
                      accentColor: Color(0xFF3B82F6),
                    ),
                    _KpiCard(
                      value: '1,112',
                      label: 'الرحلات المكتملة',
                      trend: '+10% ↑',
                      icon: Icons.check_circle_rounded,
                      accentColor: RecoColors.greenBright,
                    ),
                    _KpiCard(
                      value: '487',
                      label: 'السائقين النشطين',
                      trend: '+8% ↑',
                      icon: Icons.person_pin_circle_rounded,
                      accentColor: RecoColors.gold,
                    ),
                    _KpiCard(
                      value: '382,750',
                      label: 'إجمالي الإيرادات (د.إ)',
                      trend: '+15% ↑',
                      icon: Icons.account_balance_wallet_rounded,
                      accentColor: Color(0xFFA855F7),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                // Dual-Line Statistics Chart matching Image 1
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: RecoColors.navyCard,
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(color: RecoColors.navyBorder),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'إحصائيات الطلبات',
                            style: TextStyle(
                              fontFamily: 'Tajawal',
                              fontSize: 16,
                              fontWeight: FontWeight.w800,
                              color: RecoColors.white,
                            ),
                          ),
                          Row(
                            children: [
                              _LegendDot(
                                  color: Color(0xFF38BDF8), label: 'الطلبات'),
                              SizedBox(width: 10),
                              _LegendDot(
                                  color: RecoColors.gold, label: 'المكتملة'),
                            ],
                          ),
                        ],
                      ),
                      const SizedBox(height: 14),
                      SizedBox(
                        height: 150,
                        width: double.infinity,
                        child: CustomPaint(painter: _OrdersChartPainter()),
                      ),
                      const SizedBox(height: 8),
                      const Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          _AxisDay('السبت'),
                          _AxisDay('الأحد'),
                          _AxisDay('الاثنين'),
                          _AxisDay('الثلاثاء'),
                          _AxisDay('الأربعاء'),
                          _AxisDay('الخميس'),
                          _AxisDay('الجمعة'),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                // Live Orders Map matching Image 1
                Container(
                  decoration: BoxDecoration(
                    color: RecoColors.navyCard,
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(color: RecoColors.navyBorder),
                  ),
                  clipBehavior: Clip.antiAlias,
                  child: Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 12,
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text(
                              'مواقع الطلبات الحية',
                              style: TextStyle(
                                fontFamily: 'Tajawal',
                                fontSize: 16,
                                fontWeight: FontWeight.w800,
                                color: RecoColors.white,
                              ),
                            ),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 3,
                              ),
                              decoration: BoxDecoration(
                                color: RecoColors.green.withValues(alpha: 0.22),
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: const Row(
                                children: [
                                  Icon(Icons.circle,
                                      size: 8, color: RecoColors.greenBright),
                                  SizedBox(width: 5),
                                  Text(
                                    'Live',
                                    style: TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w800,
                                      color: RecoColors.greenBright,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(
                        height: 170,
                        width: double.infinity,
                        child: UaeStylizedMap(
                          showTruckPins: true,
                          showUserPulse: false,
                          compactPins: true,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                // Service management toggles
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: RecoColors.navyCard,
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(color: RecoColors.navyBorder),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'إدارة الخدمات',
                        style: TextStyle(
                          fontFamily: 'Tajawal',
                          fontSize: 16,
                          fontWeight: FontWeight.w800,
                          color: RecoColors.white,
                        ),
                      ),
                      const SizedBox(height: 8),
                      ...ServiceType.values.map((s) {
                        final enabled = state.adminEnabledServices[s] ?? true;
                        return SwitchListTile(
                          contentPadding: EdgeInsets.zero,
                          activeThumbColor: RecoColors.greenBright,
                          title: Text(
                            s.title,
                            style: const TextStyle(
                              fontFamily: 'Tajawal',
                              fontSize: 14,
                              fontWeight: FontWeight.w700,
                              color: RecoColors.white,
                            ),
                          ),
                          secondary: Icon(s.icon, color: RecoColors.gold),
                          value: enabled,
                          onChanged: (_) => state.toggleAdminService(s),
                        );
                      }),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                // Latest orders table matching Image 1
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: RecoColors.navyCard,
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(color: RecoColors.navyBorder),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'أحدث الطلبات',
                        style: TextStyle(
                          fontFamily: 'Tajawal',
                          fontSize: 16,
                          fontWeight: FontWeight.w800,
                          color: RecoColors.white,
                        ),
                      ),
                      const SizedBox(height: 10),
                      ...state.orders.take(3).map((o) {
                        return Padding(
                          padding: const EdgeInsets.symmetric(vertical: 6),
                          child: Row(
                            children: [
                              Text(
                                o.id,
                                style: const TextStyle(
                                  fontFamily: 'Tajawal',
                                  fontSize: 13,
                                  fontWeight: FontWeight.w800,
                                  color: RecoColors.gold,
                                ),
                              ),
                              const SizedBox(width: 10),
                              Expanded(
                                child: Text(
                                  '${o.pickup} ← ${o.dropoff}',
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                    fontFamily: 'Tajawal',
                                    fontSize: 13,
                                    color: RecoColors.white,
                                  ),
                                ),
                              ),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 10,
                                  vertical: 3,
                                ),
                                decoration: BoxDecoration(
                                  color: RecoColors.green.withValues(alpha: 0.2),
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Text(
                                  o.statusLabel,
                                  style: const TextStyle(
                                    fontFamily: 'Tajawal',
                                    fontSize: 11,
                                    fontWeight: FontWeight.w700,
                                    color: RecoColors.greenBright,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        );
                      }),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                GoldButton(
                  label: 'العودة إلى تطبيق العميل',
                  icon: Icons.phone_android_rounded,
                  onPressed: () => state.switchRole(AppRole.customer),
                ),
                const SizedBox(height: 12),
                const Center(
                  child: RecoLogo(
                    scale: 0.55,
                    showArabicSubtitle: false,
                    showTagline: true,
                    tagline: 'مع Reco .. رحلتك آمنة دائماً',
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _KpiCard extends StatelessWidget {
  const _KpiCard({
    required this.value,
    required this.label,
    required this.trend,
    required this.icon,
    required this.accentColor,
  });

  final String value;
  final String label;
  final String trend;
  final IconData icon;
  final Color accentColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topRight,
          end: Alignment.bottomLeft,
          colors: [
            accentColor.withValues(alpha: 0.22),
            RecoColors.navyCard,
          ],
        ),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: accentColor.withValues(alpha: 0.35)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              CircleAvatar(
                radius: 15,
                backgroundColor: accentColor.withValues(alpha: 0.22),
                child: Icon(icon, color: accentColor, size: 17),
              ),
              Text(
                trend,
                style: const TextStyle(
                  fontFamily: 'Tajawal',
                  fontSize: 11,
                  fontWeight: FontWeight.w800,
                  color: RecoColors.greenBright,
                ),
              ),
            ],
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                value,
                style: const TextStyle(
                  fontFamily: 'Tajawal',
                  fontSize: 20,
                  fontWeight: FontWeight.w800,
                  color: RecoColors.white,
                  height: 1.0,
                ),
              ),
              Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontFamily: 'Tajawal',
                  fontSize: 11,
                  color: RecoColors.textMutedLight,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _LegendDot extends StatelessWidget {
  const _LegendDot({required this.color, required this.label});

  final Color color;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 8,
          height: 8,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(width: 4),
        Text(
          label,
          style: const TextStyle(
            fontFamily: 'Tajawal',
            fontSize: 11,
            color: RecoColors.textMutedLight,
          ),
        ),
      ],
    );
  }
}

class _AxisDay extends StatelessWidget {
  const _AxisDay(this.label);
  final String label;

  @override
  Widget build(BuildContext context) {
    return Text(
      label,
      style: const TextStyle(
        fontFamily: 'Tajawal',
        fontSize: 10,
        color: RecoColors.textMutedLight,
      ),
    );
  }
}

class _OrdersChartPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    final gridPaint = Paint()
      ..color = RecoColors.navyBorder.withValues(alpha: 0.6)
      ..strokeWidth = 1;
    for (var i = 0; i <= 3; i++) {
      final y = h * (i / 3);
      canvas.drawLine(Offset(0, y), Offset(w, y), gridPaint);
    }

    final totalPts = [0.62, 0.44, 0.25, 0.36, 0.48, 0.28, 0.22];
    final donePts = [0.74, 0.56, 0.40, 0.50, 0.58, 0.42, 0.34];

    _drawSmoothLine(canvas, size, totalPts, const Color(0xFF38BDF8));
    _drawSmoothLine(canvas, size, donePts, RecoColors.gold);
  }

  void _drawSmoothLine(
    Canvas canvas,
    Size size,
    List<double> ys,
    Color color,
  ) {
    final path = Path();
    final area = Path();
    final step = size.width / (ys.length - 1);

    for (var i = 0; i < ys.length; i++) {
      final x = step * i;
      final y = ys[i] * size.height;
      if (i == 0) {
        path.moveTo(x, y);
        area.moveTo(x, size.height);
        area.lineTo(x, y);
      } else {
        final prevX = step * (i - 1);
        final prevY = ys[i - 1] * size.height;
        final cx = (prevX + x) / 2;
        path.cubicTo(cx, prevY, cx, y, x, y);
        area.cubicTo(cx, prevY, cx, y, x, y);
      }
    }
    area.lineTo(size.width, size.height);
    area.close();

    canvas.drawPath(
      area,
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            color.withValues(alpha: 0.28),
            color.withValues(alpha: 0.0),
          ],
        ).createShader(Offset.zero & size),
    );
    canvas.drawPath(
      path,
      Paint()
        ..color = color
        ..strokeWidth = 2.8
        ..style = PaintingStyle.stroke
        ..strokeCap = StrokeCap.round,
    );

    for (var i = 0; i < ys.length; i++) {
      final pt = Offset(step * i, ys[i] * size.height);
      canvas.drawCircle(pt, 4, Paint()..color = color);
      canvas.drawCircle(pt, 2, Paint()..color = RecoColors.navyCard);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
