import 'package:flutter/material.dart';
import 'package:flutter_onboarding_slider/flutter_onboarding_slider.dart';
import 'package:app/components/bottom_navigation_bar.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:app/components/onboarding_content.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  Future<void> _completeOnboarding(BuildContext context) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setBool('first_time', false);

    if (context.mounted) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const BottomNavBar()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return OnBoardingSlider(
      finishButtonText: 'Start Now',
      onFinish: () => _completeOnboarding(context),
      finishButtonStyle: const FinishButtonStyle(
        backgroundColor: Color(0xFF7B6EF2),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(25)),
        ),
      ),
      skipTextButton: const Text(
        'Skip',
        style: TextStyle(
          fontSize: 16,
          color: Color(0xFF7B6EF2),
          fontWeight: FontWeight.w600,
          fontFamily: 'Poppins',
        ),
      ),
      trailing: const Text(
        'Skip',
        style: TextStyle(
          fontSize: 16,
          color: Color(0xFF7B6EF2),
          fontWeight: FontWeight.w600,
          fontFamily: 'Poppins',
        ),
      ),
      trailingFunction: () => _completeOnboarding(context),
      controllerColor: const Color(0xFF7B6EF2),
      totalPage: 6,
      headerBackgroundColor: Colors.white,
      pageBackgroundColor: Colors.white,
      background: [
        // Background untuk slide 1
        Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFF8B5CF6), Color(0xFFA855F7)],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
          ),
        ),
        // Background untuk slide 2
        Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFF8B5CF6), Color(0xFF7C3AED)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
        // Background untuk slide 3
        Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFF7C3AED), Color(0xFF8B5CF6)],
              begin: Alignment.topRight,
              end: Alignment.bottomLeft,
            ),
          ),
        ),
        // Background untuk slide 4
        Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFFA855F7), Color(0xFF7C3AED)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
        // Background untuk slide 5 // group member
        Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFFA855F7), Color(0xFF7C3AED)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
        // Background untuk slide 6
        Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFFA855F7), Color(0xFF7C3AED)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
      ],
      speed: 1.8,
      pageBodies: [
        OnboardingContent(
          imagePath: 'assets/images/doko.png',
          title: 'Welcome to DoKo',
          description:
              'Organize your tasks, achieve your goals.',
        ),
        OnboardingContent(
          imagePath: 'assets/images/1.png',
          title: 'Plan Every Step',
          description:
              'Visualize your schedule and conquer your deadlines.',
        ),
        OnboardingContent(
          imagePath: 'assets/images/2.png',
          title: 'Collaborative Group',
          description:
              'Work together, share tasks, and achieve goals as a team.',
        ),
        OnboardingContent(
          imagePath: 'assets/images/3.png',
          title: 'Easy Task Making',
          description:
              'Create, organize, and track your tasks effortlessly—all in one place.',
        ),
        OnboardingContent(
          imagePath: 'assets/images/4.png',
          title: 'Team Up',
          description:
              'Add your friends to the group and finish tasks faster.',
        ),
        OnboardingContent(
          imagePath: 'assets/images/5.png',
          title: 'Focus Mode',
          description:
              'Stay productive with our smart focus timer. Work better, rest smarter.',
        ),
      ],
    );
  }
}
