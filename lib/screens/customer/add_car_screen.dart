import 'package:material_ui/material_ui.dart';
import '../../models/reco_models.dart';
import '../../theme/reco_theme.dart';
import '../../widgets/shared_widgets.dart';
import '../../widgets/uae_plate_widget.dart';
import 'order_details_screen.dart';

class AddCarScreen extends StatefulWidget {
  const AddCarScreen({super.key, required this.state, this.returnOnly = false});

  final AppState state;
  final bool returnOnly;

  @override
  State<AddCarScreen> createState() => _AddCarScreenState();
}

class _AddCarScreenState extends State<AddCarScreen> {
  late final TextEditingController _nameController = TextEditingController(
    text: widget.state.vehicle.name,
  );
  late final TextEditingController _plateController = TextEditingController(
    text: widget.state.vehicle.plateNumber,
  );
  late String _emirateCode = widget.state.vehicle.emirateCode;
  late bool _isWorking = widget.state.vehicle.isWorking;
  late bool _tiresGood = widget.state.vehicle.tiresGood;
  late bool _hasPhoto = widget.state.vehicle.hasPhoto;

  @override
  void dispose() {
    _nameController.dispose();
    _plateController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: RecoColors.navyDark,
      body: SafeArea(
        child: Column(
          children: [
            const RecoBackHeader(title: 'إضافة سيارتك'),
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    // Studio white sedan hero matching image 2
                    Container(
                      height: 185,
                      width: double.infinity,
                      color: RecoColors.navyPrimary,
                      child: Image.asset(
                        'assets/images/car_white_sedan.jpg',
                        fit: BoxFit.cover,
                      ),
                    ),
                    // White form card matching image 2
                    Container(
                      width: double.infinity,
                      decoration: const BoxDecoration(
                        color: RecoColors.surfaceLight,
                        borderRadius: BorderRadius.vertical(
                          top: Radius.circular(26),
                        ),
                      ),
                      padding: const EdgeInsets.fromLTRB(20, 22, 20, 24),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          const Text(
                            'بيانات السيارة',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontFamily: 'Tajawal',
                              fontSize: 18,
                              fontWeight: FontWeight.w800,
                              color: RecoColors.textDark,
                            ),
                          ),
                          const SizedBox(height: 16),
                          // Vehicle Name
                          const Text(
                            'نوع وموديل السيارة',
                            style: TextStyle(
                              fontFamily: 'Tajawal',
                              fontSize: 14,
                              fontWeight: FontWeight.w700,
                              color: RecoColors.textDark,
                            ),
                          ),
                          const SizedBox(height: 8),
                          TextField(
                            controller: _nameController,
                            style: const TextStyle(
                              fontFamily: 'Tajawal',
                              color: RecoColors.textDark,
                              fontWeight: FontWeight.w700,
                            ),
                            decoration: InputDecoration(
                              hintText: 'مثال: تويوتا كامري 2024',
                              filled: true,
                              fillColor: RecoColors.white,
                              prefixIcon: const Icon(
                                Icons.directions_car_rounded,
                                color: RecoColors.navyPrimary,
                              ),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: const BorderSide(
                                  color: Color(0xFFD6DFEB),
                                ),
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: const BorderSide(
                                  color: Color(0xFFD6DFEB),
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(height: 18),
                          // UAE Plate preview (editable)
                          const Text(
                            'لوحة المركبة',
                            style: TextStyle(
                              fontFamily: 'Tajawal',
                              fontSize: 14,
                              fontWeight: FontWeight.w700,
                              color: RecoColors.textDark,
                            ),
                          ),
                          const SizedBox(height: 8),
                          UaeLicensePlateWidget(
                            codeLetter: _emirateCode,
                            plateNumber: _plateController.text.isEmpty
                                ? '12345'
                                : _plateController.text,
                            onTap: _editPlateDialog,
                          ),
                          const SizedBox(height: 6),
                          Align(
                            alignment: Alignment.centerLeft,
                            child: TextButton.icon(
                              onPressed: _editPlateDialog,
                              icon: const Icon(Icons.edit_rounded, size: 16),
                              label: const Text(
                                'تعديل رقم اللوحة',
                                style: TextStyle(
                                  fontFamily: 'Tajawal',
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(height: 6),
                          // Car status toggle
                          const Text(
                            'حالة السيارة',
                            style: TextStyle(
                              fontFamily: 'Tajawal',
                              fontSize: 14,
                              fontWeight: FontWeight.w700,
                              color: RecoColors.textDark,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Row(
                            children: [
                              Expanded(
                                child: _ToggleOptionPill(
                                  label: 'تعمل',
                                  selected: _isWorking,
                                  positive: true,
                                  onTap: () => setState(() => _isWorking = true),
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: _ToggleOptionPill(
                                  label: 'لا تعمل',
                                  selected: !_isWorking,
                                  positive: false,
                                  onTap: () => setState(() => _isWorking = false),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 16),
                          // Tires status toggle
                          const Text(
                            'الإطارات',
                            style: TextStyle(
                              fontFamily: 'Tajawal',
                              fontSize: 14,
                              fontWeight: FontWeight.w700,
                              color: RecoColors.textDark,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Row(
                            children: [
                              Expanded(
                                child: _ToggleOptionPill(
                                  label: 'سليمة',
                                  selected: _tiresGood,
                                  positive: true,
                                  onTap: () => setState(() => _tiresGood = true),
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: _ToggleOptionPill(
                                  label: 'متضررة',
                                  selected: !_tiresGood,
                                  positive: false,
                                  onTap: () => setState(() => _tiresGood = false),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 18),
                          // Optional Photo Button
                          InkWell(
                            onTap: () {
                              setState(() => _hasPhoto = !_hasPhoto);
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(
                                    _hasPhoto
                                        ? 'تم إرفاق صورة السيارة بنجاح'
                                        : 'تمت إزالة الصورة',
                                  ),
                                  duration: const Duration(seconds: 1),
                                ),
                              );
                            },
                            borderRadius: BorderRadius.circular(12),
                            child: Container(
                              height: 48,
                              decoration: BoxDecoration(
                                color: _hasPhoto
                                    ? RecoColors.greenSoft
                                    : const Color(0xFFE4E9F1),
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(
                                  color: _hasPhoto
                                      ? RecoColors.green
                                      : const Color(0xFFC9D4E3),
                                ),
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(
                                    _hasPhoto
                                        ? Icons.check_circle_rounded
                                        : Icons.camera_alt_outlined,
                                    color: _hasPhoto
                                        ? RecoColors.green
                                        : RecoColors.textDark,
                                    size: 20,
                                  ),
                                  const SizedBox(width: 8),
                                  Text(
                                    _hasPhoto
                                        ? 'تم إضافة صورة السيارة'
                                        : 'إضافة صورة (اختياري)',
                                    style: TextStyle(
                                      fontFamily: 'Tajawal',
                                      fontSize: 14,
                                      fontWeight: FontWeight.w700,
                                      color: _hasPhoto
                                          ? RecoColors.green
                                          : RecoColors.textDark,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          const SizedBox(height: 20),
                          GoldButton(
                            label: 'حفظ السيارة',
                            onPressed: () {
                              widget.state.saveVehicle(
                                VehicleInfo(
                                  name: _nameController.text.trim().isEmpty
                                      ? 'تويوتا كامري 2024'
                                      : _nameController.text.trim(),
                                  emirateCode: _emirateCode,
                                  plateNumber: _plateController.text.trim().isEmpty
                                      ? '12345'
                                      : _plateController.text.trim(),
                                  isWorking: _isWorking,
                                  tiresGood: _tiresGood,
                                  hasPhoto: _hasPhoto,
                                ),
                              );
                              if (widget.returnOnly) {
                                Navigator.of(context).pop();
                              } else {
                                Navigator.of(context).push(
                                  MaterialPageRoute<void>(
                                    builder: (_) =>
                                        OrderDetailsScreen(state: widget.state),
                                  ),
                                );
                              }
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
  }

  void _editPlateDialog() {
    final codes = ['A', 'B', 'C', 'D', 'M', 'U', 'W', 'Z'];
    var tempCode = _emirateCode;
    final tempNum = TextEditingController(text: _plateController.text);

    showDialog<void>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setModalState) => AlertDialog(
          backgroundColor: RecoColors.navyPrimary,
          title: const Text(
            'تعديل لوحة المركبة',
            style: TextStyle(
              fontFamily: 'Tajawal',
              fontWeight: FontWeight.w800,
              color: RecoColors.white,
            ),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: codes.map((c) {
                  final active = c == tempCode;
                  return ChoiceChip(
                    label: Text(c),
                    selected: active,
                    selectedColor: RecoColors.gold,
                    labelStyle: TextStyle(
                      fontWeight: FontWeight.w800,
                      color: active ? RecoColors.navyDark : RecoColors.white,
                    ),
                    onSelected: (_) => setModalState(() => tempCode = c),
                  );
                }).toList(),
              ),
              const SizedBox(height: 14),
              TextField(
                controller: tempNum,
                keyboardType: TextInputType.number,
                maxLength: 5,
                style: const TextStyle(color: RecoColors.white, fontSize: 18),
                decoration: const InputDecoration(
                  labelText: 'رقم اللوحة',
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
                setState(() {
                  _emirateCode = tempCode;
                  _plateController.text = tempNum.text.trim();
                });
                Navigator.of(ctx).pop();
              },
              child: const Text('حفظ'),
            ),
          ],
        ),
      ),
    );
  }
}

class _ToggleOptionPill extends StatelessWidget {
  const _ToggleOptionPill({
    required this.label,
    required this.selected,
    required this.positive,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final bool positive;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final activeBg = positive ? RecoColors.greenSoft : RecoColors.redSoft;
    final activeFg = positive ? RecoColors.green : RecoColors.red;

    return Material(
      color: selected ? activeBg : const Color(0xFFE9EEF5),
      borderRadius: BorderRadius.circular(12),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          height: 46,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: selected ? activeFg : const Color(0xFFD0DAE7),
              width: selected ? 1.6 : 1,
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (selected) ...[
                Icon(
                  positive ? Icons.check_circle_rounded : Icons.cancel_rounded,
                  size: 18,
                  color: activeFg,
                ),
                const SizedBox(width: 6),
              ],
              Text(
                label,
                style: TextStyle(
                  fontFamily: 'Tajawal',
                  fontSize: 15,
                  fontWeight: FontWeight.w800,
                  color: selected ? activeFg : RecoColors.textMutedDark,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
