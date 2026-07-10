import 'package:flutter_test/flutter_test.dart';
import 'package:api_image_project/main.dart';

void main() {
  testWidgets('App builds successfully', (WidgetTester tester) async {
    await tester.pumpWidget(
      MyApp(),
    );

    expect(find.byType(MyApp), findsOneWidget);
  });
}
