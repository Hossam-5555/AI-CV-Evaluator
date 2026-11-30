import 'package:flutter_test/flutter_test.dart';

import 'package:final1/core/services/myservices.dart';
import 'package:final1/main.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUpAll(() async {
    await initialservisec();
  });

  testWidgets('HireSense app boots to auth or shell', (tester) async {
    await tester.pumpWidget(const HireSenseApp());
    await tester.pump();
    expect(find.byType(HireSenseApp), findsOneWidget);
  });
}
