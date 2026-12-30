import 'package:material_ui/material_ui.dart';
import 'login_page.dart';
import 'signup_page.dart';

class OnboardingPage extends StatefulWidget {
  const OnboardingPage({super.key});

  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage> {
  PageController controller = PageController();
  int currentIndex = 0;

  Color blue = Color(0xFF38BDF8);
  Color blueDark = Color(0xFF0284C7);
  Color blueLight = Color(0xFFE0F2FE);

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

  @override
  Widget build(BuildContext context) {
    bool isLast = currentIndex == items.length - 1;

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.fromLTRB(24, 8, 24, 24),
          child: Column(
            children: [
              // Skip button
              Container(
                height: 48,
                width: double.infinity,
                alignment: Alignment.centerRight,
                child: isLast
                    ? null
                    : TextButton(
                        onPressed: goToLogin,
                        child: Text(
                          'Skip',
                          style: TextStyle(color: Colors.grey, fontSize: 14),
                        ),
                      ),
              ),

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
                  itemBuilder: (context, index) {
                    return Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          height: 260,
                          width: 260,
                          decoration: BoxDecoration(
                            color: blueLight,
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            items[index]['icon'],
                            size: 120,
                            color: blue,
                          ),
                        ),
                        SizedBox(height: 40),
                        Text(
                          items[index]['title'],
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 26,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 12),
                        Text(
                          items[index]['text'],
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 14,
                            height: 1.6,
                            color: Colors.grey,
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ),

              // Dots
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  for (int i = 0; i < items.length; i++)
                    AnimatedContainer(
                      duration: Duration(milliseconds: 300),
                      margin: EdgeInsets.symmetric(horizontal: 4),
                      height: 8,
                      width: currentIndex == i ? 26 : 8,
                      decoration: BoxDecoration(
                        color: currentIndex == i ? blue : Color(0xFFCBD5E1),
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                ],
              ),
              SizedBox(height: 24),

              // Next / Get Started button
              Container(
                height: 52,
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: nextPage,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: blue,
                    foregroundColor: Colors.white,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: Text(
                    isLast ? 'Get Started' : 'Next',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                  ),
                ),
              ),

              // Login link (only on the last slide)
              Container(
                height: 44,
                child: isLast
                    ? Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            'Already have an account?',
                            style: TextStyle(fontSize: 13, color: Colors.grey),
                          ),
                          TextButton(
                            onPressed: goToLogin,
                            child: Text(
                              'Login',
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                                color: blueDark,
                              ),
                            ),
                          ),
                        ],
                      )
                    : null,
              ),
            ],
          ),
        ),
      ),
    );
  }
}