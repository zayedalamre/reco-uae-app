import 'package:material_ui/material_ui.dart';
import '../../models/reco_models.dart';
import '../../theme/reco_theme.dart';
import 'customer_home_screen.dart';
import 'customer_more_screen.dart';
import 'customer_orders_screen.dart';
import 'customer_wallet_screen.dart';

class CustomerShell extends StatefulWidget {
  const CustomerShell({super.key, required this.state});

  final AppState state;

  @override
  State<CustomerShell> createState() => _CustomerShellState();
}

class _CustomerShellState extends State<CustomerShell> {
  int _index = 0;

  @override
  Widget build(BuildContext context) {
    final pages = [
      CustomerHomeScreen(state: widget.state),
      CustomerOrdersScreen(state: widget.state),
      CustomerWalletScreen(state: widget.state),
      CustomerMoreScreen(state: widget.state),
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
                icon: Icon(Icons.receipt_long_outlined),
                selectedIcon: Icon(Icons.receipt_long_rounded),
                label: 'طلباتي',
              ),
              NavigationDestination(
                icon: Icon(Icons.account_balance_wallet_outlined),
                selectedIcon: Icon(Icons.account_balance_wallet_rounded),
                label: 'المحفظة',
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
