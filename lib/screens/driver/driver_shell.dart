import 'package:material_ui/material_ui.dart';
import '../../models/reco_models.dart';
import '../../theme/reco_theme.dart';
import 'driver_earnings_screen.dart';
import 'driver_home_screen.dart';
import 'driver_new_request_screen.dart';
import 'driver_settings_screen.dart';

class DriverShell extends StatefulWidget {
  const DriverShell({super.key, required this.state});

  final AppState state;

  @override
  State<DriverShell> createState() => _DriverShellState();
}

class _DriverShellState extends State<DriverShell> {
  int _index = 0;

  @override
  Widget build(BuildContext context) {
    final pages = [
      DriverHomeScreen(state: widget.state),
      _DriverOrdersTab(state: widget.state),
      DriverEarningsScreen(state: widget.state),
      DriverSettingsScreen(state: widget.state),
    ];

    return Scaffold(
      backgroundColor: RecoColors.navyDark,
      body: SafeArea(
        bottom: false,
        child: IndexedStack(index: _index, children: pages),
      ),
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          color: RecoColors.navyDark,
          border: Border(top: BorderSide(color: RecoColors.navyBorder, width: 0.8)),
        ),
        child: NavigationBarTheme(
          data: NavigationBarThemeData(
            backgroundColor: RecoColors.navyDark,
            indicatorColor: RecoColors.gold.withValues(alpha: 0.16),
            labelTextStyle: WidgetStateProperty.resolveWith((states) {
              final selected = states.contains(WidgetState.selected);
              return TextStyle(
                fontFamily: 'Tajawal',
                fontSize: 12,
                fontWeight: selected ? FontWeight.w800 : FontWeight.w500,
                color: selected ? RecoColors.gold : RecoColors.textMutedLight,
              );
            }),
            iconTheme: WidgetStateProperty.resolveWith((states) {
              final selected = states.contains(WidgetState.selected);
              return IconThemeData(
                color: selected ? RecoColors.gold : RecoColors.textMutedLight,
                size: 24,
              );
            }),
          ),
          child: NavigationBar(
            height: 68,
            selectedIndex: _index,
            onDestinationSelected: (i) => setState(() => _index = i),
            destinations: const [
              NavigationDestination(
                icon: Icon(Icons.home_outlined),
                selectedIcon: Icon(Icons.home_rounded),
                label: 'الرئيسية',
              ),
              NavigationDestination(
                icon: Icon(Icons.list_alt_outlined),
                selectedIcon: Icon(Icons.list_alt_rounded),
                label: 'الطلبات',
              ),
              NavigationDestination(
                icon: Icon(Icons.account_balance_wallet_outlined),
                selectedIcon: Icon(Icons.account_balance_wallet_rounded),
                label: 'الأرباح',
              ),
              NavigationDestination(
                icon: Icon(Icons.grid_view_outlined),
                selectedIcon: Icon(Icons.grid_view_rounded),
                label: 'المزيد',
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _DriverOrdersTab extends StatelessWidget {
  const _DriverOrdersTab({required this.state});

  final AppState state;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text(
          'الطلبات المتاحة',
          textAlign: TextAlign.center,
          style: TextStyle(
            fontFamily: 'Tajawal',
            fontSize: 20,
            fontWeight: FontWeight.w800,
            color: RecoColors.white,
          ),
        ),
        const SizedBox(height: 16),
        ...state.orders.map((order) {
          return Container(
            margin: const EdgeInsets.only(bottom: 12),
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: RecoColors.navyCard,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: RecoColors.navyBorder),
            ),
            child: Row(
              children: [
                CircleAvatar(
                  backgroundColor: RecoColors.gold.withValues(alpha: 0.16),
                  child: Icon(order.service.icon, color: RecoColors.gold),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '${order.pickup} ← ${order.dropoff}',
                        style: const TextStyle(
                          fontFamily: 'Tajawal',
                          fontSize: 14,
                          fontWeight: FontWeight.w800,
                          color: RecoColors.white,
                        ),
                      ),
                      Text(
                        '${order.service.title} • ${order.id}',
                        style: const TextStyle(
                          fontFamily: 'Tajawal',
                          fontSize: 12,
                          color: RecoColors.textMutedLight,
                        ),
                      ),
                    ],
                  ),
                ),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: RecoColors.gold,
                    foregroundColor: RecoColors.navyDark,
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  onPressed: () {
                    Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) => DriverNewRequestScreen(state: state),
                      ),
                    );
                  },
                  child: const Text(
                    'عرض',
                    style: TextStyle(
                      fontFamily: 'Tajawal',
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
              ],
            ),
          );
        }),
      ],
    );
  }
}
