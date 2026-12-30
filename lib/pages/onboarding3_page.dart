import 'package:material_ui/material_ui.dart';
import 'package:warrantybox/pages/onboarding_pages.dart';

// Screen 3
class Onboarding3Page extends StatelessWidget {
  const Onboarding3Page({super.key});

  @override
  Widget build(BuildContext context) {
    return OnboardingLayout(
      index: 2,
      icon: Icons.receipt_long_outlined,
      title: 'Claim with ease',
      desc:
          'Find the bill and product details in seconds when something breaks.',
      alignment: const Alignment(0.8, 0),
      buttonText: 'Get started',
      onNext: () => OnboardingLayout.goToLogin(context),
    );
  }
}
