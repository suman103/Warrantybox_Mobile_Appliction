import 'package:material_ui/material_ui.dart';
import 'package:warrantybox/pages/onboarding_pages.dart';
import 'package:warrantybox/theme/theme_data.dart';
import 'package:warrantybox/widgets/auth_widgets.dart';
import 'package:warrantybox/widgets/seal_ring.dart';

class SplashPages extends StatefulWidget {
  const SplashPages({super.key});

  @override
  State<SplashPages> createState() => _SplashPagesState();
}

class _SplashPagesState extends State<SplashPages> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 3), () {
      if (!mounted) return;
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const Onboardingpages()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PhotoBackground(
        child: SafeArea(
          child: Column(
            children: [
              Expanded(
                child: Center(
                  child: SealRing(
                    size: 132,
                    strokeWidth: 8,
                    ticks: true,
                    progress: 0.72,
                    color: AppColors.blush,
                    trackColor: Colors.white.withValues(alpha: 0.16),
                    child: const Icon(
                      Icons.inventory_2_outlined,
                      color: Colors.white,
                      size: 40,
                    ),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(24, 0, 24, 48),
                child: Column(
                  children: [
                    Text(
                      'Warranty Box',
                      style: AppText.display(40, color: Colors.white),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Every warranty, kept in one place.',
                      style: AppText.body(15, color: Colors.white70),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
