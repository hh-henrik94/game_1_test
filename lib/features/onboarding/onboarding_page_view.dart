import 'package:flutter/material.dart';
import 'package:buffalotrailslots/features/onboarding/models/onboarding_page_model.dart';
import 'package:buffalotrailslots/features/onboarding/widgets/onboarding_page_widget.dart';

/// PageView-based onboarding flow.
/// Handles navigation between onboarding pages.
class OnboardingPageView extends StatefulWidget {
  const OnboardingPageView({
    super.key,
    required this.pages,
    this.onComplete,
  });

  final List<OnboardingPageModel> pages;
  final VoidCallback? onComplete;

  @override
  State<OnboardingPageView> createState() => _OnboardingPageViewState();
}

class _OnboardingPageViewState extends State<OnboardingPageView> {
  late final PageController _pageController;
  int _currentPage = 0;

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _handleContinue() {
    if (_currentPage < widget.pages.length - 1) {
      // Move to next page
      _pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      // Onboarding complete
      widget.onComplete?.call();
    }
  }

  @override
  Widget build(BuildContext context) {
    return PageView.builder(
      controller: _pageController,
      onPageChanged: (index) {
        setState(() {
          _currentPage = index;
        });
      },
      itemCount: widget.pages.length,
      itemBuilder: (context, index) {
        return OnboardingPageWidget(
          pageModel: widget.pages[index],
          onContinue: _handleContinue,
          index: index,
          isActive: index == _currentPage,
        );
      },
    );
  }
}
