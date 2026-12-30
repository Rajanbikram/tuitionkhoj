import 'package:bloc_state_management/pages/%20splash_page.dart';
import 'package:material_ui/material_ui.dart';



class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'TuitionKhoj',
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: const Color(0xFF38BDF8),
      ),
      home: const SplashPage(),
    );
  }
}