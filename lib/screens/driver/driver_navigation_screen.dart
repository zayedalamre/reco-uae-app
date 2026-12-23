import 'package:material_ui/material_ui.dart';
import '../../models/reco_models.dart';
import '../../theme/reco_theme.dart';
import '../../widgets/shared_widgets.dart';
import '../../widgets/uae_map_widget.dart';
import 'driver_docs_screen.dart';

class DriverNavigationScreen extends StatelessWidget {
  const DriverNavigationScreen({super.key, required this.state});

  final AppState state;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: RecoColors.navyDark,
      body: SafeArea(
        child: Column(
          children: [
            const RecoBackHeader(title: 'الملاحة إلى العميل'),
            // Green turn-by-turn instruction banner matching both images
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 10),
              child: Container(
                width: double.infinity,
                padding:
                    const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFF179B4C), Color(0xFF22BE60)],
                  ),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: const Row(
                  children: [
                    Icon(
                      Icons.turn_right_rounded,
                      color: Colors.white,
                      size: 40,
                    ),
                    SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'من 700 م',
                            style: TextStyle(
                              fontFamily: 'Tajawal',
                              fontSize: 20,
                              fontWeight: FontWeight.w800,
                              color: Colors.white,
                            ),
                          ),
                          Text(
                            'انعطف يميناً نحو شارع الشيخ زايد',
                            style: TextStyle(
                              fontFamily: 'Tajawal',
                              fontSize: 15,
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            // Animated Navigation Map
            const Expanded(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 16),
                child: ClipRRect(
                  borderRadius: BorderRadius.all(Radius.circular(18)),
                  child: UaeStylizedMap(
                    showRoute: true,
                    showTruckPins: false,
                    showUserPulse: false,
                    isNavigationMode: true,
                    animateTruck: true,
                  ),
                ),
              ),
            ),
            // Dark Bottom Telemetry Bar matching image 2
            Container(
              margin: const EdgeInsets.fromLTRB(16, 12, 16, 16),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: RecoColors.navyCard,
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: RecoColors.navyBorder),
              ),
              child: Column(
                children: [
                  const Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _NavStat(label: 'السرعة', value: '80 كم/س'),
                      _NavStat(label: 'الوصول خلال', value: '7 دقائق'),
                      _NavStat(label: 'المسافة', value: '3 كم'),
                    ],
                  ),
                  const SizedBox(height: 14),
                  Row(
                    children: [
                      Expanded(
                        child: GoldButton(
                          label: 'وصلت للعميل',
                          height: 48,
                          backgroundColor: RecoColors.green,
                          foregroundColor: Colors.white,
                          icon: Icons.camera_alt_rounded,
                          onPressed: () {
                            Navigator.of(context).pushReplacement(
                              MaterialPageRoute<void>(
                                builder: (_) => DriverDocsScreen(state: state),
                              ),
                            );
                          },
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: GoldButton(
                          label: 'إيقاف الملاحة',
                          height: 48,
                          backgroundColor: RecoColors.red,
                          foregroundColor: Colors.white,
                          onPressed: () => Navigator.of(context).pop(),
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
    );
  }
}

class _NavStat extends StatelessWidget {
  const _NavStat({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          value,
          style: const TextStyle(
            fontFamily: 'Tajawal',
            fontSize: 18,
            fontWeight: FontWeight.w800,
            color: RecoColors.white,
          ),
        ),
        Text(
          label,
          style: const TextStyle(
            fontFamily: 'Tajawal',
            fontSize: 12,
            color: RecoColors.textMutedLight,
          ),
        ),
      ],
    );
  }
}
