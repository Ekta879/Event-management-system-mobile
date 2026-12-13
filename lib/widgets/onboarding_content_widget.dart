import 'package:flutter/material.dart';

import 'package:eventify_project/models/onboarding_model.dart';

import 'app_colors_widget.dart';

class OnboardingContentWidget extends StatelessWidget {
  const OnboardingContentWidget({super.key, required this.page});

  final OnboardingModel page;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          width: double.infinity,
          height: 260,
          decoration: BoxDecoration(
            color: page.backgroundColor,
            borderRadius: BorderRadius.circular(30),
          ),
          clipBehavior: Clip.antiAlias,
          child: Image.asset(
            page.imagePath,
            fit: BoxFit.cover,
            semanticLabel: page.title,
          ),
        ),
        const SizedBox(height: 32),
        Text(
          page.title,
          textAlign: TextAlign.center,
          style: const TextStyle(
            color: AppColors.onboardingGreen,
            fontSize: 26,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 16),
        Text(
          page.description,
          textAlign: TextAlign.center,
          style: const TextStyle(color: Color(0xFF777777), fontSize: 16),
        ),
      ],
    );
  }
}

typedef OnboardingContent = OnboardingContentWidget;
