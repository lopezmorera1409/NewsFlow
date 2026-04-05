import 'package:flutter_test/flutter_test.dart';
import 'package:newsflow/main.dart';

void main() {
  testWidgets('NewsFlow shows login title', (tester) async {
    await tester.pumpWidget(const NewsFlowApp());
    expect(find.text('NewsFlow'), findsOneWidget);
  });
}
