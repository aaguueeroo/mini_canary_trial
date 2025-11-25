import 'package:flutter/material.dart';
import 'package:mini_canary_trial/config/constants/app_constants.dart';

class ProfileShimmer extends StatefulWidget {
  const ProfileShimmer({super.key});

  @override
  State<ProfileShimmer> createState() => _ProfileShimmerState();
}

class _ProfileShimmerState extends State<ProfileShimmer>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    )..repeat();
    _animation = Tween<double>(begin: -1.0, end: 2.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _animation,
      builder: (context, child) {
        return SizedBox.expand(
          child: Stack(
            children: [
              Positioned.fill(
                child: Container(
                  color: Colors.grey.shade800,
                ),
              ),
              Positioned(
                top: 0,
                left: 0,
                right: 0,
                height: MediaQuery.of(context).padding.top +
                    kToolbarHeight +
                    AppConstants.spacingLarge,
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
                            margin: const EdgeInsets.only(
                                bottom: AppConstants.spacingMedium),
                            decoration: BoxDecoration(
                              color: Colors.grey.shade300,
                              borderRadius: BorderRadius.circular(2),
                            ),
                          ),
                        ),
                        Row(
                          children: [
                            _buildShimmerBox(
                              width: 100,
                              height: 20,
                              animation: _animation,
                            ),
                            const SizedBox(width: AppConstants.spacingMedium),
                            _buildShimmerBox(
                              width: 30,
                              height: 20,
                              animation: _animation,
                            ),
                            const SizedBox(width: AppConstants.spacingSmall),
                            _buildShimmerBox(
                              width: 80,
                              height: 20,
                              animation: _animation,
                            ),
                          ],
                        ),
                        const SizedBox(height: AppConstants.spacingLarge),
                        Card(
                          child: Padding(
                            padding: const EdgeInsets.all(AppConstants.spacingMedium),
                            child: Row(
                              children: [
                                _buildShimmerBox(
                                  width: 80,
                                  height: 20,
                                  animation: _animation,
                                ),
                                const SizedBox(width: AppConstants.spacingSmall),
                                _buildShimmerBox(
                                  width: 30,
                                  height: 20,
                                  animation: _animation,
                                ),
                                const SizedBox(width: AppConstants.spacingSmall),
                                _buildShimmerBox(
                                  width: 100,
                                  height: 20,
                                  animation: _animation,
                                ),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(height: AppConstants.spacingLarge),
                        _buildShimmerBox(
                          width: 60,
                          height: 24,
                          animation: _animation,
                        ),
                        const SizedBox(height: AppConstants.spacingMedium),
                        _buildShimmerBox(
                          width: double.infinity,
                          height: 16,
                          animation: _animation,
                        ),
                        const SizedBox(height: AppConstants.spacingSmall),
                        _buildShimmerBox(
                          width: double.infinity,
                          height: 16,
                          animation: _animation,
                        ),
                        const SizedBox(height: AppConstants.spacingSmall),
                        _buildShimmerBox(
                          width: 200,
                          height: 16,
                          animation: _animation,
                        ),
                        SizedBox(
                          height: MediaQuery.of(context).padding.bottom +
                              AppConstants.spacingLarge,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildShimmerBox({
    required double width,
    required double height,
    required Animation<double> animation,
  }) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(4),
        gradient: LinearGradient(
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
          stops: [
            (animation.value - 0.3).clamp(0.0, 1.0),
            animation.value.clamp(0.0, 1.0),
            (animation.value + 0.3).clamp(0.0, 1.0),
          ],
          colors: [
            Colors.grey.shade700,
            Colors.grey.shade500,
            Colors.grey.shade700,
          ],
        ),
      ),
    );
  }
}

