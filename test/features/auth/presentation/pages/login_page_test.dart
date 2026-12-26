import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:library_project/features/books/providers/book_catalog_provider.dart';
import 'package:library_project/features/auth/presentation/pages/login_page.dart';
import 'package:library_project/features/home/presentation/pages/home_page.dart';
import 'package:library_project/generated/app_localizations.dart';

void main() {
  Future<void> pumpLoginPage(WidgetTester tester) {
    return tester.pumpWidget(
      ChangeNotifierProvider(
        create: (_) => BookCatalogProvider(source: BookCatalogSource.mock),
        child: MaterialApp(
          locale: const Locale('en'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: const LoginPage(),
        ),
      ),
    );
  }

  testWidgets('valid local login opens the home page', (tester) async {
    await pumpLoginPage(tester);

    final fields = find.byType(TextFormField);
    await tester.enterText(fields.at(0), '12345678');
    await tester.enterText(fields.at(1), 'password');
    await tester.tap(find.text('Login'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
    await tester.pump(const Duration(milliseconds: 400));

    expect(find.byType(HomePage), findsOneWidget);
    expect(find.byType(LoginPage), findsNothing);
  });

  testWidgets('invalid login remains on the login page', (tester) async {
    await pumpLoginPage(tester);

    await tester.tap(find.text('Login'));
    await tester.pumpAndSettle();

    expect(find.byType(LoginPage), findsOneWidget);
    expect(find.byType(HomePage), findsNothing);
  });
}
