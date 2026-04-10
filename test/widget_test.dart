import 'package:flutter_test/flutter_test.dart';
import 'package:skin_cancer_app/main.dart';

void main() {
  testWidgets('App should load splash screen', (WidgetTester tester) async {
    // تشغيل التطبيق
    await tester.pumpWidget(const SkinCancerApp());

    expect(find.byType(SkinCancerApp), findsOneWidget);
  });
}