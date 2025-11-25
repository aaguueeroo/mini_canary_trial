import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:mini_canary_trial/config/constants/app_constants.dart';
import 'package:mini_canary_trial/src/matching/widgets/matching_loading_state.dart';
import 'package:mini_canary_trial/src/matching/widgets/matching_success_state.dart';
import 'package:mini_canary_trial/src/user_list/user_list_controller.dart';
import 'package:mini_canary_trial/src/user_list/user_list_view_model.dart';

class MatchingModal extends StatefulWidget {
  final UserListViewModel matchedUser;

  const MatchingModal({
    super.key,
    required this.matchedUser,
  });

  @override
  State<MatchingModal> createState() => _MatchingModalState();
}

class _MatchingModalState extends State<MatchingModal>
    with SingleTickerProviderStateMixin {
  bool _isLoading = true;
  bool _hasError = false;
  String? _errorMessage;
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: AppConstants.animationDurationMedium),
    );
    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _animationController,
        curve: Curves.easeIn,
      ),
    );
    _startMatchingProcess();
  }

  Future<void> _startMatchingProcess() async {
    final controller = context.read<UserListController>();
    try {
      await controller.matchWithUser(widget.matchedUser.id);
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
        _animationController.forward();
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _isLoading = false;
          _hasError = true;
          _errorMessage = e.toString().replaceFirst('Exception: ', '');
        });
      }
    }
  }

  void _handleViewProfile() {
    Navigator.of(context).pop();
    Navigator.of(context).pushNamed(
      '/profile',
      arguments: widget.matchedUser,
    );
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context).scaffoldBackgroundColor,
        borderRadius: const BorderRadius.vertical(
          top: Radius.circular(AppConstants.radiusXLarge),
        ),
      ),
      child: AnimatedSwitcher(
        duration: const Duration(
          milliseconds: AppConstants.animationDurationMedium,
        ),
        child: _isLoading
            ? const MatchingLoadingState()
            : _hasError
                ? Padding(
                    padding: const EdgeInsets.all(AppConstants.spacingXLarge),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.error_outline,
                          size: 80,
                          color: Theme.of(context).colorScheme.error,
                        ),
                        const SizedBox(height: AppConstants.spacingLarge),
                        Text(
                          _errorMessage ?? 'An error occurred',
                          style: Theme.of(context).textTheme.bodyLarge,
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: AppConstants.spacingLarge),
                        ElevatedButton(
                          onPressed: () => Navigator.of(context).pop(),
                          child: const Text('Close'),
                        ),
                      ],
                    ),
                  )
                : FadeTransition(
                    opacity: _fadeAnimation,
                    child: MatchingSuccessState(
                      key: const ValueKey('success'),
                      userName: widget.matchedUser.name,
                      onViewProfile: _handleViewProfile,
                    ),
                  ),
      ),
    );
  }
}

