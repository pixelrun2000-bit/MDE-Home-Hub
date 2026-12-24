import 'package:flutter_test/flutter_test.dart';
import 'package:mde_home/app/mde_home_app.dart';

void main() {
  testWidgets('MDE Home splash transitions to dashboard', (tester) async {
    await tester.pumpWidget(const MdeHomeApp());

    expect(find.text('MDE HOME'), findsOneWidget);
    expect(find.text('Smart Living. Simplified.'), findsOneWidget);

    await tester.pump(const Duration(milliseconds: 2400));
    await tester.pump(const Duration(milliseconds: 400));

    expect(find.text('Quick access'), findsOneWidget);
  });
}
