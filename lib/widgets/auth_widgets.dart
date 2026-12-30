import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:warrantybox/theme/theme_data.dart';

/// Dark photo with a gradient on top. Used by splash, onboarding,
/// login and sign-up so they all look like one family.
class PhotoBackground extends StatelessWidget {
  const PhotoBackground({
    super.key,
    required this.child,
    this.alignment = Alignment.center,
  });

  final Widget child;
  final Alignment alignment;

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light, // white status bar icons
      child: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset(
            'assets/images/image2.jpg',
            fit: BoxFit.cover,
            alignment: alignment,
          ),
          DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  AppColors.ink.withValues(alpha: 0.5),
                  AppColors.ink.withValues(alpha: 0.92),
                ],
              ),
            ),
          ),
          child,
        ],
      ),
    );
  }
}

/// "Login" and "Sign-up" at the top left of the auth screens.
class AuthTabs extends StatelessWidget {
  const AuthTabs({
    super.key,
    required this.loginSelected,
    required this.onLogin,
    required this.onSignup,
  });

  final bool loginSelected;
  final VoidCallback onLogin;
  final VoidCallback onSignup;

  Widget _tab(String text, bool selected, VoidCallback onTap) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: Column(
        children: [
          Text(
            text,
            style: AppText.display(
              20,
              color: selected ? Colors.white : Colors.white54,
            ),
          ),
          const SizedBox(height: 6),
          Container(
            width: 36,
            height: 4,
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
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _tab('Login', loginSelected, onLogin),
        const SizedBox(width: 28),
        _tab('Sign-up', !loginSelected, onSignup),
      ],
    );
  }
}

/// Text field with its label above, made for the dark photo screens.
class AuthField extends StatefulWidget {
  const AuthField({
    super.key,
    required this.label,
    required this.controller,
    this.hint,
    this.keyboardType,
    this.textInputAction = TextInputAction.next,
    this.isPassword = false,
    this.validator,
  });

  final String label;
  final TextEditingController controller;
  final String? hint;
  final TextInputType? keyboardType;
  final TextInputAction textInputAction;
  final bool isPassword;
  final FormFieldValidator<String>? validator;

  @override
  State<AuthField> createState() => _AuthFieldState();
}

class _AuthFieldState extends State<AuthField> {
  bool _hide = true;

  OutlineInputBorder _border(Color color, [double width = 1]) {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(14),
      borderSide: BorderSide(color: color, width: width),
    );
  }

  @override
  Widget build(BuildContext context) {
    final normal = _border(Colors.white.withValues(alpha: 0.22));
    final error = _border(const Color(0xFFFF9C94));

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          widget.label,
          style: AppText.body(14, color: Colors.white, weight: FontWeight.w700),
        ),
        const SizedBox(height: 8),
        TextFormField(
          controller: widget.controller,
          obscureText: widget.isPassword && _hide,
          keyboardType: widget.keyboardType,
          textInputAction: widget.textInputAction,
          validator: widget.validator,
          cursorColor: AppColors.blush,
          style: AppText.body(16, color: Colors.white),
          decoration: InputDecoration(
            hintText: widget.hint,
            hintStyle: AppText.body(15, color: Colors.white38),
            filled: true,
            fillColor: Colors.white.withValues(alpha: 0.10),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 16,
            ),
            border: normal,
            enabledBorder: normal,
            focusedBorder: _border(AppColors.blush, 1.5),
            errorBorder: error,
            focusedErrorBorder: _border(const Color(0xFFFF9C94), 1.5),
            errorStyle: AppText.body(12, color: const Color(0xFFFFB4AB)),
            suffixIcon: widget.isPassword
                ? IconButton(
                    onPressed: () => setState(() => _hide = !_hide),
                    icon: Icon(
                      _hide
                          ? Icons.visibility_outlined
                          : Icons.visibility_off_outlined,
                      color: Colors.white70,
                    ),
                  )
                : null,
          ),
        ),
      ],
    );
  }
}
