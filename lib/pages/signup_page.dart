import 'package:bloc_state_management/pages/login_page.dart';
import 'package:bloc_state_management/theme/app_theme.dart';
import 'package:bloc_state_management/widgets/auth_header.dart';
import 'package:material_ui/material_ui.dart';

class SignupPage extends StatefulWidget {
  const SignupPage({super.key});

  @override
  State<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final phoneController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmController = TextEditingController();

  String role = 'Student';
  bool hidePassword = true;

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    passwordController.dispose();
    confirmController.dispose();
    super.dispose();
  }

  void showMessage(String text) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(text)),
    );
  }

  void goToLogin() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => LoginPage()),
    );
  }

  void register() {
    if (nameController.text.trim().isEmpty ||
        emailController.text.trim().isEmpty ||
        phoneController.text.trim().isEmpty ||
        passwordController.text.isEmpty ||
        confirmController.text.isEmpty) {
      showMessage('Please fill in all fields');
      return;
    }
    if (!emailController.text.contains('@')) {
      showMessage('Please enter a valid email');
      return;
    }
    if (passwordController.text.length < 6) {
      showMessage('Password must be at least 6 characters');
      return;
    }
    if (passwordController.text != confirmController.text) {
      showMessage('Passwords do not match');
      return;
    }

    // TODO: call the register API here later
    showMessage('Account created. Please log in.');
    goToLogin();
  }

  // Label with a text field below it
  Widget field(
    String label,
    String hint,
    IconData icon,
    TextEditingController controller, {
    TextInputType? type,
    bool hide = false,
    Widget? suffix,
  }) {
    return Padding(
      padding: const EdgeInsets.only(top: 18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: const TextStyle(fontWeight: FontWeight.w600)),
          const SizedBox(height: 8),
          TextField(
            controller: controller,
            keyboardType: type,
            obscureText: hide,
            decoration: InputDecoration(
              hintText: hint,
              prefixIcon: Icon(icon),
              suffixIcon: suffix,
            ),
          ),
        ],
      ),
    );
  }

  Widget roleCard(String value, IconData icon) {
    final bool selected = role == value;
    final Color color = selected ? AppColors.primary : AppColors.grey;

    return Expanded(
      child: GestureDetector(
        onTap: () {
          setState(() {
            role = value;
          });
        },
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 16),
          decoration: BoxDecoration(
            color: selected ? AppColors.light : Colors.white,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
              color: selected ? AppColors.primary : AppColors.border,
              width: 1.5,
            ),
          ),
          child: Column(
            children: [
              Icon(icon, color: color),
              const SizedBox(height: 6),
              Text(
                value,
                style: TextStyle(fontWeight: FontWeight.w600, color: color),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            const AuthHeader(
              title: 'Create Account',
              subtitle: 'Fill in your details to get started.',
            ),
            Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'I am joining as',
                    style: TextStyle(fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      roleCard('Student', Icons.school_outlined),
                      const SizedBox(width: 12),
                      roleCard('Tutor', Icons.cast_for_education),
                    ],
                  ),
                  field(
                    'Full Name',
                    'Your full name',
                    Icons.person_outline,
                    nameController,
                  ),
                  field(
                    'Email Address',
                    'you@example.com',
                    Icons.mail_outline,
                    emailController,
                    type: TextInputType.emailAddress,
                  ),
                  field(
                    'Phone Number',
                    '98XXXXXXXX',
                    Icons.phone_outlined,
                    phoneController,
                    type: TextInputType.phone,
                  ),
                  field(
                    'Password',
                    'At least 6 characters',
                    Icons.lock_outline,
                    passwordController,
                    hide: hidePassword,
                    suffix: IconButton(
                      icon: Icon(
                        hidePassword
                            ? Icons.visibility_outlined
                            : Icons.visibility_off_outlined,
                      ),
                      onPressed: () {
                        setState(() {
                          hidePassword = !hidePassword;
                        });
                      },
                    ),
                  ),
                  field(
                    'Confirm Password',
                    'Re-enter password',
                    Icons.lock_outline,
                    confirmController,
                    hide: hidePassword,
                  ),
                  const SizedBox(height: 28),
                  ElevatedButton(
                    onPressed: register,
                    child: Text('Register as $role'),
                  ),
                  const SizedBox(height: 12),
                  Center(
                    child: TextButton(
                      onPressed: goToLogin,
                      child: const Text('Already have an account? Log in'),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
