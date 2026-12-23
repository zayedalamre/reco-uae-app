import 'dart:math' as math;
import 'package:material_ui/material_ui.dart';
import '../theme/reco_theme.dart';

class UaeStylizedMap extends StatefulWidget {
  const UaeStylizedMap({
    super.key,
    this.showTruckPins = true,
    this.showRoute = false,
    this.showHeatmap = false,
    this.showUserPulse = true,
    this.darkOverlay = false,
    this.isNavigationMode = false,
    this.routeProgress = 0.35,
    this.animateTruck = false,
    this.compactPins = false,
  });

  final bool showTruckPins;
  final bool showRoute;
  final bool showHeatmap;
  final bool showUserPulse;
  final bool darkOverlay;
  final bool isNavigationMode;
  final double routeProgress;
  final bool animateTruck;
  final bool compactPins;

  @override
  State<UaeStylizedMap> createState() => _UaeStylizedMapState();
}

class _UaeStylizedMapState extends State<UaeStylizedMap>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 7),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, _) {
        final t = widget.animateTruck ? _controller.value : widget.routeProgress;
        return ClipRect(
          child: CustomPaint(
            painter: _UaeMapPainter(
              pulseValue: _controller.value,
              routeT: t,
              showTruckPins: widget.showTruckPins,
              showRoute: widget.showRoute,
              showHeatmap: widget.showHeatmap,
              showUserPulse: widget.showUserPulse,
              darkOverlay: widget.darkOverlay,
              isNavigationMode: widget.isNavigationMode,
              compactPins: widget.compactPins,
            ),
            child: const SizedBox.expand(),
          ),
        );
      },
    );
  }
}

class _UaeMapPainter extends CustomPainter {
  _UaeMapPainter({
    required this.pulseValue,
    required this.routeT,
    required this.showTruckPins,
    required this.showRoute,
    required this.showHeatmap,
    required this.showUserPulse,
    required this.darkOverlay,
    required this.isNavigationMode,
    required this.compactPins,
  });

  final double pulseValue;
  final double routeT;
  final bool showTruckPins;
  final bool showRoute;
  final bool showHeatmap;
  final bool showUserPulse;
  final bool darkOverlay;
  final bool isNavigationMode;
  final bool compactPins;

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    // 1. Light cartographic base
    final bgColor = darkOverlay
        ? const Color(0xFF1A2842)
        : const Color(0xFFE7EEF0);
    canvas.drawRect(Offset.zero & size, Paint()..color = bgColor);

    // 2. Gulf coastline / canal water shapes
    final waterPaint = Paint()
      ..color = darkOverlay
          ? const Color(0xFF11203A)
          : const Color(0xFFC4E1EE);
    final coast = Path()
      ..moveTo(0, 0)
      ..lineTo(w * 0.34, 0)
      ..quadraticBezierTo(w * 0.24, h * 0.22, w * 0.14, h * 0.38)
      ..quadraticBezierTo(w * 0.08, h * 0.56, 0, h * 0.62)
      ..close();
    canvas.drawPath(coast, waterPaint);

    // Canal winding through Dubai
    final canalPaint = Paint()
      ..color = waterPaint.color
      ..style = PaintingStyle.stroke
      ..strokeWidth = w * 0.032
      ..strokeCap = StrokeCap.round;
    final canal = Path()
      ..moveTo(w * 0.52, -10)
      ..quadraticBezierTo(w * 0.62, h * 0.25, w * 0.85, h * 0.36)
      ..quadraticBezierTo(w * 0.96, h * 0.42, w + 10, h * 0.56);
    canvas.drawPath(canal, canalPaint);

