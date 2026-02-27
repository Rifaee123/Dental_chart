import 'package:flutter/material.dart';

class SectionBarItem {
  final String title;
  final IconData icon;
  final Widget screen;

  const SectionBarItem({
    required this.title,
    required this.icon,
    required this.screen,
  });
}
