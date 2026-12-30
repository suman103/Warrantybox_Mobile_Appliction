import 'package:material_ui/material_ui.dart';
import 'package:warrantybox/theme/theme_data.dart';
import 'package:warrantybox/widgets/auth_widgets.dart';

class SignupPages extends StatefulWidget {
  const SignupPages({super.key});

  @override
  State<SignupPages> createState() => _SignupPagesState();
}

class _SignupPagesState extends State<SignupPages> {
  final _formKey = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _email = TextEditingController();
  final _password = TextEditingController();
  final _confirm = TextEditingController();

  @override
  void dispose() {
    _name.dispose();
    _email.dispose();
    _password.dispose();
    _confirm.dispose();
    super.dispose();
  }

  void _createAccount() {
    if (!_formKey.currentState!.validate()) return;

    // Go back to login and send the name with it
    Navigator.pop(context, _name.text.trim());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PhotoBackground(
        child: SafeArea(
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
                            loginSelected: false,
                            onLogin: () => Navigator.pop(context),
                            onSignup: () {},
                          ),
                          const SizedBox(height: 40),
                          Text(
                            'Create your\naccount.',
                            style: AppText.display(36, color: Colors.white),
                          ),
                          const Spacer(),
                          AuthField(
                            label: 'User name',
                            controller: _name,
                            hint: 'Your name',
                            validator: (v) => (v == null || v.trim().isEmpty)
                                ? 'Enter your name'
                                : null,
                          ),
                          const SizedBox(height: 14),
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
                          const SizedBox(height: 14),
                          AuthField(
                            label: 'Password',
                            controller: _password,
                            isPassword: true,
                            validator: (v) => (v == null || v.length < 6)
                                ? 'Use at least 6 characters'
                                : null,
                          ),
                          const SizedBox(height: 14),
                          AuthField(
                            label: 'Confirm password',
                            controller: _confirm,
                            isPassword: true,
                            textInputAction: TextInputAction.done,
                            validator: (v) => v != _password.text
                                ? 'Passwords do not match'
                                : null,
                          ),
                          const SizedBox(height: 24),
                          ElevatedButton(
                            onPressed: _createAccount,
                            child: const Text('Create account'),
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
