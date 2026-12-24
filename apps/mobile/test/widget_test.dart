import 'package:flutter_test/flutter_test.dart';
import 'package:mde_home/app/mde_home_app.dart';

void main() {
  testWidgets('MDE Home shell renders dashboard', (tester) async {
    await tester.pumpWidget(const MdeHomeApp());
    expect(find.text('MDE HOME'), findsOneWidget);
    expect(find.text('Quick access'), findsOneWidget);
  });
}
