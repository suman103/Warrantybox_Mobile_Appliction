import 'package:material_ui/material_ui.dart';
import 'package:warrantybox/pages/onboarding_pages.dart';

// Screen 3
class Onboarding3Page extends StatelessWidget {
  const Onboarding3Page({super.key});

  @override
  Widget build(BuildContext context) {
    return OnboardingLayout(
      index: 2,
      title: "Claim with Ease",
      desc: "Find your bills and details instantly when you need them.",
      image: "assets/images/image2.jpg",
      buttonText: "Get Started",
      onNext: () => OnboardingLayout.goToLogin(context),
    );
  }
}