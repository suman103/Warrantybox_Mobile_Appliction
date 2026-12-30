import 'package:material_ui/material_ui.dart';
import 'package:warrantybox/pages/login_pages.dart';
import 'package:warrantybox/pages/onboarding2_pages.dart';
import 'package:warrantybox/theme/theme_data.dart';
import 'package:warrantybox/widgets/auth_widgets.dart';

// Screen 1
class Onboardingpages extends StatelessWidget {
  const Onboardingpages({super.key});

  @override
  Widget build(BuildContext context) {
    return OnboardingLayout(
      index: 0,
      icon: Icons.inventory_2_outlined,
      title: 'Store your warranties',
      desc: 'Keep every warranty card and bill for your products in one safe place.',
      alignment: const Alignment(-0.8, 0),
      buttonText: 'Next',
      onNext: () => Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => const Onboarding2Pages()),
      ),
    );
  }
}

/// Design shared by the 3 onboarding screens.
class OnboardingLayout extends StatelessWidget {
  const OnboardingLayout({
    super.key,
    required this.index,
    required this.icon,
    required this.title,
    required this.desc,
    required this.buttonText,
    required this.onNext,
    this.alignment = Alignment.center,
  });

  final int index;
  final IconData icon;
  final String title;
  final String desc;
  final String buttonText;
  final VoidCallback onNext;
  final Alignment alignment;

  /// Opens login and removes the onboarding screens from the back stack.
  static void goToLogin(BuildContext context) {
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => const LoginPages()),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PhotoBackground(
        alignment: alignment,
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton(
                    onPressed: () => goToLogin(context),
                    style: TextButton.styleFrom(foregroundColor: Colors.white),
                    child: const Text('Skip'),
                  ),
                ),
                const Spacer(),
                Container(
                  width: 52,
                  height: 52,
                  decoration: BoxDecoration(
                    color: AppColors.blush.withValues(alpha: 0.16),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: AppColors.blush.withValues(alpha: 0.4),
                    ),
                  ),
                  child: Icon(icon, color: AppColors.blush),
                ),
                const SizedBox(height: 24),
                Text(title, style: AppText.display(34, color: Colors.white)),
                const SizedBox(height: 12),
                Text(
                  desc,
                  style: AppText.body(
                    16,
                    color: Colors.white.withValues(alpha: 0.78),
                    height: 1.5,
                  ),
                ),
                const SizedBox(height: 28),
                Row(
                  children: List.generate(
                    3,
                    (i) => Container(
                      margin: const EdgeInsets.only(right: 6),
                      width: index == i ? 28 : 8,
                      height: 8,
                      decoration: BoxDecoration(
                        color: index == i
                            ? AppColors.blush
                            : Colors.white.withValues(alpha: 0.35),
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                ElevatedButton(onPressed: onNext, child: Text(buttonText)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
