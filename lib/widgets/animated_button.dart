// AI-ASSISTED: Animated Button Widget

import 'package:flutter/material.dart';

class AnimatedButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;

  const AnimatedButton({super.key, required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        width: 56,
        height: 56,
        decoration: const BoxDecoration(
          color: Colors.blue,
          shape: BoxShape.circle,
        ),
        child: Icon(icon, color: Colors.white),
      ),
    );
  }
}
