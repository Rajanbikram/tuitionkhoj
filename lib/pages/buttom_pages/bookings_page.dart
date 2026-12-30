import 'package:material_ui/material_ui.dart';

class BookingsPage extends StatefulWidget {
  const new({super.key});

  @override
  State<BookingsPage> createState() => _BookingsPageState();
}

class _BookingsPageState extends State<BookingsPage> {
  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Text('Bookings page', style: TextStyle(fontSize: 22)),
      ),
    );
  }
}
