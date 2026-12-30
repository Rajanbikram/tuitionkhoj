import 'package:bloc_state_management/pages/login_page.dart';
import 'package:bloc_state_management/theme/app_theme.dart';
import 'package:material_ui/material_ui.dart';

class ProfilePage extends StatefulWidget {
  const new({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  void logout() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const LoginPage()),
    );
  }

  Widget infoRow(IconData icon, String label, String value) {
    return ListTile(
      leading: Icon(icon, color: AppColors.primary),
      title: Text(
        label,
        style: const TextStyle(fontSize: 13, color: AppColors.grey),
      ),
      subtitle: Text(
        value,
        style: const TextStyle(
          fontSize: 15,
          fontWeight: FontWeight.w600,
          color: AppColors.dark,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            const SizedBox(height: 12),
            const Center(
              child: CircleAvatar(
                radius: 46,
                backgroundColor: AppColors.light,
                child: Icon(Icons.person, size: 48, color: AppColors.primary),
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              'Demo Student',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: AppColors.dark,
              ),
            ),
            const SizedBox(height: 24),
            Material(
              color: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(18),
                side: const BorderSide(color: AppColors.border),
              ),
              child: Column(
                children: [
                  infoRow(Icons.mail_outline, 'Email', 'student@example.com'),
                  infoRow(Icons.phone_outlined, 'Phone', '98XXXXXXXX'),
                  infoRow(Icons.location_on_outlined, 'Area', 'Kathmandu'),
                  infoRow(Icons.school_outlined, 'Class', 'Grade 10'),
                ],
              ),
            ),
            const SizedBox(height: 24),
            ElevatedButton(onPressed: logout, child: const Text('Log Out')),
          ],
        ),
      ),
    );
  }
}
