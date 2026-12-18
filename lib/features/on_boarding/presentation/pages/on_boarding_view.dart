import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:restro_app/core/di/injection.dart';
import 'package:restro_app/core/navigation/route_names/route_names.dart';
import 'package:restro_app/features/on_boarding/presentation/bloc/on_boarding_cubit.dart';
import 'package:restro_app/features/on_boarding/presentation/bloc/on_boarding_state.dart';
import 'package:restro_app/l10n/app_localizations.dart';

class OnBoardingPage extends StatefulWidget {
  const OnBoardingPage({super.key});

  @override
  State<OnBoardingPage> createState() => _OnBoardingPageState();
}

class _OnBoardingPageState extends State<OnBoardingPage> {
  final PageController _pageController = PageController();

  static const List<_OnboardingItem> _pages = [
    _OnboardingItem(
      icon: Icons.restaurant_menu_rounded,
      titleKey: OnboardingTextKey.discover,
      descriptionKey: OnboardingTextKey.discoverDescription,
      color: Color(0xFFFF7043),
    ),
    _OnboardingItem(
      icon: Icons.delivery_dining_rounded,
      titleKey: OnboardingTextKey.delivery,
      descriptionKey: OnboardingTextKey.deliveryDescription,
      color: Color(0xFFFFA726),
    ),
    _OnboardingItem(
      icon: Icons.favorite_rounded,
      titleKey: OnboardingTextKey.enjoy,
      descriptionKey: OnboardingTextKey.enjoyDescription,
      color: Color(0xFF66BB6A),
    ),
  ];

  void _continue() {
    context.read<OnBoardingCubit>().nextPage(_pages.length);
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final currentPage = context.watch<OnBoardingCubit>().getCurrentPage;

    return BlocListener<OnBoardingCubit, OnBoardingState>(
      listener: (context, state) {
        if (state is OnBoardingCompleted) {
          nav.replace(RouteNames.auth.login.path);
        }

        if (state is OnBoardingPageChanged) {
          _pageController.animateToPage(
            state.currentPage,
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeInOut,
          );
        }
      },
      child: Scaffold(
        backgroundColor: Colors.white,
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(24, 12, 24, 24),
            child: Column(
              children: [
                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton(
                    onPressed: () =>
                        context.read<OnBoardingCubit>().skipOnBoarding(),
                    child: Text(l10n.skip),
                  ),
                ),
                Expanded(
                  child: PageView.builder(
                    controller: _pageController,
                    itemCount: _pages.length,
                    onPageChanged: (index) => context
                        .read<OnBoardingCubit>()
                        .updateCurrentPage(index),
                    itemBuilder: (context, index) =>
                        _OnboardingSlide(item: _pages[index]),
                  ),
                ),
                const SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(
                    _pages.length,
                    (index) => AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      margin: const EdgeInsets.symmetric(horizontal: 4),
                      height: 8,
                      width: index == currentPage ? 24 : 8,
                      decoration: BoxDecoration(
                        color: index == currentPage
                            ? theme.colorScheme.primary
                            : Colors.grey.shade300,
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                SizedBox(
                  width: double.infinity,
                  height: 54,
                  child: FilledButton(
                    onPressed: _continue,
                    child: Text(
                      currentPage == _pages.length - 1
                          ? l10n.getStarted
                          : l10n.next,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _OnboardingSlide extends StatelessWidget {
  const _OnboardingSlide({required this.item});

  final _OnboardingItem item;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;

    final title = switch (item.titleKey) {
      OnboardingTextKey.discover => l10n.discoverGreatFood,
      OnboardingTextKey.delivery => l10n.fastEasyDelivery,
      OnboardingTextKey.enjoy => l10n.enjoyEveryBite,
      _ => l10n.discoverGreatFood,
    };

    final description = switch (item.descriptionKey) {
      OnboardingTextKey.discoverDescription =>
        l10n.discoverGreatFoodDescription,
      OnboardingTextKey.deliveryDescription => l10n.fastEasyDeliveryDescription,
      OnboardingTextKey.enjoyDescription => l10n.enjoyEveryBiteDescription,
      _ => l10n.discoverGreatFoodDescription,
    };

    return LayoutBuilder(
      builder: (context, constraints) {
        final illustrationSize = (constraints.maxHeight * 0.42)
            .clamp(150.0, 240.0)
            .toDouble();

        return Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: illustrationSize,
              height: illustrationSize,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: item.color.withValues(alpha: 0.12),
              ),
              child: Center(
                child: Container(
                  width: illustrationSize * 0.68,
                  height: illustrationSize * 0.68,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: item.color,
                    boxShadow: [
                      BoxShadow(
                        color: item.color.withValues(alpha: 0.28),
                        blurRadius: 24,
                        offset: const Offset(0, 12),
                      ),
                    ],
                  ),
                  child: Icon(
                    item.icon,
                    color: Colors.white,
                    size: illustrationSize * 0.34,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 40),
            Text(
              title,
              textAlign: TextAlign.center,
              style: theme.textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.bold,
                color: const Color(0xFF242424),
              ),
            ),
            const SizedBox(height: 12),
            Text(
              description,
              textAlign: TextAlign.center,
              style: theme.textTheme.bodyLarge?.copyWith(
                height: 1.5,
                color: Colors.grey.shade600,
              ),
            ),
          ],
        );
      },
    );
  }
}

class _OnboardingItem {
  const _OnboardingItem({
    required this.icon,
    required this.titleKey,
    required this.descriptionKey,
    required this.color,
  });

  final IconData icon;
  final OnboardingTextKey titleKey;
  final OnboardingTextKey descriptionKey;
  final Color color;
}

enum OnboardingTextKey {
  discover,
  discoverDescription,
  delivery,
  deliveryDescription,
  enjoy,
  enjoyDescription,
}
