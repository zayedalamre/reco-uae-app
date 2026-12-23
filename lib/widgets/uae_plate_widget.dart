import 'package:material_ui/material_ui.dart';
import '../theme/reco_theme.dart';

class UaeLicensePlateWidget extends StatelessWidget {
  const UaeLicensePlateWidget({
    super.key,
    required this.codeLetter,
    required this.plateNumber,
    this.onTap,
  });

  final String codeLetter;
  final String plateNumber;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.ltr,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(12),
          child: Container(
            height: 54,
            decoration: BoxDecoration(
              color: RecoColors.white,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: const Color(0xFFB8C4D4), width: 1.5),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.06),
                  blurRadius: 8,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Row(
              children: [
                const SizedBox(width: 14),
                Text(
                  codeLetter.toUpperCase(),
                  style: const TextStyle(
                    fontFamily: 'Tajawal',
                    fontSize: 22,
                    fontWeight: FontWeight.w800,
                    color: RecoColors.textDark,
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Text(
                    plateNumber,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontFamily: 'Tajawal',
                      fontSize: 24,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 3,
                      color: RecoColors.textDark,
                    ),
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  decoration: const BoxDecoration(
                    border: Border(
                      left: BorderSide(color: Color(0xFFDCE3EC), width: 1),
                    ),
                  ),
                  child: const Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'U.A.E',
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.w800,
                          color: RecoColors.textDark,
                          height: 1.1,
                        ),
                      ),
                      Text(
                        'الإمارات',
                        style: TextStyle(
                          fontFamily: 'Tajawal',
                          fontSize: 9,
                          fontWeight: FontWeight.w700,
                          color: RecoColors.textMutedDark,
                          height: 1.1,
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  width: 34,
                  decoration: const BoxDecoration(
                    borderRadius: BorderRadius.horizontal(
                      right: Radius.circular(10),
                    ),
                  ),
                  clipBehavior: Clip.antiAlias,
                  child: Row(
                    children: [
                      Container(width: 9, color: const Color(0xFFEF3340)),
                      Expanded(
                        child: Column(
                          children: [
                            Expanded(child: Container(color: const Color(0xFF00732F))),
                            Expanded(child: Container(color: Colors.white)),
                            Expanded(child: Container(color: Colors.black)),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
