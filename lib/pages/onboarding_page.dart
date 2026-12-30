import 'package:bloc_state_management/pages/login_page.dart';
import 'package:bloc_state_management/pages/signup_page.dart';
import 'package:bloc_state_management/theme/app_theme.dart';
import 'package:material_ui/material_ui.dart';

class OnboardingPage extends StatefulWidget {
  const OnboardingPage({super.key});

  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage> {
  PageController controller = PageController();
  int currentIndex = 0;

  List<Map<String, dynamic>> items = [
    {
      'icon': Icons.travel_explore,
      'title': 'Find tutors near you',
      'text':
          'Search by subject, area, fee, and rating, then see nearby tutors on the map.',
    },
    {
      'icon': Icons.event_available,
      'title': 'Try a demo class first',
      'text':
          'Pick a date and time, send a request, and track whether your tutor accepts it.',
    },
    {
      'icon': Icons.verified_user,
      'title': 'Learn with confidence',
      'text':
          'Choose verified tutors, read real reviews, and save your favourites for later.',
    },
  ];

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  void goToLogin() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => LoginPage()),
    );
  }

  void goToSignup() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => SignupPage()),
    );
  }

  void nextPage() {
    if (currentIndex == items.length - 1) {
      goToSignup();
    } else {
      controller.nextPage(
        duration: Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  // One slide: picture on top, title and text below
  Widget slide(Map<String, dynamic> item) {
    return Column(
      children: [
        Expanded(
          child: Container(
            width: double.infinity,
            decoration: BoxDecoration(
              color: AppColors.light,
              borderRadius: BorderRadius.circular(32),
            ),
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: Container(
                padding: const EdgeInsets.all(40),
                decoration: const BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                ),
                child: Icon(item['icon'], size: 96, color: AppColors.primary),
              ),
            ),
          ),
        ),
        const SizedBox(height: 32),
        Text(
          item['title'],
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontSize: 26,
            fontWeight: FontWeight.bold,
            color: AppColors.dark,
          ),
        ),
        const SizedBox(height: 12),
        Text(
          item['text'],
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontSize: 15,
            height: 1.5,
            color: AppColors.grey,
          ),
        ),
        const SizedBox(height: 28),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final bool isLast = currentIndex == items.length - 1;

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 8, 24, 16),
          child: Column(
            children: [
              // App name and Skip button
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'TuitionKhoj',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: AppColors.primary,
                    ),
                  ),
                  TextButton(onPressed: goToLogin, child: const Text('Skip')),
                ],
              ),
              const SizedBox(height: 12),

              // Slides
              Expanded(
                child: PageView.builder(
                  controller: controller,
                  itemCount: items.length,
                  onPageChanged: (index) {
                    setState(() {
                      currentIndex = index;
                    });
                  },
                  itemBuilder: (context, index) => slide(items[index]),
                ),
              ),

              // Dots
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  for (int i = 0; i < items.length; i++)
                    AnimatedContainer(
                      duration: const Duration(milliseconds: 300),
                      margin: const EdgeInsets.symmetric(horizontal: 4),
                      height: 8,
                      width: currentIndex == i ? 26 : 8,
                      decoration: BoxDecoration(
                        color: currentIndex == i
                            ? AppColors.primary
                            : AppColors.border,
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 24),

              ElevatedButton(
                onPressed: nextPage,
                child: Text(isLast ? 'Get Started' : 'Next'),
              ),
              TextButton(
                onPressed: goToLogin,
                child: const Text('Already have an account? Log in'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
