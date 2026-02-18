
import 'package:flutter/material.dart';
import 'package:flutter_application_1/common/custom_button.dart';
import 'package:flutter_application_1/features/LocationScreen.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import 'widgets/component_widget.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentIndex = 0;

  final List<Widget> _pages = [
    const ComponentWidget(
      title: "Discover the world, one journey at a time.",
      Description: "From hidden gems to iconic destinations, we make travel simple, inspiring, and unforgettable.",
      images: "assets/images/fly.png",
    ),
    const ComponentWidget(
      title: "Explore new horizons, one step at a time.",
      Description: "Every trip holds a story waiting to be lived. Let us guide you to experiences that inspire.",
      images: "assets/images/bech.png",
    ),
    const ComponentWidget(
      title: "See the beauty, one journey at a time.",
      Description: "Travel made simple and exciting—discover places you'll love and moments you'll never forget.",
      images: "assets/images/bort.png",
    ),
  ];

  void _onNext() {
    if (_currentIndex < _pages.length - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeInOut,
      );
    } else {
      _skip();
    }
  }

  void _skip() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const LocationScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFF0B0F3A), Color(0xFF0A1B4D)],
          ),
        ),
        child: Stack(
          children: [
            PageView.builder(
              controller: _pageController,
              itemCount: _pages.length,
              onPageChanged: (index) {
                setState(() => _currentIndex = index);
              },
              itemBuilder: (context, index) => _pages[index],
            ),
            Positioned(
              top: 50,
              right: 20,
              child: TextButton(
                onPressed: _skip,
                child: const Text("Skip", style: TextStyle(color: Colors.white70, fontSize: 18)),
              ),
            ),
            Positioned(
              left: 0,
              right: 0,
              bottom: 150,
              child: Center(
                child: SmoothPageIndicator(
                  controller: _pageController,
                  count: _pages.length,
                  effect: const WormEffect(
                    dotColor: Color(0xFFBA99FF),
                    activeDotColor: Color(0xFF5200FF),
                    dotHeight: 10,
                    dotWidth: 10,
                  ),
                ),
              ),
            ),
            Positioned(
              bottom: 50,
              left: 30,
              right: 30,
              child: CustomButton(
                text: _currentIndex == _pages.length - 1 ? "Next" : "Next",
                onTap: _onNext,
              ),
            ),
          ],
        ),
      ),
    );
  }
}