import 'package:bloc_state_management/data/dummy_data.dart';
import 'package:bloc_state_management/theme/app_theme.dart';
import 'package:bloc_state_management/widgets/tutor_card.dart';
import 'package:material_ui/material_ui.dart';

class SearchPage extends StatefulWidget {
  const new({super.key});

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  String searchText = '';

  @override
  Widget build(BuildContext context) {
    final String text = searchText.trim().toLowerCase();
    final List<Tutor> results = tutors.where((tutor) {
      return tutor.name.toLowerCase().contains(text) ||
          tutor.subject.toLowerCase().contains(text) ||
          tutor.area.toLowerCase().contains(text);
    }).toList();

    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            const Text(
              'Find a tutor',
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
                color: AppColors.dark,
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              onChanged: (value) {
                setState(() {
                  searchText = value;
                });
              },
              decoration: const InputDecoration(
                hintText: 'Name, subject or area',
                prefixIcon: Icon(Icons.search),
              ),
            ),
            const SizedBox(height: 20),
            if (results.isEmpty)
              const Padding(
                padding: EdgeInsets.only(top: 40),
                child: Text(
                  'No tutors found. Try another subject or area.',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: AppColors.grey),
                ),
              ),
            for (final tutor in results) TutorCard(tutor: tutor),
          ],
        ),
      ),
    );
  }
}
