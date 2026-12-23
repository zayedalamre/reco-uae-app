import 'package:material_ui/material_ui.dart';
import '../../models/reco_models.dart';
import '../../theme/reco_theme.dart';
import '../../widgets/shared_widgets.dart';

class DriverDocsScreen extends StatefulWidget {
  const DriverDocsScreen({super.key, required this.state});

  final AppState state;

  @override
  State<DriverDocsScreen> createState() => _DriverDocsScreenState();
}

class _DriverDocsScreenState extends State<DriverDocsScreen> {
  bool _frontCaptured = true;
  bool _rearCaptured = true;

  @override
  Widget build(BuildContext context) {
    final allDone = _frontCaptured && _rearCaptured;
    return Scaffold(
      backgroundColor: RecoColors.navyDark,
      body: SafeArea(
        child: Column(
          children: [
            const RecoBackHeader(title: 'توثيق الرحلة'),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(18),
                child: Column(
                  children: [
                    const Text(
                      'تأكد من تصوير السيارة قبل وبعد التحميل على السطحة لحفظ حقوق العميل والسائق',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontFamily: 'Tajawal',
                        fontSize: 14,
                        color: RecoColors.textMutedLight,
                      ),
                    ),
                    const SizedBox(height: 18),
                    // Side-by-side car photos matching image 1
                    Row(
                      children: [
                        Expanded(
                          child: _DocPhotoCard(
                            label: 'صورة التحميل',
                            imagePath: 'assets/images/service_towing.jpg',
                            captured: _frontCaptured,
                            onTap: () =>
                                setState(() => _frontCaptured = !_frontCaptured),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: _DocPhotoCard(
                            label: 'صورة المركبة',
                            imagePath: 'assets/images/service_transport.jpg',
                            captured: _rearCaptured,
                            onTap: () =>
                                setState(() => _rearCaptured = !_rearCaptured),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                    // Green status badge matching image 1
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(
                        vertical: 12,
                        horizontal: 14,
                      ),
                      decoration: BoxDecoration(
                        color: allDone
                            ? RecoColors.green.withValues(alpha: 0.2)
                            : RecoColors.navyCard,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(
                          color: allDone
                              ? RecoColors.greenBright
                              : RecoColors.navyBorder,
                        ),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            allDone
                                ? Icons.check_circle_rounded
                                : Icons.camera_alt_outlined,
                            color: allDone
                                ? RecoColors.greenBright
                                : RecoColors.gold,
                          ),
                          const SizedBox(width: 8),
                          Text(
                            allDone
                                ? 'تم التقاط الصور بنجاح'
                                : 'يرجى استكمال التقاط الصور',
                            style: TextStyle(
                              fontFamily: 'Tajawal',
                              fontSize: 15,
                              fontWeight: FontWeight.w800,
                              color: allDone
                                  ? RecoColors.greenBright
                                  : RecoColors.white,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const Spacer(),
                    GoldButton(
                      label: 'متابعة التسليم وإتمام الرحلة',
                      onPressed: allDone
                          ? () {
                              widget.state.completeDriverTrip(220);
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text(
                                    'تم توثيق وإتمام الرحلة! تمت إضافة 220 د.إ إلى أرباحك',
                                  ),
                                ),
                              );
                              Navigator.of(context).pop();
                            }
                          : null,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _DocPhotoCard extends StatelessWidget {
  const _DocPhotoCard({
    required this.label,
    required this.imagePath,
    required this.captured,
    required this.onTap,
  });

  final String label;
  final String imagePath;
  final bool captured;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: RecoColors.navyCard,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: captured ? RecoColors.greenBright : RecoColors.navyBorder,
            width: captured ? 2 : 1,
          ),
        ),
        clipBehavior: Clip.antiAlias,
        child: Column(
          children: [
            SizedBox(
              height: 150,
              width: double.infinity,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  Image.asset(imagePath, fit: BoxFit.cover),
                  if (captured)
                    Positioned(
                      top: 8,
                      left: 8,
                      child: Container(
                        padding: const EdgeInsets.all(4),
                        decoration: const BoxDecoration(
                          color: RecoColors.greenBright,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.check_rounded,
                          color: Colors.white,
                          size: 16,
                        ),
                      ),
                    ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 10),
              child: Text(
                label,
                style: const TextStyle(
                  fontFamily: 'Tajawal',
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  color: RecoColors.white,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
