import 'package:flutter/material.dart';
import 'package:space_app_task/planet_screen.dart';
import 'app_color.dart';
class ExploreScreen extends StatefulWidget {
  static const String routeName = "explore screen";

  const ExploreScreen({super.key});

  @override
  State<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends State<ExploreScreen> {
  final PageController _pageController = PageController();
  int currentIndex = 0;

  final List<Map<String, String>> planets = [
    {"name": "Earth", "image": "assets/image/earth 1.png"},
    {"name": "mercury", "image": "assets/image/mercury.png"},
    {"name": "jupiter", "image": "assets/image/jupiter.png"},
  ];

  void _nextPlanet() {
    if (currentIndex < planets.length - 1) {
      setState(() {
        currentIndex++;
      });
      _pageController.jumpToPage(currentIndex);
    }
  }

  void _prevPlanet() {
    if (currentIndex > 0) {
      setState(() {
        currentIndex--;
      });
      _pageController.jumpToPage(currentIndex);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.black,
      body: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Stack(
              alignment: Alignment.center,
              children: [
                Image.asset(
                  'assets/image/Rectangle 4.png',
                  height: 200,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: const [
                    Text(
                      "Explore",
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: AppColor.white,
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(
                      "Which planet would you like to explore?",
                      style: TextStyle(fontSize: 16, color: AppColor.white),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ],
            ),

            Expanded(
              child: PageView.builder(
                controller: _pageController,
                onPageChanged: (index) {
                  setState(() {
                    currentIndex = index;
                  });
                },
                itemCount: planets.length,
                itemBuilder: (context, index) {
                  return Center(
                    child: Image.asset(
                      planets[index]["image"]!,
                      height: 250,
                      fit: BoxFit.contain,
                    ),
                  );
                },
              ),
            ),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Container(
                decoration: BoxDecoration(
                  color: AppColor.black,
                  borderRadius: BorderRadius.circular(30),
                  boxShadow: [BoxShadow(color: AppColor.white, blurRadius: 8)],
                ),
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    GestureDetector(
                      onTap: _prevPlanet,
                      child: CircleAvatar(
                        backgroundColor: AppColor.red,
                        child: const Icon(
                          Icons.arrow_back,
                          color: AppColor.white,
                        ),
                      ),
                    ),

                    Text(
                      planets[currentIndex]["name"]!,
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: AppColor.white,
                      ),
                    ),

                    GestureDetector(
                      onTap: _nextPlanet,
                      child: CircleAvatar(
                        backgroundColor: AppColor.red,
                        child: const Icon(
                          Icons.arrow_forward,
                          color: AppColor.white,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 20),

            Padding(
              padding: const EdgeInsets.all(16.0),
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size(double.infinity, 60),
                  backgroundColor: AppColor.red,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                ),
                onPressed: () {
                  Navigator.pushNamed(
                    context,
                    PlanetScreen.routeName,
                    arguments: planets[currentIndex]["name"],
                  );
                },
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Explore ${planets[currentIndex]["name"]!}",
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: AppColor.white,
                      ),
                    ),
                    const Icon(
                      Icons.arrow_forward,
                      color: AppColor.white,
                      size: 26,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
