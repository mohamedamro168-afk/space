import 'package:flutter/material.dart';
import '../../core/app_colors.dart';
import '../../models/planet.dart';
import '../widgets/space_header.dart';

class PlanetDetailsScreen extends StatelessWidget {
  const PlanetDetailsScreen({super.key, required this.planet});

  final Planet planet;

  @override
  Widget build(BuildContext context) {
    final specs = [
      ('Distance from Sun (km)', planet.distanceFromSun),
      ('Length of Day (hours)', planet.lengthOfDay),
      ('Orbital Period (Earth years)', planet.orbitalPeriod),
      ('Radius (km)', planet.radius),
      ('Mass (kg)', planet.mass),
      ('Gravity (m/s²)', planet.gravity),
      ('Surface Area (km²)', planet.surfaceArea),
    ];

    return Scaffold(
      backgroundColor: AppColors.black,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SpaceHeader(
              title: planet.name,
              subtitle: planet.title,
              showBackButton: true,
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 32),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: SizedBox(
                      height: 280,
                      child: Image.asset(planet.image, fit: BoxFit.contain),
                    ),
                  ),
                  const SizedBox(height: 24),
                  const Text(
                    'About',
                    style: TextStyle(
                      color: AppColors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    planet.about,
                    style: const TextStyle(
                      color: AppColors.grey,
                      fontSize: 15,
                      height: 1.55,
                    ),
                  ),
                  const SizedBox(height: 20),
                  for (final spec in specs)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: Text(
                        '${spec.$1} : ${spec.$2}',
                        style: const TextStyle(
                          color: AppColors.white,
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
