import 'package:material_ui/material_ui.dart';
import 'package:warrantybox/pages/dashboard_pages.dart';
import 'package:warrantybox/pages/signup_pages.dart';

class LoginPages extends StatefulWidget {
  const LoginPages({super.key});

  @override
  State<LoginPages> createState() => _LoginPagesState();
}

class _LoginPagesState extends State<LoginPages> {
  final TextEditingController _email = TextEditingController();
  final TextEditingController _password = TextEditingController();

  String _userName = "";

  // Opens sign up and waits for the name to come back
  Future<void> _openSignup() async {
    final name = await Navigator.push<String>(
      context,
      MaterialPageRoute(builder: (_) => const SignupPages()),
    );

    if (name != null && mounted) {
      setState(() => _userName = name);
    }
  }

  void _login() {
    if (_email.text.trim().isEmpty || _password.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please enter email and password")),
      );
      return;
    }

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const DashboardPages()),
    );
  }

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  // White boxes so the fields are readable on top of the image
  InputDecoration _field(String label) {
    return InputDecoration(
      labelText: label,
      filled: true,
      fillColor: Colors.white,
      border: const OutlineInputBorder(),
    );
  }

  // "Login" and "Sign-up" at the top. The selected one has a white line.
  Widget _tab(String text, bool selected, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Text(
            text,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 4),
          Container(
            width: 45,
            height: 5,
            decoration: BoxDecoration(
              color: selected ? Colors.white : Colors.transparent,
              borderRadius: BorderRadius.circular(4),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset("assets/images/image2.jpg", fit: BoxFit.cover),
          Container(color: Colors.black54),
          SafeArea(
            // These 4 widgets let the page scroll when the keyboard opens
            child: LayoutBuilder(
              builder: (context, constraints) => SingleChildScrollView(
                child: ConstrainedBox(
                  constraints:
                      BoxConstraints(minHeight: constraints.maxHeight),
                  child: IntrinsicHeight(
                    child: Padding(
                      padding: const EdgeInsets.all(24),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Top left
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              _tab("Login", true, () {}),
                              const SizedBox(width: 32),
                              _tab("Sign-up", false, _openSignup),
                            ],
                          ),
                          const SizedBox(height: 60),
                          Text(
                            "welcome back.\n$_userName",
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          // Pushes everything below to the bottom
                          const Spacer(),

                          TextField(
                            controller: _email,
                            keyboardType: TextInputType.emailAddress,
                            decoration: _field("Email"),
                          ),
                          const SizedBox(height: 16),
                          TextField(
                            controller: _password,
                            obscureText: true,
                            decoration: _field("Password"),
                          ),
                          const SizedBox(height: 24),
                          SizedBox(
                            width: double.infinity,
                            height: 50,
                            child: ElevatedButton(
                              onPressed: _login,
                              child: const Text("Login"),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}