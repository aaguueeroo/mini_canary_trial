import 'package:cached_network_image/cached_network_image.dart';
import 'package:country_flags/country_flags.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:mini_canary_trial/config/constants/app_constants.dart';
import 'package:mini_canary_trial/src/user_list/user_list_view_model.dart';
import 'package:mini_canary_trial/src/user_profile/user_profile_controller.dart';
import 'package:mini_canary_trial/src/user_profile/widgets/profile_shimmer.dart';

class UserProfilePage extends StatefulWidget {
  final UserListViewModel? user;

  const UserProfilePage({
    super.key,
    this.user,
  });

  @override
  State<UserProfilePage> createState() => _UserProfilePageState();
}

class _UserProfilePageState extends State<UserProfilePage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      print('DEBUG: UserProfilePage initState - widget.user: ${widget.user != null ? "exists (id: ${widget.user!.id})" : "null"}');
      final userArg = ModalRoute.of(context)?.settings.arguments;
      print('DEBUG: UserProfilePage route arguments: $userArg (type: ${userArg?.runtimeType})');
      if (userArg is UserListViewModel) {
        print('DEBUG: Found UserListViewModel in route arguments, using it (id: ${userArg.id})');
        final controller = context.read<UserProfileController>();
        controller.loadUser(userArg.id);
      } else if (widget.user != null) {
        print('DEBUG: Using widget.user (id: ${widget.user!.id})');
        final controller = context.read<UserProfileController>();
        controller.loadUser(widget.user!.id);
      } else {
        print('DEBUG: No user found in widget or route arguments!');
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    if (widget.user == null) {
      return Scaffold(
        body: const Center(
          child: Text('User not found'),
        ),
      );
    }

    return Scaffold(
      backgroundColor: Colors.transparent,
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        systemOverlayStyle: SystemUiOverlayStyle.light,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.of(context).pop(),
        ),
        titleSpacing: 0,
        title: Consumer<UserProfileController>(
          builder: (context, controller, child) {
            final profileUser = controller.user;
            if (profileUser == null) {
              return Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  widget.user?.name ?? '',
                  style: Theme.of(context).textTheme.displaySmall?.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                ),
              );
            }
            return Align(
              alignment: Alignment.centerLeft,
              child: Text(
                profileUser.name,
                style: Theme.of(context).textTheme.displaySmall?.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
              ),
            );
          },
        ),
      ),
      body: Consumer<UserProfileController>(
        builder: (context, controller, child) {
          if (controller.isLoading && controller.user == null) {
            return const ProfileShimmer();
          }

          if (controller.errorMessage != null && controller.user == null) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    controller.errorMessage!,
                    style: Theme.of(context).textTheme.bodyLarge,
                  ),
                  const SizedBox(height: AppConstants.spacingMedium),
                  ElevatedButton(
                    onPressed: () {
                      if (widget.user != null) {
                        controller.loadUser(widget.user!.id);
                      }
                    },
                    child: const Text('Retry'),
                  ),
                ],
              ),
            );
          }

          final profileUser = controller.user;
          if (profileUser == null) {
            return const Center(
              child: Text('User not found'),
            );
          }

          return SizedBox.expand(
            child: Stack(
              children: [
                Positioned.fill(
                  child: CachedNetworkImage(
                    imageUrl: profileUser.profilePictureUrl,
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
              Positioned(
                top: 0,
                left: 0,
                right: 0,
                height: MediaQuery.of(context).padding.top + kToolbarHeight + AppConstants.spacingLarge,
                child: Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      stops: const [0.0, 1.0],
                      colors: [
                        Colors.black.withValues(alpha: 0.6),
                        Colors.transparent,
                      ],
                    ),
                  ),
                ),
              ),
              DraggableScrollableSheet(
                initialChildSize: 0.5,
                minChildSize: 0.3,
                maxChildSize: 0.95,
                builder: (context, scrollController) => Container(
                  decoration: BoxDecoration(
                    color: Theme.of(context).scaffoldBackgroundColor,
                    borderRadius: const BorderRadius.vertical(
                      top: Radius.circular(AppConstants.radiusXLarge),
                    ),
                  ),
                  child: SingleChildScrollView(
                    controller: scrollController,
                    padding: const EdgeInsets.all(AppConstants.spacingLarge),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Center(
                          child: Container(
                            width: 40,
                            height: 4,
                            margin: const EdgeInsets.only(bottom: AppConstants.spacingMedium),
                            decoration: BoxDecoration(
                              color: Colors.grey.shade300,
                              borderRadius: BorderRadius.circular(2),
                            ),
                          ),
                        ),
                        Row(
                          children: [
                            Text(
                              '${profileUser.age} years old',
                              style: Theme.of(context).textTheme.bodyLarge,
                            ),
                            const SizedBox(width: AppConstants.spacingMedium),
                            CountryFlag.fromCountryCode(
                              profileUser.countryFlagCode,
                              height: 20,
                              width: 30,
                            ),
                            const SizedBox(width: AppConstants.spacingSmall),
                            Text(
                              profileUser.country,
                              style: Theme.of(context).textTheme.bodyLarge,
                            ),
                          ],
                        ),
                        const SizedBox(height: AppConstants.spacingLarge),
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
                                  profileUser.learningLanguageFlagCode,
                                  height: 20,
                                  width: 30,
                                ),
                                const SizedBox(width: AppConstants.spacingSmall),
                                Text(
                                  profileUser.learningLanguage,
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
                          profileUser.description,
                          style: Theme.of(context).textTheme.bodyLarge,
                        ),
                        SizedBox(height: MediaQuery.of(context).padding.bottom + AppConstants.spacingLarge),
                      ],
                    ),
                  ),
                ),
              ),
            ],
            ),
          );
        },
      ),
    );
  }
}

