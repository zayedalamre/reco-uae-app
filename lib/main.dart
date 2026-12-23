import 'package:material_ui/material_ui.dart';
import 'models/reco_models.dart';
import 'screens/admin/admin_dashboard_screen.dart';
import 'screens/auth_screen.dart';
import 'screens/customer/customer_shell.dart';
import 'screens/driver/driver_shell.dart';
import 'theme/reco_theme.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const RecoApp());
}

class RecoApp extends StatefulWidget {
  const RecoApp({super.key});

  @override
  State<RecoApp> createState() => _RecoAppState();
}

class _RecoAppState extends State<RecoApp> {
  final AppState _state = AppState();

  @override
  void dispose() {
    _state.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: _state,
      builder: (context, _) {
        return MaterialApp(
          title: 'Reco - ريكو',
          debugShowCheckedModeBanner: false,
          theme: RecoTheme.darkTheme(),
          builder: (context, child) {
            return Directionality(
              textDirection: TextDirection.rtl,
              child: child ?? const SizedBox.shrink(),
            );
          },
          home: !_state.isAuthenticated
              ? AuthScreen(state: _state)
              : switch (_state.role) {
                  AppRole.customer => CustomerShell(state: _state),
                  AppRole.driver => DriverShell(state: _state),
                  AppRole.admin => AdminDashboardScreen(state: _state),
                },
        );
      },
    );
  }
}
