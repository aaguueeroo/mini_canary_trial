import 'package:flutter/material.dart';
import 'package:mini_canary_trial/config/constants/app_constants.dart';

class MatchingSuccessState extends StatelessWidget {
  final String userName;
  final VoidCallback onViewProfile;

  const MatchingSuccessState({
    super.key,
    required this.userName,
    required this.onViewProfile,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(AppConstants.spacingXLarge),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const SizedBox(height: AppConstants.spacingLarge),
          Icon(
            Icons.check_circle,
            size: 80,
            color: Theme.of(context).colorScheme.tertiary,
          ),
          const SizedBox(height: AppConstants.spacingLarge),
          Text(
            'Yes! You matched with $userName!',
            style: Theme.of(context).textTheme.displaySmall,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: AppConstants.spacingLarge),
          ElevatedButton(
            onPressed: onViewProfile,
            style: ElevatedButton.styleFrom(
              padding: const EdgeInsets.symmetric(
                horizontal: AppConstants.spacingXLarge,
                vertical: AppConstants.spacingMedium,
              ),
            ),
            child: const Text('View Profile'),
          ),
          const SizedBox(height: AppConstants.spacingLarge),
        ],
      ),
    );
  }
}

