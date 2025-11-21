// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter_test/flutter_test.dart';

import 'package:test_app_grocery/main.dart';
import 'package:test_app_grocery/routes/app_router.dart';
import 'package:test_app_grocery/screens/auth/data/auth_repository.dart';

void main() {
  testWidgets('Auth screen toggles between login and signup', (
    WidgetTester tester,
  ) async {
    final appRouter = AppRouter(authRepository: AuthRepository());

    await tester.pumpWidget(MyApp(appRouter: appRouter));
    await tester.pumpAndSettle();

    expect(find.text('Welcome Back'), findsOneWidget);
    expect(find.text('Create Account'), findsNothing);

    await tester.tap(find.text('Sign Up').first);
    await tester.pumpAndSettle();

    expect(find.text('Create Account'), findsOneWidget);
  });
}
