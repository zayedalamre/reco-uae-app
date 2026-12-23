import 'dart:async';
import 'package:material_ui/material_ui.dart';
import '../../models/reco_models.dart';
import '../../theme/reco_theme.dart';
import '../../widgets/shared_widgets.dart';
import '../../widgets/uae_map_widget.dart';

class TrackingScreen extends StatefulWidget {
  const TrackingScreen({super.key, required this.state, required this.order});

  final AppState state;
  final OrderRecord order;

  @override
  State<TrackingScreen> createState() => _TrackingScreenState();
}

class _TrackingScreenState extends State<TrackingScreen> {
  int _etaMinutes = 8;
  late int _step = widget.order.progressStep;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 6), (_) {
      if (!mounted) return;
      if (_etaMinutes > 1) {
        setState(() {
          _etaMinutes -= 1;
          if (_etaMinutes <= 5 && _step < 2) _step = 2;
        });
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
    final arrived = _step >= 3;
    return Scaffold(
      backgroundColor: RecoColors.navyDark,
      body: SafeArea(
        child: Column(
          children: [
            RecoBackHeader(
              title: 'متابعة الطلب',
              trailing: TextButton(
                onPressed: () {
                  setState(() {
                    if (_step < 3) {
                      _step += 1;
                      widget.order.progressStep = _step;
                      if (_step == 3) {
                        _etaMinutes = 0;
                        widget.order.statusLabel = 'وصل السائق';
                        widget.order.isActive = false;
                      }
                    }
                  });
                },
                child: const Icon(
                  Icons.fast_forward_rounded,
                  color: RecoColors.gold,
                  size: 20,
                ),
              ),
            ),
            // Green ETA banner matching both images
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 10),
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFF179B4C), Color(0xFF22BE60)],
                  ),
                  borderRadius: BorderRadius.circular(14),
                  boxShadow: [
                    BoxShadow(
                      color: RecoColors.green.withValues(alpha: 0.35),
                      blurRadius: 12,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    const CircleAvatar(
                      radius: 18,
                      backgroundColor: Colors.white24,
                      child: Icon(
                        Icons.check_circle_rounded,
                        color: Colors.white,
                        size: 22,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            arrived
                                ? 'وصل السائق إلى موقعك!'
                                : 'السائق في الطريق إليك',
                            style: const TextStyle(
                              fontFamily: 'Tajawal',
                              fontSize: 16,
                              fontWeight: FontWeight.w800,
                              color: Colors.white,
                            ),
                          ),
                          Text(
                            arrived
                                ? 'يمكنك الآن استكمال تحميل المركبة'
                                : 'الوصول خلال $_etaMinutes دقائق',
                            style: const TextStyle(
                              fontFamily: 'Tajawal',
                              fontSize: 13,
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Text(
                      widget.order.id,
                      style: const TextStyle(
                        fontFamily: 'Tajawal',
                        fontSize: 13,
                        fontWeight: FontWeight.w800,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            // Live animated route map
            const Expanded(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 16),
                child: ClipRRect(
                  borderRadius: BorderRadius.all(Radius.circular(18)),
                  child: UaeStylizedMap(
                    showRoute: true,
                    showTruckPins: false,
                    showUserPulse: false,
                    animateTruck: true,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 12),
            // Driver info card matching both images
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: RecoColors.surfaceLight,
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Row(
                  children: [
                    const DriverAvatar(radius: 30, showBorder: true),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            widget.order.driverName,
                            style: const TextStyle(
                              fontFamily: 'Tajawal',
                              fontSize: 17,
                              fontWeight: FontWeight.w800,
                              color: RecoColors.textDark,
                            ),
                          ),
                          const SizedBox(height: 2),
                          const Row(
                            children: [
                              Icon(Icons.star_rounded,
                                  color: RecoColors.gold, size: 19),
                              SizedBox(width: 4),
                              Text(
                                '4.9 (320)',
                                style: TextStyle(
                                  fontFamily: 'Tajawal',
                                  fontSize: 14,
                                  fontWeight: FontWeight.w700,
                                  color: RecoColors.textDark,
                                ),
                              ),
                            ],
                          ),
                          Text(
                            'سطحة ريكو • ${widget.order.truckType.title}',
                            style: const TextStyle(
                              fontFamily: 'Tajawal',
                              fontSize: 12,
                              color: RecoColors.textMutedDark,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 10),
            // Call / Chat pill buttons
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  Expanded(
                    child: SizedBox(
                      height: 44,
                      child: ElevatedButton.icon(
                        onPressed: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(
                                'جاري الاتصال بالسائق ${widget.order.driverName}...',
                              ),
                            ),
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: RecoColors.navyCard,
                          foregroundColor: RecoColors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                            side: const BorderSide(color: RecoColors.navyBorder),
                          ),
                        ),
                        icon: const Icon(Icons.phone_in_talk_rounded,
                            color: RecoColors.gold, size: 18),
                        label: const Text(
                          'اتصال',
                          style: TextStyle(
                            fontFamily: 'Tajawal',
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: SizedBox(
                      height: 44,
                      child: ElevatedButton.icon(
                        onPressed: () => _openChat(context),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: RecoColors.navyCard,
                          foregroundColor: RecoColors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                            side: const BorderSide(color: RecoColors.navyBorder),
                          ),
                        ),
                        icon: const Icon(Icons.chat_bubble_outline_rounded,
                            color: RecoColors.gold, size: 18),
                        label: const Text(
                          'مراسلة',
                          style: TextStyle(
                            fontFamily: 'Tajawal',
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),
            // 4-step order progress stepper
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
              child: OrderProgressStepper(currentStep: _step),
            ),
          ],
        ),
      ),
    );
  }

  void _openChat(BuildContext context) {
    final msgCtrl = TextEditingController();
    final messages = <({String text, bool fromUser})>[
      (text: 'مرحباً، أنا في طريقي إليك الآن على شارع الشيخ زايد.', fromUser: false),
      (text: 'ممتاز، بانتظارك عند المدخل الرئيسي.', fromUser: true),
    ];

    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: RecoColors.navyPrimary,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(22)),
      ),
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setModalState) => Padding(
          padding: EdgeInsets.fromLTRB(
            16,
            16,
            16,
            MediaQuery.of(ctx).viewInsets.bottom + 18,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'محادثة مع ${widget.order.driverName}',
                style: const TextStyle(
                  fontFamily: 'Tajawal',
                  fontSize: 16,
                  fontWeight: FontWeight.w800,
                  color: RecoColors.white,
                ),
              ),
              const SizedBox(height: 12),
              ConstrainedBox(
                constraints: const BoxConstraints(maxHeight: 200),
                child: ListView.builder(
                  shrinkWrap: true,
                  itemCount: messages.length,
                  itemBuilder: (_, i) {
                    final m = messages[i];
                    return Align(
                      alignment: m.fromUser
                          ? Alignment.centerRight
                          : Alignment.centerLeft,
                      child: Container(
                        margin: const EdgeInsets.symmetric(vertical: 4),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 8,
                        ),
                        decoration: BoxDecoration(
                          color: m.fromUser
                              ? RecoColors.gold
                              : RecoColors.navyElevated,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          m.text,
                          style: TextStyle(
                            fontFamily: 'Tajawal',
                            color: m.fromUser
                                ? RecoColors.navyDark
                                : RecoColors.white,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: msgCtrl,
                      style: const TextStyle(color: RecoColors.white),
                      decoration: InputDecoration(
                        hintText: 'اكتب رسالتك...',
                        hintStyle:
                            const TextStyle(color: RecoColors.textMutedLight),
                        filled: true,
                        fillColor: RecoColors.navyCard,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  IconButton.filled(
                    style: IconButton.styleFrom(
                      backgroundColor: RecoColors.gold,
                      foregroundColor: RecoColors.navyDark,
                    ),
                    onPressed: () {
                      final text = msgCtrl.text.trim();
                      if (text.isEmpty) return;
                      setModalState(() {
                        messages.add((text: text, fromUser: true));
                        msgCtrl.clear();
                      });
                    },
                    icon: const Icon(Icons.send_rounded),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
