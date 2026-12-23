import 'package:material_ui/material_ui.dart';
import '../../models/reco_models.dart';
import '../../theme/reco_theme.dart';
import '../../widgets/shared_widgets.dart';
import 'add_car_screen.dart';

class SelectServiceScreen extends StatefulWidget {
  const SelectServiceScreen({super.key, required this.state});

  final AppState state;

  @override
  State<SelectServiceScreen> createState() => _SelectServiceScreenState();
}

class _SelectServiceScreenState extends State<SelectServiceScreen> {
  late ServiceType _selected = widget.state.selectedService;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: RecoColors.navyDark,
      body: SafeArea(
        child: Column(
          children: [
            const RecoBackHeader(title: 'اختر الخدمة'),
            Expanded(
              child: ListView.separated(
                padding: const EdgeInsets.fromLTRB(18, 12, 18, 20),
                itemCount: ServiceType.values.length,
                separatorBuilder: (_, _) => const SizedBox(height: 14),
                itemBuilder: (context, index) {
                  final service = ServiceType.values[index];
                  final selected = service == _selected;
                  return _ServiceImageCard(
                    service: service,
                    selected: selected,
                    onTap: () {
                      setState(() => _selected = service);
                      widget.state.selectService(service);
                    },
                  );
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(18, 8, 18, 18),
              child: GoldButton(
                label: 'التالي',
                onPressed: () {
                  widget.state.selectService(_selected);
                  Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) => AddCarScreen(state: widget.state),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ServiceImageCard extends StatelessWidget {
  const _ServiceImageCard({
    required this.service,
    required this.selected,
    required this.onTap,
  });

  final ServiceType service;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(18),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 220),
          height: 146,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(18),
            border: Border.all(
              color: selected ? RecoColors.gold : RecoColors.navyBorder,
              width: selected ? 2.5 : 1,
            ),
            boxShadow: selected
                ? [
                    BoxShadow(
                      color: RecoColors.gold.withValues(alpha: 0.25),
                      blurRadius: 16,
                      offset: const Offset(0, 4),
                    ),
                  ]
                : null,
          ),
          clipBehavior: Clip.antiAlias,
          child: Stack(
            fit: StackFit.expand,
            children: [
              Image.asset(service.imagePath, fit: BoxFit.cover),
              DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.centerRight,
                    end: Alignment.centerLeft,
                    colors: [
                      RecoColors.navyDark.withValues(alpha: 0.90),
                      RecoColors.navyDark.withValues(alpha: 0.45),
                      Colors.transparent,
                    ],
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Row(
                      children: [
                        Container(
                          width: 34,
                          height: 34,
                          decoration: BoxDecoration(
                            color: selected
                                ? RecoColors.gold
                                : RecoColors.navyDark.withValues(alpha: 0.72),
                            shape: BoxShape.circle,
                            border: Border.all(color: RecoColors.gold, width: 1.4),
                          ),
                          child: Icon(
                            service.icon,
                            size: 18,
                            color: selected ? RecoColors.navyDark : RecoColors.gold,
                          ),
                        ),
                        const SizedBox(width: 8),
                        if (selected)
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 3,
                            ),
                            decoration: BoxDecoration(
                              color: RecoColors.gold,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: const Text(
                              'محدد',
                              style: TextStyle(
                                fontFamily: 'Tajawal',
                                fontSize: 11,
                                fontWeight: FontWeight.w800,
                                color: RecoColors.navyDark,
                              ),
                            ),
                          ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Text(
                      service.title,
                      style: const TextStyle(
                        fontFamily: 'Tajawal',
                        fontSize: 20,
                        fontWeight: FontWeight.w800,
                        color: RecoColors.white,
                      ),
                    ),
                    const SizedBox(height: 3),
                    ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 230),
                      child: Text(
                        service.subtitle,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontFamily: 'Tajawal',
                          fontSize: 12,
                          color: RecoColors.textMutedLight,
                        ),
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'ابتداءً من ${service.basePrice} درهم',
                      style: const TextStyle(
                        fontFamily: 'Tajawal',
                        fontSize: 13,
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
    );
  }
}
