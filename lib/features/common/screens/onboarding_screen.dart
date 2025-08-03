import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../shared/widgets/custom_button.dart';
import '../../../constants/app_strings.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset('assets/onboarding.png', height: 300),
            const SizedBox(height: 32),
            Text(
              "Connecting Lost Children\nwith Hopeful Futures",
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            const SizedBox(height: 32),
            CustomButton(
              text: AppStrings.getStarted,
              onPressed: () => context.go('/role-selection'),
            ),
          ],
        ),
      ),
    );
  }
}
