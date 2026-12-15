import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_application_1/main.dart';

void main() {
  testWidgets('RecipeRadarApp renders BookCoverScreen', (tester) async {
    await tester.pumpWidget(const RecipeRadarApp());
    await tester.pumpAndSettle();

    expect(find.textContaining('RecipeRadar'), findsWidgets);
  });
}
