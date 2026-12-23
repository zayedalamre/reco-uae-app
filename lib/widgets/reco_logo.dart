import 'package:material_ui/material_ui.dart';
import '../theme/reco_theme.dart';

class RecoLogo extends StatelessWidget {
  const RecoLogo({
    super.key,
    this.scale = 1.0,
    this.showArabicSubtitle = true,
    this.showTagline = false,
    this.tagline = 'سطحتك .. في وقتك',
  });

  final double scale;
  final bool showArabicSubtitle;
  final bool showTagline;
  final String tagline;

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.ltr,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          CustomPaint(
            size: Size(108 * scale, 22 * scale),
            painter: _TowTruckMarkPainter(),
          ),
          Transform.translate(
            offset: Offset(0, -5 * scale),
            child: Text(
              'Reco',
              style: TextStyle(
                fontFamily: 'Tajawal',
                fontSize: 40 * scale,
                fontWeight: FontWeight.w800,
                fontStyle: FontStyle.italic,
                color: RecoColors.white,
                letterSpacing: 0.5,
                height: 0.95,
                shadows: [
                  Shadow(
                    color: Colors.black.withValues(alpha: 0.45),
                    blurRadius: 10 * scale,
                    offset: Offset(0, 3 * scale),
                  ),
                ],
              ),
            ),
          ),
          if (showArabicSubtitle)
            Transform.translate(
              offset: Offset(0, -4 * scale),
              child: Text(
                'ريكو',
                style: TextStyle(
                  fontFamily: 'Tajawal',
                  fontSize: 16 * scale,
                  fontWeight: FontWeight.w800,
                  color: RecoColors.gold,
                  height: 1.0,
                ),
              ),
            ),
          if (showTagline) ...[
            SizedBox(height: 6 * scale),
            Text(
              tagline,
              style: TextStyle(
                fontFamily: 'Tajawal',
                fontSize: 15 * scale,
                fontWeight: FontWeight.w700,
                color: RecoColors.white.withValues(alpha: 0.94),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _TowTruckMarkPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    final paint = Paint()
      ..color = RecoColors.gold
      ..style = PaintingStyle.stroke
      ..strokeWidth = (h * 0.17).clamp(2.0, 5.5)
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final path = Path()
      ..moveTo(w * 0.08, h * 0.92)
      ..lineTo(w * 0.24, h * 0.22)
      ..lineTo(w * 0.56, h * 0.22)
      ..lineTo(w * 0.62, h * 0.62)
      ..lineTo(w * 0.92, h * 0.62)
      ..lineTo(w * 0.95, h * 0.92);

    canvas.drawPath(path, paint);

    // Subtle cab window stroke
    final cabPath = Path()
      ..moveTo(w * 0.29, h * 0.36)
      ..lineTo(w * 0.49, h * 0.36)
      ..lineTo(w * 0.52, h * 0.62)
      ..lineTo(w * 0.22, h * 0.62);
    canvas.drawPath(cabPath, paint..strokeWidth = (h * 0.12).clamp(1.6, 4.0));

    // Wheel notch accent
    canvas.drawCircle(
      Offset(w * 0.78, h * 0.88),
      h * 0.14,
      Paint()
        ..color = RecoColors.gold
        ..style = PaintingStyle.fill,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
