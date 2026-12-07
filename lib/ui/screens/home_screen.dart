import 'package:flutter/material.dart';
import '../../core/app_colors.dart';
import '../../data/planets_data.dart';
import '../widgets/explore_button.dart';
import '../widgets/space_header.dart';
import 'planet_details_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  static const int _initialPage = 3; // Earth

  late final PageController _pageController;
  int _currentIndex = _initialPage;

  @override
  void initState() {
    super.initState();
    _pageController = PageController(initialPage: _initialPage);
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _goToPage(int index) {
    final target = (index % planets.length + planets.length) % planets.length;
    _pageController.animateToPage(
      target,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeOutCubic,
    );
  }

  @override
  Widget build(BuildContext context) {
    final planet = planets[_currentIndex];

    return Scaffold(
      backgroundColor: AppColors.black,
      body: Column(
        children: [
          const SpaceHeader(
            title: 'Explore',
            subtitle: 'Which planet\nwould you like to explore?',
          ),
          Expanded(
            child: PageView.builder(
              controller: _pageController,
              itemCount: planets.length,
              onPageChanged: (index) => setState(() => _currentIndex = index),
              itemBuilder: (_, index) {
                return Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 28,
                    vertical: 16,
                  ),
                  child: Image.asset(planets[index].image, fit: BoxFit.contain),
                );
              },
            ),
          ),
          SafeArea(
            top: false,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _ArrowCircleButton(
                        icon: Icons.arrow_back_rounded,
                        onPressed: () => _goToPage(_currentIndex - 1),
                      ),
                      Text(
                        planet.name,
                        style: const TextStyle(
                          color: AppColors.white,
                          fontSize: 24,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      _ArrowCircleButton(
                        icon: Icons.arrow_forward_rounded,
                        onPressed: () => _goToPage(_currentIndex + 1),
                      ),
                    ],
                  ),
                  const SizedBox(height: 28),
                  ExploreButton(
                    label: 'Explore ${planet.name}',
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute<void>(
                          builder: (_) => PlanetDetailsScreen(planet: planet),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ArrowCircleButton extends StatelessWidget {
  const _ArrowCircleButton({required this.icon, required this.onPressed});

  final IconData icon;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 44,
      height: 44,
      child: IconButton(
        onPressed: onPressed,
        style: IconButton.styleFrom(
          backgroundColor: AppColors.red,
          foregroundColor: AppColors.white,
        ),
        icon: Icon(icon, size: 22),
      ),
    );
  }
}
