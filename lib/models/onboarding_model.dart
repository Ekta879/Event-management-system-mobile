import 'package:flutter/material.dart';

class OnboardingModel {
  const OnboardingModel({
    required this.title,
    required this.description,
    required this.imagePath,
    required this.backgroundColor,
    required this.iconColor,
  });

  final String title;
  final String description;
  final String imagePath;
  final Color backgroundColor;
  final Color iconColor;
}
