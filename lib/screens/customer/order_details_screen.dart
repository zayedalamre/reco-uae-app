import 'package:material_ui/material_ui.dart';
import '../../models/reco_models.dart';
import '../../theme/reco_theme.dart';
import '../../widgets/shared_widgets.dart';
import 'add_car_screen.dart';
import 'tracking_screen.dart';

class OrderDetailsScreen extends StatelessWidget {
  const OrderDetailsScreen({super.key, required this.state});

  final AppState state;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: state,
      builder: (context, _) {
        return Scaffold(
          backgroundColor: RecoColors.navyDark,
          body: SafeArea(
            child: Column(
              children: [
                const RecoBackHeader(title: 'تفاصيل الطلب'),
                Expanded(
                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        // Car banner
                        SizedBox(
                          height: 138,
                          width: double.infinity,
                          child: Stack(
                            fit: StackFit.expand,
                            children: [
                              Image.asset(
                                'assets/images/car_white_sedan.jpg',
                                fit: BoxFit.cover,
                              ),
                              DecoratedBox(
                                decoration: BoxDecoration(
                                  gradient: LinearGradient(
                                    begin: Alignment.topCenter,
                                    end: Alignment.bottomCenter,
                                    colors: [
                                      Colors.transparent,
                                      RecoColors.navyDark.withValues(alpha: 0.45),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        // Light details sheet matching both mockups
                        Container(
                          width: double.infinity,
                          decoration: const BoxDecoration(
                            color: RecoColors.surfaceLight,
                            borderRadius: BorderRadius.vertical(
                              top: Radius.circular(26),
                            ),
                          ),
                          padding: const EdgeInsets.fromLTRB(18, 18, 18, 22),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              // Pickup & Dropoff box
                              Container(
                                padding: const EdgeInsets.all(14),
                                decoration: BoxDecoration(
                                  color: RecoColors.white,
                                  borderRadius: BorderRadius.circular(16),
                                  border: Border.all(
                                    color: const Color(0xFFE0E6F0),
                                  ),
                                ),
                                child: Column(
                                  children: [
                                    _LocationRow(
                                      title: 'من (موقع الاستلام)',
                                      address: state.pickupLocation,
                                      pinColor: RecoColors.red,
                                      onEdit: () => _editLocations(context),
                                    ),
                                    const Padding(
                                      padding: EdgeInsets.symmetric(vertical: 8),
                                      child: Divider(
                                        color: Color(0xFFE7EDF5),
                                        height: 1,
                                      ),
                                    ),
                                    _LocationRow(
                                      title: 'إلى (الوجهة)',
                                      address: state.dropoffLocation,
                                      pinColor: RecoColors.green,
                                      onEdit: () => _editLocations(context),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(height: 14),
                              // Service & Vehicle details
                              Container(
                                padding: const EdgeInsets.all(14),
                                decoration: BoxDecoration(
                                  color: RecoColors.white,
                                  borderRadius: BorderRadius.circular(16),
                                  border: Border.all(
                                    color: const Color(0xFFE0E6F0),
                                  ),
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      children: [
                                        Icon(
                                          state.selectedService.icon,
                                          color: RecoColors.navyPrimary,
                                          size: 20,
                                        ),
                                        const SizedBox(width: 8),
                                        Expanded(
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              const Text(
                                                'نوع الخدمة',
                                                style: TextStyle(
                                                  fontFamily: 'Tajawal',
                                                  fontSize: 12,
                                                  color: RecoColors.textMutedDark,
                                                ),
                                              ),
                                              Text(
                                                state.selectedService.title,
                                                style: const TextStyle(
                                                  fontFamily: 'Tajawal',
                                                  fontSize: 15,
                                                  fontWeight: FontWeight.w800,
                                                  color: RecoColors.textDark,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                    const Divider(
                                      color: Color(0xFFE7EDF5),
                                      height: 20,
                                    ),
                                    // Vehicle row with blue تعديل link
                                    Row(
                                      children: [
                                        const Icon(
                                          Icons.directions_car_filled_rounded,
                                          color: RecoColors.navyPrimary,
                                          size: 20,
                                        ),
                                        const SizedBox(width: 8),
                                        Expanded(
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                'سيارتك (${state.vehicle.emirateCode} ${state.vehicle.plateNumber})',
                                                style: const TextStyle(
                                                  fontFamily: 'Tajawal',
                                                  fontSize: 12,
                                                  color: RecoColors.textMutedDark,
                                                ),
                                              ),
                                              Text(
                                                '${state.vehicle.name} • ${state.vehicle.isWorking ? 'تعمل' : 'لا تعمل'}',
                                                style: const TextStyle(
                                                  fontFamily: 'Tajawal',
                                                  fontSize: 14,
                                                  fontWeight: FontWeight.w800,
                                                  color: RecoColors.textDark,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                        TextButton(
                                          onPressed: () {
                                            Navigator.of(context).push(
                                              MaterialPageRoute<void>(
                                                builder: (_) => AddCarScreen(
                                                  state: state,
                                                  returnOnly: true,
                                                ),
                                              ),
                                            );
                                          },
                                          child: const Text(
                                            'تعديل',
                                            style: TextStyle(
                                              fontFamily: 'Tajawal',
                                              fontWeight: FontWeight.w800,
                                              color: RecoColors.blue,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                    const Divider(
                                      color: Color(0xFFE7EDF5),
                                      height: 20,
                                    ),
                                    const Text(
                                      'نوع السطحة',
                                      style: TextStyle(
                                        fontFamily: 'Tajawal',
                                        fontSize: 13,
                                        fontWeight: FontWeight.w800,
                                        color: RecoColors.textDark,
                                      ),
                                    ),
                                    const SizedBox(height: 8),
                                    SingleChildScrollView(
                                      scrollDirection: Axis.horizontal,
                                      child: Row(
                                        children: TowTruckType.values.map((t) {
                                          final selected = state.selectedTruck == t;
                                          return Padding(
                                            padding: const EdgeInsets.only(left: 8),
                                            child: ChoiceChip(
                                              selected: selected,
                                              selectedColor: RecoColors.goldSoft,
                                              backgroundColor:
                                                  RecoColors.surfaceLight,
                                              side: BorderSide(
                                                color: selected
                                                    ? RecoColors.gold
                                                    : const Color(0xFFD0DAE7),
                                              ),
                                              label: Text(
                                                t.surcharge == 0
                                                    ? t.title
                                                    : '${t.title} (+${t.surcharge})',
                                                style: TextStyle(
                                                  fontFamily: 'Tajawal',
                                                  fontWeight: FontWeight.w700,
                                                  color: RecoColors.textDark,
                                                ),
                                              ),
                                              onSelected: (_) =>
                                                  state.selectTruck(t),
                                            ),
                                          );
                                        }).toList(),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(height: 14),
                              // Price breakdown card with gold total highlight
                              Container(
                                decoration: BoxDecoration(
                                  color: RecoColors.white,
                                  borderRadius: BorderRadius.circular(16),
                                  border: Border.all(
                                    color: const Color(0xFFE0E6F0),
                                  ),
                                ),
                                clipBehavior: Clip.antiAlias,
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.stretch,
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.fromLTRB(
                                        14,
                                        12,
                                        14,
                                        10,
                                      ),
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          const Text(
                                            'تفاصيل السعر',
                                            style: TextStyle(
                                              fontFamily: 'Tajawal',
                                              fontSize: 15,
                                              fontWeight: FontWeight.w800,
                                              color: RecoColors.textDark,
                                            ),
                                          ),
                                          const SizedBox(height: 8),
                                          _PriceRow(
                                            label: 'رسوم الخدمة والمسافة',
                                            value:
                                                '${state.draftServicePrice} درهم',
                                          ),
                                          const SizedBox(height: 4),
                                          _PriceRow(
                                            label: 'الرسوم الإضافية',
                                            value: '${state.draftExtraFee} درهم',
                                          ),
                                        ],
                                      ),
                                    ),
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 14,
                                        vertical: 12,
                                      ),
                                      color: RecoColors.goldSoft,
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          const Text(
                                            'الإجمالي',
                                            style: TextStyle(
                                              fontFamily: 'Tajawal',
                                              fontSize: 16,
                                              fontWeight: FontWeight.w800,
                                              color: RecoColors.textDark,
                                            ),
                                          ),
                                          Text(
                                            '${state.draftTotalPrice} درهم',
                                            style: const TextStyle(
                                              fontFamily: 'Tajawal',
                                              fontSize: 19,
                                              fontWeight: FontWeight.w800,
                                              color: RecoColors.textDark,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(height: 14),
                              // Payment Method
                              const Text(
                                'طريقة الدفع',
                                style: TextStyle(
                                  fontFamily: 'Tajawal',
                                  fontSize: 14,
                                  fontWeight: FontWeight.w800,
                                  color: RecoColors.textDark,
                                ),
                              ),
                              const SizedBox(height: 8),
                              Row(
                                children: PaymentMethod.values.map((m) {
                                  final selected = state.selectedPayment == m;
                                  return Expanded(
                                    child: Padding(
                                      padding: EdgeInsets.only(
                                        left: m == PaymentMethod.cash ? 10 : 0,
                                      ),
                                      child: Material(
                                        color: selected
                                            ? RecoColors.navyPrimary
                                            : RecoColors.white,
                                        borderRadius: BorderRadius.circular(12),
                                        child: InkWell(
                                          onTap: () => state.selectPayment(m),
                                          borderRadius:
                                              BorderRadius.circular(12),
                                          child: Container(
                                            height: 46,
                                            decoration: BoxDecoration(
                                              borderRadius:
                                                  BorderRadius.circular(12),
                                              border: Border.all(
                                                color: selected
                                                    ? RecoColors.gold
                                                    : const Color(0xFFD0DAE7),
                                                width: selected ? 1.8 : 1,
                                              ),
                                            ),
                                            child: Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.center,
                                              children: [
                                                Icon(
                                                  m.icon,
                                                  size: 20,
                                                  color: selected
                                                      ? RecoColors.gold
                                                      : RecoColors.textDark,
                                                ),
                                                const SizedBox(width: 8),
                                                Text(
                                                  m.label,
                                                  style: TextStyle(
                                                    fontFamily: 'Tajawal',
                                                    fontSize: 15,
                                                    fontWeight: FontWeight.w800,
                                                    color: selected
                                                        ? RecoColors.white
                                                        : RecoColors.textDark,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                  );
                                }).toList(),
                              ),
                              const SizedBox(height: 18),
                              GoldButton(
                                label: 'تأكيد الطلب',
                                onPressed: () {
                                  final order = state.confirmNewOrder();
                                  Navigator.of(context).push(
                                    MaterialPageRoute<void>(
                                      builder: (_) => TrackingScreen(
                                        state: state,
                                        order: order,
                                      ),
                                    ),
                                  );
                                },
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  void _editLocations(BuildContext context) {
    final pickupCtrl = TextEditingController(text: state.pickupLocation);
    final dropoffCtrl = TextEditingController(text: state.dropoffLocation);
    showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: RecoColors.navyPrimary,
        title: const Text(
          'تعديل المسار',
          style: TextStyle(
            fontFamily: 'Tajawal',
            fontWeight: FontWeight.w800,
            color: RecoColors.white,
          ),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: pickupCtrl,
              style: const TextStyle(color: RecoColors.white),
              decoration: const InputDecoration(
                labelText: 'موقع الاستلام',
                labelStyle: TextStyle(color: RecoColors.textMutedLight),
              ),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: dropoffCtrl,
              style: const TextStyle(color: RecoColors.white),
              decoration: const InputDecoration(
                labelText: 'الوجهة',
                labelStyle: TextStyle(color: RecoColors.textMutedLight),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text('إلغاء'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: RecoColors.gold,
              foregroundColor: RecoColors.navyDark,
            ),
            onPressed: () {
              state.updateLocations(
                pickupCtrl.text.trim(),
                dropoffCtrl.text.trim(),
              );
              Navigator.of(ctx).pop();
            },
            child: const Text('تحديث'),
          ),
        ],
      ),
    );
  }
}

class _LocationRow extends StatelessWidget {
  const _LocationRow({
    required this.title,
    required this.address,
    required this.pinColor,
    required this.onEdit,
  });

  final String title;
  final String address;
  final Color pinColor;
  final VoidCallback onEdit;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onEdit,
      child: Row(
        children: [
          Icon(Icons.location_on_rounded, color: pinColor, size: 24),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontFamily: 'Tajawal',
                    fontSize: 11,
                    color: RecoColors.textMutedDark,
                  ),
                ),
                Text(
                  address,
                  style: const TextStyle(
                    fontFamily: 'Tajawal',
                    fontSize: 14,
                    fontWeight: FontWeight.w800,
                    color: RecoColors.textDark,
                  ),
                ),
              ],
            ),
          ),
          const Icon(
            Icons.edit_location_alt_outlined,
            color: RecoColors.textMutedDark,
            size: 18,
          ),
        ],
      ),
    );
  }
}

class _PriceRow extends StatelessWidget {
  const _PriceRow({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontFamily: 'Tajawal',
            fontSize: 14,
            color: RecoColors.textMutedDark,
          ),
        ),
        Text(
          value,
          style: const TextStyle(
            fontFamily: 'Tajawal',
            fontSize: 14,
            fontWeight: FontWeight.w700,
            color: RecoColors.textDark,
          ),
        ),
      ],
    );
  }
}
