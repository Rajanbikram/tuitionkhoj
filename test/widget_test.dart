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
    await tester.enterText(find.byType(TextField), 'chem');
    await tester.pumpAndSettle();
    expect(find.text('Dr. Priya Sharma'), findsOneWidget);
    expect(find.text('Prof. Rajesh Verma'), findsNothing);

    await tester.tap(find.text('Bookings'));
    await tester.pumpAndSettle();
    expect(find.text('Pending'), findsOneWidget);

    await tester.tap(find.text('Profile'));
    await tester.pumpAndSettle();
    expect(find.text('Tutor Profile'), findsOneWidget);
    expect(find.text('Prof. Rajesh Verma'), findsOneWidget);

    // Back returns to the Home tab
    await tester.tap(find.byTooltip('Back'));
    await tester.pumpAndSettle();
    expect(find.text('Next class'), findsOneWidget);

    await tester.tap(find.text('Profile'));
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text('Log Out'));
    await tester.tap(find.text('Log Out'));
    await tester.pumpAndSettle();
    expect(find.byType(LoginPage), findsOneWidget);
  });

  testWidgets('booking a demo class adds it to bookings', (tester) async {
    await open(tester, const DashboardPage());
    await tester.tap(find.text('Search'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Book').first);
    await tester.pumpAndSettle();
    expect(find.text('Tutor Profile'), findsOneWidget);

    await tester.tap(find.byTooltip('Add favourite'));
    await tester.pump();
    expect(find.byTooltip('Remove favourite'), findsOneWidget);

    await tester.ensureVisible(find.text('04:00 PM'));
    await tester.tap(find.text('04:00 PM'));
    await tester.ensureVisible(find.byType(TextField));
    await tester.enterText(find.byType(TextField), 'Need help with optics');
    await tester.tap(find.text('Book Demo Class'));
    await tester.pumpAndSettle();
    expect(find.text('Tutor Profile'), findsNothing);

    await tester.tap(find.text('Bookings'));
    await tester.pumpAndSettle();
    await tester.scrollUntilVisible(
      find.text('Note: Need help with optics'),
      100,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.textContaining('04:00 PM'), findsOneWidget);
  });
}
