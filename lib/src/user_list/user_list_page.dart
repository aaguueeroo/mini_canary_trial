import 'package:cached_network_image/cached_network_image.dart';
import 'package:country_flags/country_flags.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:mini_canary_trial/config/constants/app_constants.dart';
import 'package:mini_canary_trial/src/matching/matching_modal.dart';
import 'package:mini_canary_trial/src/user_list/user_list_controller.dart';
import 'package:mini_canary_trial/src/user_list/user_list_view_model.dart';

class UserListPage extends StatefulWidget {
  const UserListPage({super.key});

  @override
  State<UserListPage> createState() => _UserListPageState();
}

class _UserListPageState extends State<UserListPage> {
  late final PageController _pageController = PageController(viewportFraction: 0.98);
  int _currentPageIndex = 0;
  int _previousPageIndex = 0;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<UserListController>().loadUsers();
    });
    _pageController.addListener(() {
      final newIndex = _pageController.page?.round() ?? 0;
      if (newIndex != _currentPageIndex) {
        setState(() {
          _previousPageIndex = _currentPageIndex;
          _currentPageIndex = newIndex;
        });
      }
    });
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Consumer<UserListController>(
        builder: (context, controller, child) {
          if (controller.isLoading) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          if (controller.errorMessage != null) {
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
                    onPressed: () => controller.loadUsers(),
                    child: const Text('Retry'),
                  ),
                ],
              ),
            );
          }

          if (controller.users.isEmpty) {
            return Center(
              child: Text(
                'No users available',
                style: Theme.of(context).textTheme.bodyLarge,
              ),
            );
          }

          final currentUser = controller.users[_currentPageIndex];

          return Stack(
            children: [
              PageView.builder(
                controller: _pageController,
                itemCount: controller.users.length,
                onPageChanged: (index) {
                  setState(() {
                    _previousPageIndex = _currentPageIndex;
                    _currentPageIndex = index;
                  });
                },
                itemBuilder: (context, index) {
                  final user = controller.users[index];
                  return Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppConstants.spacingSmall / 2,
                    ),
                    child: SizedBox(
                      width: double.infinity,
                      height: double.infinity,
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
                  );
                },
              ),
              Positioned(
                left: 0,
                right: 0,
                bottom: 0,
                child: UserInfoCard(
                  user: currentUser,
                  slideDirection: _currentPageIndex > _previousPageIndex ? 1.0 : -1.0,
                  onLearnPressed: () {
                    final matchedUser = controller.getUserById(currentUser.id);
                    if (matchedUser != null && context.mounted) {
                      showModalBottomSheet(
                        context: context,
                        isScrollControlled: true,
                        backgroundColor: Colors.transparent,
                        builder: (context) => DraggableScrollableSheet(
                          initialChildSize: 0.5,
                          minChildSize: 0.3,
                          maxChildSize: 0.9,
                          builder: (context, scrollController) => MatchingModal(
                            matchedUser: matchedUser,
                          ),
                        ),
                      );
                    }
                  },
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class UserInfoCard extends StatelessWidget {
  final UserListViewModel user;
  final double slideDirection;
  final VoidCallback onLearnPressed;

  const UserInfoCard({
    super.key,
    required this.user,
    required this.slideDirection,
    required this.onLearnPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context).scaffoldBackgroundColor,
        borderRadius: const BorderRadius.vertical(
          top: Radius.circular(AppConstants.radiusXLarge),
        ),
      ),
      padding: const EdgeInsets.all(AppConstants.spacingLarge),
      child: SafeArea(
        top: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AnimatedSwitcher(
              duration: const Duration(milliseconds: 300),
              switchInCurve: Curves.easeInOut,
              switchOutCurve: Curves.easeInOut,
              layoutBuilder: (currentChild, previousChildren) {
                return Stack(
                  alignment: Alignment.bottomLeft,
                  children: <Widget>[
                    ...previousChildren,
                    if (currentChild != null) currentChild,
                  ],
                );
              },
              transitionBuilder: (child, animation) {
                // AnimatedSwitcher: 
                // - Entering widget: forward animation (status = forward, value 0->1)
                // - Exiting widget: reverse animation (status = reverse, value 1->0)
                final isExiting = animation.status == AnimationStatus.reverse;
                
                if (isExiting) {
                  // Exiting widget: slides from center to -slideDirection
                  // When slideDirection=1.0 (next): exits to left (Offset(-1.0, 0))
                  // When slideDirection=-1.0 (prev): exits to right (Offset(1.0, 0))
                  return SlideTransition(
                    position: Tween<Offset>(
                      begin: Offset.zero,
                      end: Offset(-slideDirection, 0),
                    ).animate(animation),
                    child: child,
                  );
                } else {
                  // Entering widget: slides from slideDirection to center
                  // When slideDirection=1.0 (next): enters from right (Offset(1.0, 0))
                  // When slideDirection=-1.0 (prev): enters from left (Offset(-1.0, 0))
                  return SlideTransition(
                    position: Tween<Offset>(
                      begin: Offset(slideDirection, 0),
                      end: Offset.zero,
                    ).animate(animation),
                    child: child,
                  );
                }
              },
              child: _UserInfoContent(
                key: ValueKey(user.id),
                user: user,
              ),
            ),
            const SizedBox(height: AppConstants.spacingMedium),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: onLearnPressed,
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppConstants.spacingXLarge,
                    vertical: AppConstants.spacingMedium,
                  ),
                ),
                child: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 300),
                  transitionBuilder: (child, animation) {
                    return FadeTransition(
                      opacity: animation,
                      child: child,
                    );
                  },
                  child: Text(
                    'Learn with ${user.name}',
                    key: ValueKey(user.id),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _UserInfoContent extends StatelessWidget {
  final UserListViewModel user;

  const _UserInfoContent({
    super.key,
    required this.user,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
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
      ],
    );
  }
}

