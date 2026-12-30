import 'package:material_ui/material_ui.dart';
import 'login_page.dart';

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

  final Color blue = Color(0xFF4DA0E8);
  final Color blueDark = Color(0xFF2B7FC9);
  final Color blueLight = Color(0xFFEAF4FE);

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

  InputDecoration fieldStyle(String hint, {Widget? suffix}) {
    return InputDecoration(
      hintText: hint,
      suffixIcon: suffix,
      contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide(color: Color(0xFFE2E8F0)),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide(color: blue, width: 1.6),
      ),
    );
  }

  Widget label(String text) {
    return Padding(
      padding: EdgeInsets.only(top: 16, bottom: 8),
      child: Text(
        text,
        style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
      ),
    );
  }

  Widget roleCard(String value, IconData icon) {
    bool selected = role == value;
    return Expanded(
      child: GestureDetector(
        onTap: () {
          setState(() {
            role = value;
          });
        },
        child: Container(
          height: 54,
          margin: EdgeInsets.only(right: value == 'Student' ? 12 : 0),
          decoration: BoxDecoration(
            color: selected ? blueLight : Colors.white,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
              color: selected ? blue : Color(0xFFE2E8F0),
              width: selected ? 2 : 1,
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, color: selected ? blueDark : Color(0xFF475569)),
              SizedBox(width: 8),
              Text(
                value,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: selected ? blueDark : Color(0xFF475569),
                ),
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
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              // Top part: app name, chip, and Log In / Register switch
              Container(
                width: double.infinity,
                padding: EdgeInsets.fromLTRB(20, 16, 20, 16),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'TuitionKhoj',
                              style: TextStyle(
                                fontSize: 26,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(
                              'Find Home & Online Tutors',
                              style: TextStyle(
                                fontSize: 13,
                                color: Color(0xFF64748B),
                              ),
                            ),
                          ],
                        ),
                        Container(
                          padding:
                              EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                          decoration: BoxDecoration(
                            color: blueLight,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            'Student / Tutor',
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                              color: blueDark,
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 16),

                    // Log In / Register switch
                    Container(
                      padding: EdgeInsets.all(5),
                      decoration: BoxDecoration(
                        color: Color(0xFFF1F5F9),
                        borderRadius: BorderRadius.circular(18),
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: GestureDetector(
                              onTap: goToLogin,
                              child: Container(
                                height: 44,
                                alignment: Alignment.center,
                                color: Colors.transparent,
                                child: Text(
                                  'Log In',
                                  style: TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.w600,
                                    color: Color(0xFF64748B),
                                  ),
                                ),
                              ),
                            ),
                          ),
                          Expanded(
                            child: Container(
                              height: 44,
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(14),
                                boxShadow: [
                                  BoxShadow(
                                    color: Color(0x14000000),
                                    blurRadius: 8,
                                    offset: Offset(0, 2),
                                  ),
                                ],
                              ),
                              child: Text(
                                'Register',
                                style: TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              Divider(height: 1, color: Color(0xFFE2E8F0)),

              // Form
              Container(
                width: double.infinity,
                padding: EdgeInsets.fromLTRB(20, 20, 20, 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Create Account',
                      style: TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 4),
                    Text(
                      'Fill in your details to get started.',
                      style: TextStyle(color: Color(0xFF64748B)),
                    ),

                    label('I am joining as'),
                    Row(
                      children: [
                        roleCard('Student', Icons.school),
                        roleCard('Tutor', Icons.cast_for_education),
                      ],
                    ),

                    label('Full Name'),
                    TextField(
                      controller: nameController,
                      decoration: fieldStyle('Your full name'),
                    ),

                    label('Email Address'),
                    TextField(
                      controller: emailController,
                      keyboardType: TextInputType.emailAddress,
                      decoration: fieldStyle('you@example.com'),
                    ),

                    label('Phone Number'),
                    TextField(
                      controller: phoneController,
                      keyboardType: TextInputType.phone,
                      decoration: fieldStyle('98XXXXXXXX'),
                    ),

                    label('Password'),
                    TextField(
                      controller: passwordController,
                      obscureText: hidePassword,
                      decoration: fieldStyle(
                        'At least 6 characters',
                        suffix: IconButton(
                          icon: Icon(
                            hidePassword
                                ? Icons.visibility_outlined
                                : Icons.visibility_off_outlined,
                            color: Color(0xFF94A3B8),
                          ),
                          onPressed: () {
                            setState(() {
                              hidePassword = !hidePassword;
                            });
                          },
                        ),
                      ),
                    ),

                    label('Confirm Password'),
                    TextField(
                      controller: confirmController,
                      obscureText: hidePassword,
                      decoration: fieldStyle('Re-enter password'),
                    ),
                    SizedBox(height: 28),

                    // Register button
                    Container(
                      height: 58,
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: register,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: blue,
                          foregroundColor: Colors.white,
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(18),
                          ),
                        ),
                        child: Text(
                          'Register as $role',
                          style: TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: 20),

                    // Log in link
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'Already have an account? ',
                          style: TextStyle(color: Color(0xFF475569)),
                        ),
                        GestureDetector(
                          onTap: goToLogin,
                          child: Text(
                            'Log in',
                            style: TextStyle(
                              color: blueDark,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}