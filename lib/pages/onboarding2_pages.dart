import 'package:material_ui/material_ui.dart';
import 'package:warrantybox/pages/onboarding_pages.dart';
import 'package:warrantybox/pages/onboarding3_page.dart';

// Screen 2
class Onboarding2Pages extends StatelessWidget {
  const Onboarding2Pages({super.key});

  @override
  Widget build(BuildContext context) {
    return OnboardingLayout(
      index: 1,
      title: "Never Miss an Expiry",
      desc: "Get reminders before your warranty ends.",
      image: "assets/images/image2.jpg",
      buttonText: "Next",
      onNext: () => Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => const Onboarding3Page()),
      ),
    );
  }
}