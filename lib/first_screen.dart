import 'package:flutter/material.dart';
import 'package:model_viewer_plus/model_viewer_plus.dart';

import 'PlanetDetailsScreen.dart';

class FirstScreen extends StatefulWidget {
  const FirstScreen({super.key});
  static const String routeName = "firstScreen";

  @override
  State<FirstScreen> createState() => _FirstScreenState();
}

class _FirstScreenState extends State<FirstScreen> {
  final PageController _pageController = PageController();
  int currentPlanetIndex = 0;

  final List<PlanetData> planets = [
    PlanetData(
      name: "Sun",
      image: "assets/images/sun.png",
      modelPath: "assets/3d/sun.glb",
      description: "Our Solar System's Star",
      distanceFromSun: "0 Km",
      lengthOfDay: "0 hours",
      orbitalPeriod: "0 Earth-Years",
      radius: "695700 Km",
      mass: "1.989 × 10³⁰ Kg",
      gravity: "274 m/s^2",
      surfaceArea: "6.09*10^12 Km^2",
      aboutText: "The Sun is the heart of our solar system, a massive ball of plasma that provides heat, light, and energy to everything within its gravitational pull. Its immense size and temperature are fueled by nuclear fusion, a process that combines hydrogen atoms into helium, releasing vast amounts of energy. The Sun's magnetic field, which is constantly changing, influences solar activity like sunspots and solar flares, affecting space weather and potentially disrupting Earth-based technologies.",
    ),
    PlanetData(
      name: "Mercury",
      image: "assets/images/mercury.png",
      modelPath: "assets/3d/mercury.glb",
      description: "The Closest Planet",
      distanceFromSun: "57,909,227 Km",
      lengthOfDay: "1,407.60 hours",
      orbitalPeriod: "0.24 Earth-Years",
      radius: "2,439.70 Km",
      mass: "3.301 × 10²³ Kg",
      gravity: "3.7 m/s²",
      surfaceArea: "7.48 × 10⁷ km²",
      aboutText: "The Sun is the heart of our solar system, a massive ball of plasma that provides heat, light, and energy to everything within its gravitational pull. Its immense size and temperature are fueled by nuclear fusion, a process that combines hydrogen atoms into helium, releasing vast amounts of energy. The Sun's magnetic field, which is constantly changing, influences solar activity like sunspots and solar flares, affecting space weather and potentially disrupting Earth-based technologies.",
    ),
    PlanetData(
      name: "Venus",
      image: "assets/images/venus.png",
      modelPath: "assets/3d/venus.glb",
      description: "Earth's Toxic Twin",
      distanceFromSun: "108,209,072 Km",
      lengthOfDay: "5,832.20 hours",
      orbitalPeriod: "0.62 Earth-Years",
      radius: "6,051.80 Km",
      mass: "4.867 × 10²⁴ Kg",
      gravity: "8.87 m/s²",
      surfaceArea: "4.60 × 10⁸ km²",
      aboutText: "Venus is often referred to as Earth's twin due to its similar size and composition. However, its thick atmosphere, composed primarily of carbon dioxide, traps heat, making it the hottest planet in our solar system. This greenhouse effect has created a hostile environment with temperatures hot enough to melt lead. Venus is also shrouded in a thick layer of sulfuric acid clouds, which reflect sunlight and give it a yellowish appearance."
    ),
    PlanetData(
      name: "Earth",
      image: "assets/images/earth.png",
      modelPath: "assets/3d/earth.glb",
      description: "Our Blur Marble",
      distanceFromSun: "149,598,026 Km",
      lengthOfDay: "23.93 hours",
      orbitalPeriod: "1 Earth-Years",
      radius: "6,051.80 Km",
      mass: "4.867 × 10²⁴ Kg",
      gravity: "9.81 m/s^2",
      surfaceArea: "5.10 × 10⁸ Km^2",
aboutText: "Earth is the only known planet in the universe that supports life. Its unique combination of factors, including liquid water, a breathable atmosphere, and a suitable distance from the Sun, has created the ideal conditions for the development of complex organisms. Earth's magnetic field protects it from harmful solar radiation, and its atmosphere helps to regulate temperature and weather patterns."
    ),
    PlanetData(
      name: "Mars",
      image: "assets/images/mars.png",
      modelPath: "assets/3d/mars.glb",
      description: "The Red Planet",
      distanceFromSun: "227,942,824 Km",
      lengthOfDay: "24.93 hours",
      orbitalPeriod: "1.88 Earth-Years",
      radius: "3,389.50 Km",
      mass: "6.39 × 10²³ Kg",
      gravity: "3.71 m/s^2",
      surfaceArea: "1.45 × 10⁸ Km^2",
      aboutText: "Mars, often called the Red Planet due to its reddish hue caused by iron oxide, is a cold, rocky world with a thin atmosphere. It has polar ice caps, ancient riverbeds, and evidence of past volcanic activity, suggesting that it once had a warmer, wetter climate. Mars is a prime target for exploration due to its potential for past or present life, and NASA's Perseverance rover is currently searching for signs of ancient microbial life on the planet's surface."
    ),
    PlanetData(
      name: "Jupiter",
      image: "assets/images/jupiter.png",
      modelPath: "assets/3d/jupiter.glb",
      description: "The Gas Giant",
      distanceFromSun: "778,547,660 Km",
      lengthOfDay: "9.92 hours",
      orbitalPeriod: "11.86 Earth-Years",
      radius: "69,911 Km",
      mass: "1.898 × 10²⁷ Kg",
      gravity: "24.79 m/s^2",
      surfaceArea: "6.21 × 10¹⁵ Km^2",
      aboutText: "Jupiter is the largest planet in our solar system, a gas giant composed primarily of hydrogen and helium. Its Great Red Spot, a massive storm that has been raging for centuries, is a testament to its turbulent atmosphere. Jupiter has a strong magnetic field and numerous moons, including Europa, which is believed to have a subsurface ocean that could potentially harbor life."
    ),
    PlanetData(
      name: "Saturn",
      image: "assets/images/saturn.png",
      modelPath: "assets/3d/saturn.glb",
      description: "The Ringed Planet",
      distanceFromSun: "1,426,666,422 Km",
      lengthOfDay: "10.66 hours",
      orbitalPeriod: "29.46 Earth-Years",
      radius: "58,232 Km",
      mass: "5.683 × 10²⁶ Kg",
      gravity: "10.44 m/s^2",
      surfaceArea: "4.27 × 10¹⁵ Km^2",
        aboutText: "Saturn is best known for its spectacular rings, which are composed of countless ice particles and rocks. It is a gas giant with a composition similar to Jupiter, but its rings and moons give it a distinct appearance. Saturn's largest moon, Titan, has a thick atmosphere and is the only known celestial body outside of Earth with liquid lakes and rivers."
    ),
    PlanetData(
      name: "Uranus",
      image: "assets/images/uranus.png",
      modelPath: "assets/3d/uranus.glb",
      description: "The Tilted Planet",
      distanceFromSun: "2,870,990,000 Km",
      lengthOfDay: "17.24 hours",
      orbitalPeriod: "84.01 Earth-Years",
      radius: "25,362 Km",
      mass: "8.681 × 10²⁵ Kg",
      gravity: "8.69 m/s^2",
      surfaceArea: "8.1 × 10¹⁵ Km^2",
      aboutText: "Uranus is an ice giant with a unique axial tilt, causing its seasons to be extreme. It is surrounded by faint rings and has numerous moons, including Miranda, known for its chaotic terrain. Uranus's atmosphere is composed primarily of hydrogen, helium, and methane, giving it a pale blue color."
    ),
    PlanetData(
      name: "Neptune",
      image: "assets/images/neptune.png",
      modelPath: "assets/3d/neptune.glb",
      description: "The Distant World",
      distanceFromSun: "4,498,252,900 Km",
      lengthOfDay: "16.11 hours",
      orbitalPeriod: "164.8 Earth-Years",
      radius: "24,622 Km",
      mass: "1.024 × 10²⁶ Kg",
      gravity: "11.15 m/s^2",
      surfaceArea: "7.65 × 10¹⁵ Km^2",
aboutText: "Neptune is the farthest planet from the Sun and is another ice giant. Its atmosphere is similar to Uranus, but it is a deeper blue color due to the presence of methane. Neptune has several moons, including Triton, which orbits the planet in a retrograde direction and is believed to be a captured Kuiper Belt object."
    ),
  ];