    // 3. Parks / urban blocks
    final parkPaint = Paint()
      ..color = darkOverlay
          ? const Color(0xFF1A333E)
          : const Color(0xFFD5E9D3);
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(w * 0.56, h * 0.14, w * 0.18, h * 0.13),
        const Radius.circular(14),
      ),
      parkPaint,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(w * 0.18, h * 0.56, w * 0.20, h * 0.14),
        const Radius.circular(12),
      ),
      parkPaint,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(w * 0.72, h * 0.62, w * 0.22, h * 0.16),
        const Radius.circular(16),
      ),
      parkPaint,
    );

    // Secondary street grid
    final gridPaint = Paint()
      ..color = darkOverlay
          ? Colors.white.withValues(alpha: 0.07)
          : Colors.white.withValues(alpha: 0.85)
      ..strokeWidth = 2.0
      ..style = PaintingStyle.stroke;

    for (var i = 1; i <= 6; i++) {
      final y = h * (i / 7.0);
      canvas.drawLine(Offset(0, y), Offset(w, y + (i.isEven ? 14 : -12)), gridPaint);
    }
    for (var i = 1; i <= 5; i++) {
      final x = w * (i / 6.0);
      canvas.drawLine(Offset(x, 0), Offset(x + (i.isEven ? -18 : 16), h), gridPaint);
    }

    // Major arterial highway (Sheikh Zayed Rd style)
    final highwayOutline = Paint()
      ..color = darkOverlay
          ? const Color(0xFF3E4E6E)
          : const Color(0xFFD6BE84)
      ..strokeWidth = 9.0
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke;
    final highwayFill = Paint()
      ..color = darkOverlay
          ? const Color(0xFF283754)
          : const Color(0xFFFFE599)
      ..strokeWidth = 5.5
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke;

    final mainRoad = Path()
      ..moveTo(w * 0.04, h * 0.88)
      ..quadraticBezierTo(w * 0.36, h * 0.56, w * 0.54, h * 0.42)
      ..quadraticBezierTo(w * 0.76, h * 0.26, w * 0.96, h * 0.08);
    canvas.drawPath(mainRoad, highwayOutline);
    canvas.drawPath(mainRoad, highwayFill);

    final crossRoad = Path()
      ..moveTo(w * 0.10, h * 0.22)
      ..quadraticBezierTo(w * 0.48, h * 0.40, w * 0.92, h * 0.72);
    canvas.drawPath(crossRoad, highwayOutline..strokeWidth = 6.5);
    canvas.drawPath(
      crossRoad,
      Paint()
        ..color = darkOverlay
            ? const Color(0xFF24334F)
            : Colors.white
        ..strokeWidth = 4.0
        ..style = PaintingStyle.stroke,
    );

    // 4. Heatmap overlay for driver demand zones
    if (showHeatmap) {
      final zones = [
        (Offset(w * 0.32, h * 0.38), w * 0.24, const Color(0xFFE53935)),
        (Offset(w * 0.62, h * 0.54), w * 0.28, const Color(0xFFF5B81D)),
        (Offset(w * 0.76, h * 0.28), w * 0.20, const Color(0xFFFF7043)),
        (Offset(w * 0.24, h * 0.68), w * 0.18, const Color(0xFFF5B81D)),
      ];
      for (final z in zones) {
        final gradient = RadialGradient(
          colors: [
            z.$3.withValues(alpha: 0.65),
            z.$3.withValues(alpha: 0.22),
            z.$3.withValues(alpha: 0.0),
          ],
        );
        canvas.drawCircle(
          z.$1,
          z.$2,
          Paint()
            ..shader = gradient.createShader(
              Rect.fromCircle(center: z.$1, radius: z.$2),
            ),
        );
      }
    }

    // 5. Blue route polyline & pins
    if (showRoute) {
      final p0 = Offset(w * 0.24, h * 0.76);
      final p1 = Offset(w * 0.38, h * 0.52);
      final p2 = Offset(w * 0.62, h * 0.50);
      final p3 = isNavigationMode
          ? Offset(w * 0.52, h * 0.18)
          : Offset(w * 0.76, h * 0.26);

      final routePath = isNavigationMode
          ? (Path()
            ..moveTo(w * 0.50, h * 0.80)
            ..lineTo(w * 0.50, h * 0.36)
            ..lineTo(w * 0.72, h * 0.22))
          : (Path()
            ..moveTo(p0.dx, p0.dy)
            ..lineTo(p1.dx, p1.dy)
            ..lineTo(p2.dx, p2.dy)
            ..lineTo(p3.dx, p3.dy));

      // Route border
      canvas.drawPath(
        routePath,
        Paint()
          ..color = const Color(0xFF1D4ED8)
          ..strokeWidth = 9
          ..strokeCap = StrokeCap.round
          ..strokeJoin = StrokeJoin.round
          ..style = PaintingStyle.stroke,
      );
      canvas.drawPath(
        routePath,
        Paint()
          ..color = RecoColors.blueLight
          ..strokeWidth = 5.5
          ..strokeCap = StrokeCap.round
          ..strokeJoin = StrokeJoin.round
          ..style = PaintingStyle.stroke,
      );

      // Compute position along route
      final metrics = routePath.computeMetrics().toList();
      if (metrics.isNotEmpty) {
        final metric = metrics.first;
        final pos = metric.getTangentForOffset(metric.length * routeT);
        final dest = metric.getTangentForOffset(metric.length);
        final start = metric.getTangentForOffset(0);

        if (start != null && !isNavigationMode) {
          _drawMarkerPin(canvas, start.position, RecoColors.gold, Icons.local_shipping);
        }
        if (dest != null) {
          _drawMarkerPin(canvas, dest.position, RecoColors.green, Icons.location_on);
        }
        if (pos != null) {
          // Animated truck/car badge
          final badgeCenter = pos.position;
          canvas.drawCircle(
            badgeCenter,
            19,
            Paint()..color = RecoColors.navyDark.withValues(alpha: 0.22),
          );
          canvas.drawCircle(
            badgeCenter,
            15,
            Paint()..color = RecoColors.navyDark,
          );
          canvas.drawCircle(
            badgeCenter,
            13,
            Paint()..color = RecoColors.gold,
          );
          _drawIcon(
            canvas,
            isNavigationMode ? Icons.navigation_rounded : Icons.local_shipping_rounded,
            badgeCenter,
            16,
            RecoColors.navyDark,
          );
        }
      }
    }

    // 6. Nearby tow truck pins on home / admin maps
    if (showTruckPins && !showRoute) {
      final pinOffsets = compactPins
          ? [
              Offset(w * 0.22, h * 0.34),
              Offset(w * 0.48, h * 0.28),
              Offset(w * 0.72, h * 0.44),
              Offset(w * 0.34, h * 0.64),
              Offset(w * 0.62, h * 0.66),
              Offset(w * 0.80, h * 0.24),
              Offset(w * 0.16, h * 0.54),
            ]
          : [
              Offset(w * 0.22, h * 0.28),
              Offset(w * 0.76, h * 0.24),
              Offset(w * 0.30, h * 0.62),
              Offset(w * 0.74, h * 0.58),
            ];
      for (final offset in pinOffsets) {
        _drawTruckPin(canvas, offset, compact: compactPins);
      }
    }

    // 7. Pulsing user blue dot
    if (showUserPulse && !showRoute) {
      final center = Offset(w * 0.50, h * 0.44);
      final pulseRadius = 18 + 26 * pulseValue;
      final pulseAlpha = (1.0 - pulseValue) * 0.38;
      canvas.drawCircle(
        center,
        pulseRadius,
        Paint()..color = RecoColors.blueLight.withValues(alpha: pulseAlpha),
      );
      canvas.drawCircle(
        center,
        13,
        Paint()..color = Colors.white,
      );
      canvas.drawCircle(
        center,
        9.5,
        Paint()..color = RecoColors.blue,
      );
    }

    // Subtle Arabic label chips on light map
    if (!darkOverlay && !showHeatmap) {
      _drawMapLabel(canvas, Offset(w * 0.56, h * 0.22), 'شارع الشيخ زايد');
      _drawMapLabel(canvas, Offset(w * 0.16, h * 0.42), 'وسط المدينة');
      _drawMapLabel(canvas, Offset(w * 0.66, h * 0.74), 'الخليج التجاري');
    }
  }

  void _drawTruckPin(Canvas canvas, Offset center, {bool compact = false}) {
    final r = compact ? 9.0 : 16.0;
    // Drop shadow
    canvas.drawCircle(
      center.translate(0, 3),
      r + 1,
      Paint()..color = Colors.black.withValues(alpha: 0.24),
    );
    // Pin tip triangle
    final tip = Path()
      ..moveTo(center.dx - r * 0.55, center.dy + r * 0.5)
      ..lineTo(center.dx + r * 0.55, center.dy + r * 0.5)
      ..lineTo(center.dx, center.dy + r * 1.45)
      ..close();
    canvas.drawPath(tip, Paint()..color = compact ? RecoColors.gold : RecoColors.navyDark);

    // Outer circle
    canvas.drawCircle(
      center,
      r,
      Paint()..color = compact ? RecoColors.gold : RecoColors.navyDark,
    );
    // Ring
    canvas.drawCircle(
      center,
      r - (compact ? 2.0 : 2.5),
      Paint()
        ..color = compact ? RecoColors.navyDark : RecoColors.gold
        ..style = PaintingStyle.stroke
        ..strokeWidth = compact ? 1.5 : 2.2,
    );
    _drawIcon(
      canvas,
      Icons.local_shipping_rounded,
      center,
      compact ? 10 : 16,
      compact ? RecoColors.navyDark : RecoColors.gold,
    );
  }

  void _drawMarkerPin(Canvas canvas, Offset center, Color color, IconData icon) {
    canvas.drawCircle(
      center.translate(0, 3),
      15,
      Paint()..color = Colors.black.withValues(alpha: 0.22),
    );
    final tip = Path()
      ..moveTo(center.dx - 8, center.dy + 6)
      ..lineTo(center.dx + 8, center.dy + 6)
      ..lineTo(center.dx, center.dy + 20)
      ..close();
    canvas.drawPath(tip, Paint()..color = color);
    canvas.drawCircle(center, 14, Paint()..color = color);
    canvas.drawCircle(center, 11, Paint()..color = Colors.white);
    _drawIcon(canvas, icon, center, 13, color);
  }

  void _drawIcon(
    Canvas canvas,
    IconData icon,
    Offset center,
    double size,
    Color color,
  ) {
    final tp = TextPainter(
      text: TextSpan(
        text: String.fromCharCode(icon.codePoint),
        style: TextStyle(
          fontSize: size,
          fontFamily: icon.fontFamily,
          package: icon.fontPackage,
          color: color,
        ),
      ),
      textDirection: TextDirection.ltr,
    )..layout();
    tp.paint(canvas, Offset(center.dx - tp.width / 2, center.dy - tp.height / 2));
  }

  void _drawMapLabel(Canvas canvas, Offset pos, String label) {
    final tp = TextPainter(
      text: TextSpan(
        text: label,
        style: TextStyle(
          fontFamily: 'Tajawal',
          fontSize: 10,
          fontWeight: FontWeight.w700,
          color: const Color(0xFF3E5168).withValues(alpha: 0.72),
        ),
      ),
      textDirection: TextDirection.rtl,
    )..layout();
    final rect = RRect.fromRectAndRadius(
      Rect.fromLTWH(pos.dx - 4, pos.dy - 1, tp.width + 8, tp.height + 2),
      const Radius.circular(6),
    );
    canvas.drawRRect(
      rect,
      Paint()..color = Colors.white.withValues(alpha: 0.65),
    );
    tp.paint(canvas, pos);
  }

  @override
  bool shouldRepaint(covariant _UaeMapPainter oldDelegate) {
    return oldDelegate.pulseValue != pulseValue ||
        oldDelegate.routeT != routeT ||
        oldDelegate.showRoute != showRoute ||
        oldDelegate.showHeatmap != showHeatmap;
  }
}

