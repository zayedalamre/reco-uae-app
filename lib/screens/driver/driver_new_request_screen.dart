import 'dart:async';
import 'package:material_ui/material_ui.dart';
import '../../models/reco_models.dart';
import '../../theme/reco_theme.dart';
import '../../widgets/shared_widgets.dart';
import '../../widgets/uae_map_widget.dart';
import 'driver_navigation_screen.dart';

class DriverNewRequestScreen extends StatefulWidget {
  const DriverNewRequestScreen({super.key, required this.state});

  final AppState state;

  @override
  State<DriverNewRequestScreen> createState() => _DriverNewRequestScreenState();
}

class _DriverNewRequestScreenState extends State<DriverNewRequestScreen> {
  static const int _total = 45;
  int _left = _total;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (!mounted) return;
      if (_left > 0) {
        setState(() => _left -= 1);
      } else {
        _timer?.cancel();
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: RecoColors.navyDark,
      body: SafeArea(
        child: Column(
          children: [
            const RecoBackHeader(title: 'طلب جديد'),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(18, 6, 18, 16),
                child: Column(
                  children: [
                    // Circular countdown timer (00:45) matching both images
                    CountdownRing(secondsLeft: _left, totalSeconds: _total),
                    const SizedBox(height: 14),
                    // Vehicle image card
                    ClipRRect(
                      borderRadius: BorderRadius.circular(18),
                      child: SizedBox(
                        height: 170,
                        width: double.infinity,
                        child: Image.asset(
                          'assets/images/service_transport.jpg',
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    const SizedBox(height: 14),
                    // Route details dark card
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: RecoColors.navyCard,
                        borderRadius: BorderRadius.circular(18),
                        border: Border.all(color: RecoColors.navyBorder),
                      ),
                      child: const Column(
                        children: [
                          Row(
                            children: [
                              Icon(Icons.location_on_rounded,
                                  color: RecoColors.white, size: 20),
                              SizedBox(width: 8),
                              Expanded(
                                child: Text(
                                  'مول الإمارات - دبي',
                                  style: TextStyle(
                                    fontFamily: 'Tajawal',
                                    fontSize: 16,
                                    fontWeight: FontWeight.w800,
                                    color: RecoColors.white,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 8),
                          Row(
                            children: [
                              Icon(Icons.flag_rounded,
                                  color: RecoColors.gold, size: 20),
                              SizedBox(width: 8),
                              Expanded(
                                child: Text(
                                  'إلى أبوظبي - شارع الشيخ زايد',
                                  style: TextStyle(
                                    fontFamily: 'Tajawal',
                                    fontSize: 15,
                                    fontWeight: FontWeight.w700,
                                    color: RecoColors.textMutedLight,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          Divider(color: RecoColors.navyBorder, height: 24),
                          Text(
                            'المسافة: 140 كم',
                            style: TextStyle(
                              fontFamily: 'Tajawal',
                              fontSize: 15,
                              color: RecoColors.white,
                            ),
                          ),
                          SizedBox(height: 6),
                          Text(
                            'الربح المتوقع  220 د.إ',
                            style: TextStyle(
                              fontFamily: 'Tajawal',
                              fontSize: 22,
                              fontWeight: FontWeight.w800,
                              color: RecoColors.gold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            // Red Reject / Green Accept buttons matching both images
            Padding(
              padding: const EdgeInsets.fromLTRB(18, 8, 18, 18),
              child: Row(
                children: [
                  Expanded(
                    child: SizedBox(
                      height: 54,
                      child: ElevatedButton.icon(
                        onPressed: () => Navigator.of(context).pop(),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: RecoColors.red,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                          textStyle: const TextStyle(
                            fontFamily: 'Tajawal',
                            fontSize: 18,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        icon: const Icon(Icons.close_rounded, size: 24),
                        label: const Text('رفض'),
                      ),
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: SizedBox(
                      height: 54,
                      child: ElevatedButton.icon(
                        onPressed: () {
                          Navigator.of(context).pushReplacement(
                            MaterialPageRoute<void>(
                              builder: (_) =>
                                  DriverNavigationScreen(state: widget.state),
                            ),
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: RecoColors.green,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                          textStyle: const TextStyle(
                            fontFamily: 'Tajawal',
                            fontSize: 18,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        icon: const Icon(Icons.check_rounded, size: 24),
                        label: const Text('قبول'),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