  @override
  void initState() {
    super.initState();
    _pageController.addListener(() {
      if (_pageController.hasClients && _pageController.page != null) {
        setState(() {
          currentPlanetIndex = _pageController.page!.round();
        });
      }
    });
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _navigateToPlanetDetails() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => PlanetDetailsScreen(planet: planets[currentPlanetIndex]),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFF0B1426),
              Color(0xFF080809),
              Color(0xFF080809),
            ],
          ),
        ),
        child: Stack(
          children: [
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              child: Image.asset(
                "assets/images/bg1.jpg",
                fit: BoxFit.cover,
                height: 300,
                color: Colors.black.withOpacity(0.5),
                colorBlendMode: BlendMode.dstATop,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    height: 300,
                    color: Colors.black.withOpacity(0.5),
                    child: const Center(
                      child: Text(
                        'Background image not found',
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                  );
                },
              ),
            ),
            SafeArea(
              child: Column(
                children: [
                  Container(
                    padding: const EdgeInsets.all(10),
                    child: const Column(
                      children: [
                        Text(
                          "Explore",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 10),
                      ],
                    ),
                  ),
                  Expanded(
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        PageView.builder(
                          controller: _pageController,
                          itemCount: planets.length,
                          onPageChanged: (index) {
                            setState(() {
                              currentPlanetIndex = index;
                            });
                          },
                          itemBuilder: (context, index) {
                            return Center(
                              child: Image.asset(
                                planets[index].image,
                                width: 342,
                                height: 339,
                                errorBuilder: (context, error, stackTrace) {
                                  return Container(
                                    width: 342,
                                    height: 339,
                                    decoration: BoxDecoration(
                                      color: Colors.grey.withOpacity(0.3),
                                      borderRadius: BorderRadius.circular(200),
                                    ),
                                    child: Center(
                                      child: Text(
                                        planets[index].name,
                                        style: const TextStyle(
                                          color: Colors.white,
                                          fontSize: 24,
                                        ),
                                      ),
                                    ),
                                  );
                                },
                              ),
                            );
                          },
                        ),
                        Positioned(
                          top: 70,
                          left: 2,
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                            child: const Text(
                              "Which planet\nwould you like to explore?",
                              textAlign: TextAlign.left,
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 24,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ),
                        Positioned(
                          bottom: 60,
                          child: Text(
                            planets[currentPlanetIndex].name,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 24,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                        Positioned(
                          left: 30,
                          bottom: 50,
                          child: GestureDetector(
                            onTap: () {
                              if (currentPlanetIndex > 0) {
                                _pageController.previousPage(
                                  duration: const Duration(milliseconds: 300),
                                  curve: Curves.easeInOut,
                                );
                              }
                            },
                            child: Container(
                              width: 50,
                              height: 50,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: Colors.red.withOpacity(0.8),
                              ),
                              child: const Icon(
                                Icons.arrow_back_ios,
                                color: Colors.white,
                                size: 20,
                              ),
                            ),
                          ),
                        ),
                        Positioned(
                          right: 30,
                          bottom: 50,
                          child: GestureDetector(
                            onTap: () {
                              if (currentPlanetIndex < planets.length - 1) {
                                _pageController.nextPage(
                                  duration: const Duration(milliseconds: 300),
                                  curve: Curves.easeInOut,
                                );
                              }
                            },
                            child: Container(
                              width: 50,
                              height: 50,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: Colors.red.withOpacity(0.8),
                              ),
                              child: const Icon(
                                Icons.arrow_forward_ios,
                                color: Colors.white,
                                size: 20,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(20),
                    child: GestureDetector(
                      onTap: _navigateToPlanetDetails,
                      child: Container(
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(vertical: 15),
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [Colors.red[600]!, Colors.red[800]!],
                          ),
                          borderRadius: BorderRadius.circular(25),
                        ),
                        child: Text(
                          "Explore ${planets[currentPlanetIndex].name}",
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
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

class PlanetData {
  final String name;
  final String image;
  final String modelPath;
  final String description;
  final String distanceFromSun;
  final String lengthOfDay;
  final String orbitalPeriod;
  final String radius;
  final String mass;
  final String gravity;
  final String surfaceArea;
  final String aboutText;

  PlanetData( {
    required this.name,
    required this.image,
    required this.modelPath,
    required this.description,
    required this.distanceFromSun,
    required this.lengthOfDay,
    required this.orbitalPeriod,
    required this.radius,
    required this.mass,
    required this.surfaceArea,
    required this.aboutText,
    required this.gravity,
  });
}

