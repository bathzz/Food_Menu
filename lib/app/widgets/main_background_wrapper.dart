import 'package:flutter/material.dart';
import 'package:food_menu_app/app/core/core.dart';

class MainBackgroundWrapper extends StatelessWidget {
  final Widget child;
  const MainBackgroundWrapper({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            AppColors.primaryOrange,
            Color.fromARGB(255, 255, 250, 241),
          ],
          stops: [0.0, 0.4],
        ),
      ),
      child: child,
    );
  }
}
