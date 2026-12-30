import 'package:material_ui/material_ui.dart';

class SearchPage extends StatefulWidget {
  const new({super.key});

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Text('Search page', style: TextStyle(fontSize: 22)),
      ),
    );
  }
}
