import 'package:material_ui/material_ui.dart';
import '../theme/reco_theme.dart';

class GoldButton extends StatelessWidget {
  const GoldButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon,
    this.height = 54,
    this.backgroundColor = RecoColors.gold,
    this.foregroundColor = RecoColors.navyDark,
  });

  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;
  final double height;
  final Color backgroundColor;
  final Color foregroundColor;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: height,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: backgroundColor,
          foregroundColor: foregroundColor,
          disabledBackgroundColor: RecoColors.navyElevated,
          elevation: 2,
          shadowColor: backgroundColor.withValues(alpha: 0.35),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
          textStyle: const TextStyle(
            fontFamily: 'Tajawal',
            fontSize: 17,
            fontWeight: FontWeight.w800,
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            if (icon != null) ...[
              Icon(icon, size: 22),
              const SizedBox(width: 8),
            ],
            Text(label),
          ],
        ),
      ),
    );
  }
}

class DriverAvatar extends StatelessWidget {
  const DriverAvatar({
    super.key,
    this.radius = 28,
    this.showBorder = true,
  });

  final double radius;
  final bool showBorder;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(showBorder ? 2.5 : 0),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: showBorder
            ? Border.all(color: RecoColors.gold, width: 2)
            : null,
      ),
      child: CircleAvatar(
        radius: radius,
        backgroundColor: RecoColors.navyElevated,
        backgroundImage: const AssetImage('assets/images/driver_avatar.jpg'),
      ),
    );
  }
}

class RecoBackHeader extends StatelessWidget {
  const RecoBackHeader({
    super.key,
    required this.title,
    this.onBack,
    this.trailing,
  });

  final String title;
  final VoidCallback? onBack;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      color: RecoColors.navyDark,
      child: Row(
        children: [
          IconButton(
            onPressed: onBack ?? () => Navigator.of(context).maybePop(),
            icon: const Icon(
              Icons.arrow_back_ios_new_rounded,
              color: RecoColors.white,
              size: 20,
            ),
          ),
          Expanded(
            child: Text(
              title,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontFamily: 'Tajawal',
                fontSize: 19,
                fontWeight: FontWeight.w700,
                color: RecoColors.white,
              ),
            ),
          ),
          SizedBox(
            width: 48,
            child: trailing ?? const SizedBox.shrink(),
          ),
        ],
      ),
    );
  }
}

class OrderProgressStepper extends StatelessWidget {
  const OrderProgressStepper({
    super.key,
    required this.currentStep,
  });

  /// 0 = تم الطلب, 1 = تم قبوله, 2 = في الطريق, 3 = وصل
  final int currentStep;

  @override
  Widget build(BuildContext context) {
    const labels = ['تم الطلب', 'تم قبوله', 'في الطريق', 'وصل'];
    return Row(
      children: List.generate(labels.length, (i) {
        final done = i <= currentStep;
        final isLast = i == labels.length - 1;
        return Expanded(
          child: Row(
            children: [
              Expanded(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Row(
                      children: [
                        if (i > 0)
                          Expanded(
                            child: Container(
                              height: 3,
                              color: i <= currentStep
                                  ? RecoColors.greenBright
                                  : RecoColors.navyBorder,
                            ),
                          ),
                        Container(
                          width: 24,
                          height: 24,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: done
                                ? RecoColors.greenBright
                                : RecoColors.navyElevated,
                            border: Border.all(
                              color: done
                                  ? RecoColors.greenBright
                                  : RecoColors.navyBorder,
                              width: 2,
                            ),
                          ),
                          child: done
                              ? const Icon(
                                  Icons.check_rounded,
                                  size: 14,
                                  color: Colors.white,
                                )
                              : null,
                        ),
                        if (!isLast)
                          Expanded(
                            child: Container(
                              height: 3,
                              color: i < currentStep
                                  ? RecoColors.greenBright
                                  : RecoColors.navyBorder,
                            ),
                          ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Text(
                      labels[i],
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontFamily: 'Tajawal',
                        fontSize: 11,
                        fontWeight: done ? FontWeight.w700 : FontWeight.w500,
                        color: done
                            ? RecoColors.white
                            : RecoColors.textMutedLight,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      }),
    );
  }
}

class RoleSwitcherSheet extends StatelessWidget {
  const RoleSwitcherSheet({
    super.key,
    required this.onSelectRole,
    required this.currentRoleIndex,
  });

  final ValueChanged<int> onSelectRole;
  final int currentRoleIndex;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 14, 20, 28),
      decoration: const BoxDecoration(
        color: RecoColors.navyPrimary,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 44,
            height: 4,
            decoration: BoxDecoration(
              color: RecoColors.navyBorder,
              borderRadius: BorderRadius.circular(10),
            ),
          ),
          const SizedBox(height: 16),
          const Text(
            'التبديل بين واجهات النظام',
            style: TextStyle(
              fontFamily: 'Tajawal',
              fontSize: 18,
              fontWeight: FontWeight.w800,
              color: RecoColors.white,
            ),
          ),
          const SizedBox(height: 4),
          const Text(
            'استعرض تجربة العميل، السائق، ولوحة تحكم الإدارة',
            style: TextStyle(
              fontFamily: 'Tajawal',
              fontSize: 13,
              color: RecoColors.textMutedLight,
            ),
          ),
          const SizedBox(height: 16),
          _RoleTile(
            title: 'تطبيق العميل',
            subtitle: 'طلب سطحة، اختيار الخدمة، متابعة الطلب والمحفظة',
            icon: Icons.person_rounded,
            selected: currentRoleIndex == 0,
            onTap: () => onSelectRole(0),
          ),
          const SizedBox(height: 10),
          _RoleTile(
            title: 'لوحة السائق',
            subtitle: 'استقبال الطلبات، الملاحة، توثيق الرحلة والأرباح',
            icon: Icons.local_shipping_rounded,
            selected: currentRoleIndex == 1,
            onTap: () => onSelectRole(1),
          ),
          const SizedBox(height: 10),
          _RoleTile(
            title: 'لوحة تحكم الإدارة (Reco Admin)',
            subtitle: 'الإحصائيات، الخريطة الحية، إدارة الخدمات والطلبات',
            icon: Icons.dashboard_rounded,
            selected: currentRoleIndex == 2,
            onTap: () => onSelectRole(2),
          ),
        ],
      ),
    );
  }
}

class _RoleTile extends StatelessWidget {
  const _RoleTile({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.selected,
    required this.onTap,
  });

  final String title;
  final String subtitle;
  final IconData icon;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: selected ? RecoColors.navyElevated : RecoColors.navyCard,
      borderRadius: BorderRadius.circular(14),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(14),
        child: Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
              color: selected ? RecoColors.gold : RecoColors.navyBorder,
              width: selected ? 1.8 : 1,
            ),
          ),
          child: Row(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: selected
                      ? RecoColors.gold
                      : RecoColors.gold.withValues(alpha: 0.14),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  icon,
                  color: selected ? RecoColors.navyDark : RecoColors.gold,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontFamily: 'Tajawal',
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                        color: RecoColors.white,
                      ),
                    ),
                    Text(
                      subtitle,
                      style: const TextStyle(
                        fontFamily: 'Tajawal',
                        fontSize: 12,
                        color: RecoColors.textMutedLight,
                      ),
                    ),
                  ],
                ),
              ),
              Icon(
                selected ? Icons.check_circle_rounded : Icons.chevron_left_rounded,
                color: selected ? RecoColors.gold : RecoColors.textMutedLight,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
