import 'package:bloc_state_management/data/dummy_data.dart';
import 'package:bloc_state_management/pages/buttom_pages/bookings_page.dart';
import 'package:bloc_state_management/pages/buttom_pages/home_page.dart';
import 'package:bloc_state_management/pages/buttom_pages/profile_page.dart';
import 'package:bloc_state_management/pages/buttom_pages/search_page.dart';

import 'package:material_ui/material_ui.dart';

class DashboardPage extends StatefulWidget {
  const new({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  int _selectedIndex = 0;
  late final List<Widget> lstBottomScreen = [
    HomePage(),
    SearchPage(),
    BookingsPage(),
    ProfilePage(
      tutor: tutors.first,
      onBack: () {
        setState(() {
          _selectedIndex = 0;
        });
      },
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: lstBottomScreen[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Search'),
          BottomNavigationBarItem(
            icon: Icon(Icons.calendar_today),
            label: 'Bookings',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
        backgroundColor: Colors.white,
        selectedItemColor: const Color(0xFF38BDF8),
        unselectedItemColor: const Color(0xFF94A3B8),
        currentIndex: _selectedIndex,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
      ),
    );
  }
}
