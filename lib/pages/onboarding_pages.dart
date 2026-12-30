import 'package:material_ui/material_ui.dart';
import 'package:warrantybox/pages/login_pages.dart';
import 'package:warrantybox/pages/onboarding2_pages.dart';

// Screen 1
class Onboardingpages extends StatelessWidget {
  const Onboardingpages({super.key});

  @override
  Widget build(BuildContext context) {
    return OnboardingLayout(
      index: 0,
      title: "Store Your Warranties",
      desc: "Keep all your product warranties in one safe place.",
      image: "assets/images/image2.jpg",
      buttonText: "Next",
      onNext: () => Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => const Onboarding2Pages()),
      ),
    );
  }
}

// Shared design used by all 3 onboarding screens
class OnboardingLayout extends StatelessWidget {
  final int index;
  final String title;
  final String desc;
  final String image;
  final String buttonText;
  final VoidCallback onNext;

  const OnboardingLayout({
    super.key,
    required this.index,
    required this.title,
    required this.desc,
    required this.image,
    required this.buttonText,
    required this.onNext,
  });

  // Opens login and removes the onboarding screens from the back stack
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
      body: SafeArea(
        child: Column(
          children: [
            Align(
              alignment: Alignment.centerRight,
              child: TextButton(
                onPressed: () => goToLogin(context),
                child: const Text("Skip"),
              ),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  children: [
                    Expanded(child: Image.asset(image)),
                    const SizedBox(height: 24),
                    Text(
                      title,
                      style: const TextStyle(
                          fontSize: 24, fontWeight: FontWeight.bold),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 12),
                    Text(desc, textAlign: TextAlign.center),
                  ],
                ),
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                3,
                (i) => Container(
                  margin: const EdgeInsets.all(4),
                  width: index == i ? 20 : 8,
                  height: 8,
                  decoration: BoxDecoration(
                    color: index == i ? Colors.blue : Colors.grey,
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(24),
              child: SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: onNext,
                  child: Text(buttonText),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}