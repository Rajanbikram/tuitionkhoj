import 'package:bloc_state_management/app.dart';
import 'package:bloc_state_management/pages/dashboard.dart';
import 'package:bloc_state_management/pages/login_page.dart';
import 'package:bloc_state_management/pages/onboarding_page.dart';
import 'package:bloc_state_management/pages/signup_page.dart';
import 'package:bloc_state_management/theme/app_theme.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

// Loads the real Inter font so text has its real size in the tests
Future<void> loadInter() async {
  final loader = FontLoader('Inter');
  for (final name in ['Regular', 'Medium', 'SemiBold', 'Bold']) {
    loader.addFont(rootBundle.load('assets/fonts/Inter-$name.ttf'));
  }
  await loader.load();
}

void main() {
  setUpAll(loadInter);

  // Opens a page on a small phone screen
  Future<void> open(WidgetTester tester, Widget page) async {
    tester.view.physicalSize = const Size(360, 640);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(MaterialApp(theme: appTheme, home: page));
  }

  testWidgets('splash opens onboarding', (tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.pump(const Duration(seconds: 3));
    await tester.pumpAndSettle();
    expect(find.byType(OnboardingPage), findsOneWidget);
  });

  testWidgets('onboarding ends on signup', (tester) async {
    await open(tester, const OnboardingPage());
    for (final button in ['Next', 'Next', 'Get Started']) {
      await tester.tap(find.text(button));
      await tester.pumpAndSettle();
    }
    expect(find.byType(SignupPage), findsOneWidget);
  });

  testWidgets('login opens the dashboard', (tester) async {
    await open(tester, const LoginPage());
    await tester.enterText(find.byType(TextField).first, 'a@example.com');
    await tester.enterText(find.byType(TextField).last, 'secret');
    await tester.ensureVisible(find.text('Log In'));
    await tester.tap(find.text('Log In'));
    await tester.pumpAndSettle();
    expect(find.byType(DashboardPage), findsOneWidget);
  });

  testWidgets('each tab shows its dummy data', (tester) async {
    await open(tester, const DashboardPage());
    expect(find.text('Next class'), findsOneWidget);

    await tester.tap(find.text('Search'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), 'science');
    await tester.pumpAndSettle();
    expect(find.text('Bikash Thapa'), findsOneWidget);
    expect(find.text('Aarati Sharma'), findsNothing);

    await tester.tap(find.text('Bookings'));
    await tester.pumpAndSettle();
    expect(find.text('Pending'), findsOneWidget);

    await tester.tap(find.text('Profile'));
    await tester.pumpAndSettle();
    expect(find.text('Demo Student'), findsOneWidget);
  });
}