/// Decorative glowing ring widget used on driver incoming request timer.
class CountdownRing extends StatelessWidget {
  const CountdownRing({
    super.key,
    required this.secondsLeft,
    required this.totalSeconds,
  });

  final int secondsLeft;
  final int totalSeconds;

  @override
  Widget build(BuildContext context) {
    final progress = totalSeconds == 0 ? 0.0 : secondsLeft / totalSeconds;
    final formatted = '00:${secondsLeft.toString().padLeft(2, '0')}';

    return SizedBox(
      width: 118,
      height: 118,
      child: CustomPaint(
        painter: _RingPainter(progress: progress),
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                formatted,
                style: const TextStyle(
                  fontFamily: 'Tajawal',
                  fontSize: 28,
                  fontWeight: FontWeight.w800,
                  color: RecoColors.white,
                  height: 1.0,
                ),
              ),
              const SizedBox(height: 2),
              const Text(
                'للاتخاذ القرار',
                style: TextStyle(
                  fontFamily: 'Tajawal',
                  fontSize: 11,
                  fontWeight: FontWeight.w500,
                  color: RecoColors.textMutedLight,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _RingPainter extends CustomPainter {
  _RingPainter({required this.progress});
  final double progress;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2 - 6;

    canvas.drawCircle(
      center,
      radius,
      Paint()
        ..color = RecoColors.navyElevated
        ..style = PaintingStyle.stroke
        ..strokeWidth = 7,
    );

    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      -math.pi / 2,
      2 * math.pi * progress,
      false,
      Paint()
        ..color = progress < 0.25 ? RecoColors.red : RecoColors.gold
        ..style = PaintingStyle.stroke
        ..strokeWidth = 7
        ..strokeCap = StrokeCap.round,
    );
  }

  @override
  bool shouldRepaint(covariant _RingPainter oldDelegate) =>
      oldDelegate.progress != progress;
}
