import 'package:material_ui/material_ui.dart';
import 'package:warrantybox/pages/dashboard_pages.dart';
import 'package:warrantybox/pages/signup_pages.dart';
import 'package:warrantybox/theme/theme_data.dart';
import 'package:warrantybox/widgets/auth_widgets.dart';

class LoginPages extends StatefulWidget {
  const LoginPages({super.key});

  @override
  State<LoginPages> createState() => _LoginPagesState();
}

class _LoginPagesState extends State<LoginPages> {
  final _formKey = GlobalKey<FormState>();
  final _email = TextEditingController();
  final _password = TextEditingController();

  String _userName = '';

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  // Opens sign up and waits for the name to come back
  Future<void> _openSignup() async {
    final name = await Navigator.push<String>(
      context,
      MaterialPageRoute(builder: (_) => const SignupPages()),
    );

    if (name != null && mounted) {
      setState(() => _userName = name);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Account created. Log in to continue.')),
      );
    }
  }

  void _login() {
    if (!_formKey.currentState!.validate()) return;

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => DashboardPages(userName: _userName)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PhotoBackground(
        child: SafeArea(
          // These widgets let the page scroll when the keyboard opens
          child: LayoutBuilder(
            builder: (context, constraints) => SingleChildScrollView(
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: constraints.maxHeight),
                child: IntrinsicHeight(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(24, 20, 24, 24),
                    child: Form(
                      key: _formKey,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          AuthTabs(
                            loginSelected: true,
                            onLogin: () {},
                            onSignup: _openSignup,
                          ),
                          const SizedBox(height: 48),
                          Text(
                            _userName.isEmpty
                                ? 'Welcome back.'
                                : 'Welcome back,\n$_userName',
                            style: AppText.display(36, color: Colors.white),
                          ),
                          const SizedBox(height: 10),
                          Text(
                            'Log in to see your warranties.',
                            style: AppText.body(15, color: Colors.white70),
                          ),

                          // Pushes the form to the bottom
                          const Spacer(),

                          AuthField(
                            label: 'Email',
                            controller: _email,
                            hint: 'you@example.com',
                            keyboardType: TextInputType.emailAddress,
                            validator: (v) {
                              final text = (v ?? '').trim();
                              if (!text.contains('@') || !text.contains('.')) {
                                return 'Enter a valid email';
                              }
                              return null;
                            },
                          ),
                          const SizedBox(height: 16),
                          AuthField(
                            label: 'Password',
                            controller: _password,
                            isPassword: true,
                            textInputAction: TextInputAction.done,
                            validator: (v) => (v == null || v.isEmpty)
                                ? 'Enter your password'
                                : null,
                          ),
                          const SizedBox(height: 24),
                          ElevatedButton(
                            onPressed: _login,
                            child: const Text('Login'),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
