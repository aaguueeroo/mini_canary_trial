import 'package:country_flags/country_flags.dart';
import 'package:flutter/material.dart';
import 'package:mini_canary_trial/config/constants/app_constants.dart';
import 'package:mini_canary_trial/src/user_profile/user_profile_view_model.dart';

class ProfileInfoSection extends StatelessWidget {
  final UserProfileViewModel user;

  const ProfileInfoSection({
    super.key,
    required this.user,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppConstants.spacingMedium,
        vertical: AppConstants.spacingLarge,
      ),
      decoration: BoxDecoration(
        color: Theme.of(context).scaffoldBackgroundColor,
        borderRadius: const BorderRadius.vertical(
          top: Radius.circular(AppConstants.radiusXLarge),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(AppConstants.spacingMedium),
              child: Row(
                children: [
                  Text(
                    'Learning: ',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  CountryFlag.fromCountryCode(
                    user.learningLanguageFlagCode,
                    height: 20,
                    width: 30,
                  ),
                  const SizedBox(width: AppConstants.spacingSmall),
                  Text(
                    user.learningLanguage,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: AppConstants.spacingLarge),
          Text(
            'About',
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: AppConstants.spacingMedium),
          Text(
            user.description,
            style: Theme.of(context).textTheme.bodyLarge,
          ),
          const SizedBox(height: AppConstants.spacingXLarge),
        ],
      ),
    );
  }
}

