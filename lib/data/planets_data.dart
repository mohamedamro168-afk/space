import '../core/app_assets.dart';
import '../models/planet.dart';
const List<Planet> planets = [
  Planet(
    name: 'Sun',
    title: 'Sun: The Heart of Our Solar System',
    image: AppAssets.sun,
    about:
        'The Sun is the star at the center of our Solar System. It is a nearly '
        'perfect sphere of hot plasma, heated to incandescence by nuclear '
        'fusion reactions in its core, radiating the energy that makes life on '
        'Earth possible.',
    distanceFromSun: '0',
    lengthOfDay: '609.12',
    orbitalPeriod: '230,000,000',
    radius: '696,340',
    mass: '1.989 × 10³⁰',
    gravity: '274',
    surfaceArea: '6.09 × 10¹²',
  ),
  Planet(
    name: 'Mercury',
    title: 'Mercury: The Closest Planet',
    image: AppAssets.mercury,
    about:
        'Mercury is the smallest planet in our Solar System and the closest to '
        'the Sun. Its cratered surface experiences extreme temperature swings '
        'between scorching days and freezing nights because it lacks a thick '
        'atmosphere to trap heat.',
    distanceFromSun: '57,909,227',
    lengthOfDay: '1,407.60',
    orbitalPeriod: '0.24',
    radius: '2,439.7',
    mass: '3.301 × 10²³',
    gravity: '3.7',
    surfaceArea: '7.48 × 10⁷',
  ),
  Planet(
    name: 'Venus',
    title: 'Venus: Earth\'s Fiery Twin',
    image: AppAssets.venus,
    about:
        'Venus is the second planet from the Sun and the hottest planet in our '
        'Solar System. Its dense carbon dioxide atmosphere creates a runaway '
        'greenhouse effect, making its surface hot enough to melt lead.',
    distanceFromSun: '108,209,475',
    lengthOfDay: '5,832.50',
    orbitalPeriod: '0.62',
    radius: '6,051.8',
    mass: '4.867 × 10²⁴',
    gravity: '8.87',
    surfaceArea: '4.60 × 10⁸',
  ),
  Planet(
    name: 'Earth',
    title: 'Earth: Our Blue Marble',
    image: AppAssets.earth,
    about:
        'Earth is the only known planet in the universe that supports life. Its '
        'unique combination of factors, including liquid water, a breathable '
        'atmosphere, and a suitable distance from the Sun, has created the '
        'ideal conditions for the development of complex organisms. Earth\'s '
        'magnetic field protects it from harmful solar radiation, and its '
        'atmosphere helps to regulate temperature and weather patterns.',
    distanceFromSun: '149598026',
    lengthOfDay: '23.93',
    orbitalPeriod: '1',
    radius: '6371',
    mass: '5.972 × 10²⁴',
    gravity: '9.81',
    surfaceArea: '5.10 × 10⁸',
  ),
  Planet(
    name: 'Mars',
    title: 'Mars: The Red Planet',
    image: AppAssets.mars,
    about:
        'Mars is the fourth planet from the Sun, known for its rusty red '
        'appearance caused by iron oxide dust. Home to Olympus Mons and '
        'Valles Marineris, it is a cold desert world with a thin atmosphere.',
    distanceFromSun: '227,943,824',
    lengthOfDay: '24.62',
    orbitalPeriod: '1.88',
    radius: '3,389.5',
    mass: '6.417 × 10²³',
    gravity: '3.71',
    surfaceArea: '1.45 × 10⁸',
  ),
  Planet(
    name: 'Jupiter',
    title: 'Jupiter: King of the Planets',
    image: AppAssets.jupiter,
    about:
        'Jupiter is the largest planet in our Solar System. Its vivid bands of '
        'clouds and the Great Red Spot—a giant storm larger than Earth—are '
        'driven by rapid rotation and deep atmospheric turbulence.',
    distanceFromSun: '778,340,821',
    lengthOfDay: '9.93',
    orbitalPeriod: '11.86',
    radius: '69,911',
    mass: '1.898 × 10²⁷',
    gravity: '24.79',
    surfaceArea: '6.14 × 10¹⁰',
  ),
  Planet(
    name: 'Saturn',
    title: 'Saturn: Jewel of the Solar System',
    image: AppAssets.saturn,
    about:
        'Saturn is the sixth planet from the Sun, celebrated for its dazzling '
        'system of icy rings. Although it is the second-largest planet, Saturn '
        'has an average density lower than that of liquid water.',
    distanceFromSun: '1,426,666,422',
    lengthOfDay: '10.70',
    orbitalPeriod: '29.45',
    radius: '58,232',
    mass: '5.683 × 10²⁶',
    gravity: '10.44',
    surfaceArea: '4.27 × 10¹⁰',
  ),
  Planet(
    name: 'Uranus',
    title: 'Uranus: The Tilted Ice Giant',
    image: AppAssets.uranus,
    about:
        'Uranus is the seventh planet from the Sun and rotates nearly on its '
        'side with an axial tilt of about 98 degrees, producing extreme '
        'seasons that last over two decades each.',
    distanceFromSun: '2,870,658,186',
    lengthOfDay: '17.24',
    orbitalPeriod: '84.02',
    radius: '25,362',
    mass: '8.681 × 10²⁵',
    gravity: '8.87',
    surfaceArea: '8.12 × 10⁹',
  ),
  Planet(
    name: 'Neptune',
    title: 'Neptune: The Windy Blue World',
    image: AppAssets.neptune,
    about:
        'Neptune is the eighth and farthest known planet from the Sun. Dark, '
        'cold, and whipped by supersonic winds, its deep blue color comes from '
        'methane gas in its upper atmosphere.',
    distanceFromSun: '4,498,396,441',
    lengthOfDay: '16.11',
    orbitalPeriod: '164.8',
    radius: '24,622',
    mass: '1.024 × 10²⁶',
    gravity: '11.15',
    surfaceArea: '7.62 × 10⁹',
  ),
];
