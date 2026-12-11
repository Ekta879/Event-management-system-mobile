import 'package:flutter/material.dart';

import 'package:eventify_project/models/onboarding_model.dart';
import 'package:eventify_project/widgets/app_colors_widget.dart';
import 'package:eventify_project/widgets/onboarding_content_widget.dart';

class OnboardingPage extends StatefulWidget {
  const OnboardingPage({super.key});

  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage> {
  int currentPage = 0;

  final List<OnboardingModel> pages = const [
    OnboardingModel(
      title: 'Discover Amazing Events',
      description: 'Explore exciting concerts, festivals and events happening around you.',
      imagePath: 'assets/images/on_boarding1.png',
      backgroundColor: Color(0xFFF2E5E8),
      iconColor: AppColors.onboardingPink,
    ),
    OnboardingModel(
      title: 'Connect With Your Community',
      description: 'Meet new people, share experiences and create unforgettable memories together.',
      imagePath: 'assets/images/on_boarding2.png',
      backgroundColor: Color(0xFFE8EEE7),
      iconColor: AppColors.onboardingGreen,
    ),
    OnboardingModel(
      title: 'Book Events Easily',
      description: 'Find your favourite events, book your tickets and enjoy every moment.',
      imagePath: 'assets/images/on_boarding3.png',
      backgroundColor: Color(0xFFF2E5E8),
      iconColor: AppColors.onboardingPink,
    ),
  ];

  void nextPage() {
    if (currentPage < pages.length - 1) {
      setState(() {
        currentPage++;
      });
    } else {
      Navigator.pushReplacementNamed(context, '/signup');
    }
  }

  void previousPage() {
    setState(() {
      currentPage--;
    });
  }

  void skipPage() {
    Navigator.pushReplacementNamed(context, '/signup');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFAF7F1),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              Row(
                children: [
                  Image.asset(
                    'assets/icons/event_logo.png',
                    width: 32,
                    height: 32,
                    fit: BoxFit.contain,
                    color: Colors.black,
                    colorBlendMode: BlendMode.srcIn,
                    semanticLabel: 'Gatherly logo',
                  ),
                  const SizedBox(width: 8),
                  const Text(
                    'Gatherly',
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const Spacer(),
                  TextButton(onPressed: skipPage, child: const Text('Skip')),
                ],
              ),
              Expanded(
                child: OnboardingContentWidget(page: pages[currentPage]),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(
                  pages.length,
                  (index) => Container(
                    width: currentPage == index ? 24 : 9,
                    height: 9,
                    margin: const EdgeInsets.symmetric(horizontal: 4),
                    decoration: BoxDecoration(
                      color: currentPage == index
                          ? AppColors.onboardingPink
                          : const Color(0xFFD8D2D0),
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 24),
              Row(
                children: [
                  if (currentPage > 0)
                    Expanded(
                      child: SizedBox(
                        height: 56,
                        child: OutlinedButton(
                          onPressed: previousPage,
                          style: OutlinedButton.styleFrom(
                            foregroundColor: AppColors.onboardingGreen,
                            side: const BorderSide(color: Color(0xFFD8D2D0)),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(18),
                            ),
                          ),
                          child: const Text('Back'),
                        ),
                      ),
                    ),
                  if (currentPage > 0) const SizedBox(width: 12),
                  Expanded(
                    child: SizedBox(
                      height: 56,
                      child: ElevatedButton(
                        onPressed: nextPage,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.onboardingPink,
                          foregroundColor: Colors.white,
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(18),
                          ),
                        ),
                        child: Text(
                          currentPage == pages.length - 1
                              ? 'Get Started'
                              : 'Next',
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
