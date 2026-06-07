import 'package:flutter_test/flutter_test.dart';

import 'package:makeup_app/main.dart';
import 'package:makeup_app/providers/auth_provider.dart';
import 'package:makeup_app/providers/favorites_provider.dart';

void main() {
  testWidgets('App builds smoke test', (WidgetTester tester) async {
    final favoritesProvider = FavoritesProvider();
    final authService = AuthService();
    await favoritesProvider.init();

    await tester.pumpWidget(MyApp(
      favoritesProvider: favoritesProvider,
      authService: authService,
    ));
    await tester.pump();

    expect(find.byType(MyApp), findsOneWidget);
  });
}
