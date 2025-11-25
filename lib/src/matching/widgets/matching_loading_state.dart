import 'package:flutter/material.dart';
import 'package:mini_canary_trial/config/constants/app_constants.dart';

class MatchingLoadingState extends StatelessWidget {
  const MatchingLoadingState({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(AppConstants.spacingXLarge),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const SizedBox(height: AppConstants.spacingLarge),
          const CircularProgressIndicator(),
          const SizedBox(height: AppConstants.spacingLarge),
          Text(
            'Matching...',
            style: Theme.of(context).textTheme.headlineMedium,
          ),
          const SizedBox(height: AppConstants.spacingMedium),
          Text(
            'Finding your perfect language partner',
            style: Theme.of(context).textTheme.bodyMedium,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: AppConstants.spacingLarge),
        ],
      ),
    );
  }
}

