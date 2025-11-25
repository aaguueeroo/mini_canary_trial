import 'package:cached_network_image/cached_network_image.dart';
import 'package:country_flags/country_flags.dart';
import 'package:flutter/material.dart';
import 'package:mini_canary_trial/config/constants/app_constants.dart';
import 'package:mini_canary_trial/src/user_list/user_list_view_model.dart';
import 'package:mini_canary_trial/src/user_list/widgets/learn_button.dart';

class UserCard extends StatelessWidget {
  final UserListViewModel user;
  final VoidCallback onLearnPressed;

  const UserCard({
    super.key,
    required this.user,
    required this.onLearnPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(
        left: AppConstants.spacingSmall,
        right: AppConstants.spacingSmall,
        bottom: AppConstants.spacingSmall,
      ),
      child: Column(
        children: [
          Expanded(
            child: Container(
              width: double.infinity,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(AppConstants.radiusLarge),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.3),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(AppConstants.radiusLarge),
                child: CachedNetworkImage(
                  imageUrl: user.profilePictureUrl,
                  fit: BoxFit.cover,
                  placeholder: (context, url) => Container(
                    color: Colors.grey.shade800,
                    child: const Center(
                      child: CircularProgressIndicator(),
                    ),
                  ),
                  errorWidget: (context, url, error) => Container(
                    color: Colors.grey.shade800,
                    child: const Icon(Icons.error),
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: AppConstants.spacingMedium),
          Container(
            padding: const EdgeInsets.all(AppConstants.spacingMedium),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  user.name,
                  style: Theme.of(context).textTheme.displaySmall,
                ),
                const SizedBox(height: AppConstants.spacingSmall),
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Text(
                      '${user.age} years old',
                      style: Theme.of(context).textTheme.bodyLarge,
                    ),
                    const SizedBox(width: AppConstants.spacingSmall),
                    CountryFlag.fromCountryCode(
                      user.countryFlagCode,
                      height: 20,
                      width: 30,
                    ),
                    const SizedBox(width: AppConstants.spacingSmall),
                    Text(
                      user.country,
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                  ],
                ),
                const SizedBox(height: AppConstants.spacingSmall),
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Text(
                      'Learning: ',
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                    CountryFlag.fromCountryCode(
                      user.learningLanguageFlagCode,
                      height: 16,
                      width: 24,
                    ),
                    const SizedBox(width: AppConstants.spacingSmall),
                    Text(
                      user.learningLanguage,
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                  ],
                ),
                const SizedBox(height: AppConstants.spacingMedium),
                LearnButton(
                  userName: user.name,
                  onPressed: onLearnPressed,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

