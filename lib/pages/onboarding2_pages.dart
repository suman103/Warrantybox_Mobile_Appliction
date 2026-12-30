import 'package:material_ui/material_ui.dart';
import 'package:warrantybox/pages/onboarding3_page.dart';
import 'package:warrantybox/pages/onboarding_pages.dart';

// Screen 2
class Onboarding2Pages extends StatelessWidget {
  const Onboarding2Pages({super.key});

  @override
  Widget build(BuildContext context) {
    return OnboardingLayout(
      index: 1,
      icon: Icons.notifications_active_outlined,
      title: 'Never miss an expiry',
      desc: 'Get a reminder before a warranty ends, so you can claim in time.',
      alignment: Alignment.center,
      buttonText: 'Next',
      onNext: () => Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => const Onboarding3Page()),
      ),
    );
  }
}
