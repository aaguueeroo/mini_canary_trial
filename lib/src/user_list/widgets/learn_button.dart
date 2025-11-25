import 'package:flutter/material.dart';
import 'package:mini_canary_trial/config/constants/app_constants.dart';

class LearnButton extends StatelessWidget {
  final String userName;
  final VoidCallback onPressed;

  const LearnButton({
    super.key,
    required this.userName,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          padding: const EdgeInsets.symmetric(
            horizontal: AppConstants.spacingXLarge,
            vertical: AppConstants.spacingMedium,
          ),
        ),
        child: Text('Learn with $userName'),
      ),
    );
  }
}

