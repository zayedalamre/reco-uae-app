import 'package:flutter_test/flutter_test.dart';
import 'package:reco_app/main.dart';

void main() {
  testWidgets('Reco app renders welcome screen in Arabic RTL', (tester) async {
    await tester.pumpWidget(const RecoApp());
    await tester.pump();
    expect(find.text('مرحباً بك في ريكو'), findsOneWidget);
    expect(find.text('تسجيل الدخول'), findsOneWidget);
    expect(find.text('متابعة كضيف'), findsOneWidget);
  });
}
