
import 'package:flutter/material.dart';
import 'app_color.dart';
class PlanetScreen extends StatelessWidget {
  const PlanetScreen({super.key});
  static const String routeName = " Planet Screen";

  @override
  Widget build(BuildContext context) {

    final String selectedPlanetName = ModalRoute.of(context)!.settings.arguments as String;

    late String title;
    late String subtitle;
    late String imagePath;
    late String about;
    late Map<String, String> info;


    if (selectedPlanetName == "Earth") {
      title = "Earth";
      subtitle = "Earth: Our Blue Marble";
      imagePath = "assets/image/earth 1.png";
      about =
      "Earth is the only known planet in the universe that supports life. Its unique combination of factors, including liquid water, a breathable atmosphere, and a suitable distance from the Sun, has created the ideal conditions for the development of complex organisms. Earth's magnetic field protects it from harmful solar radiation, and its atmosphere helps to regulate temperature and weather patterns.";
      info = {
        "Distance from Sun (km):": "149,598,026",
        "Length of Day (hours):": "23.93",
        "Orbital Period (years):": "1",
        "Radius (km):": "6371",
        "Mass (kg):": "5.972 × 10^24",
        "Gravity (m/s²):": "9.81",
      };
    } else if (selectedPlanetName == "mercury") {
      title = "Mercury";
      subtitle = "Mercury: The Closest Planet";
      imagePath = "assets/image/mercury.png";
      about =
      "Mercury is the smallest planet in our solar system and the closest to the Sun. Its surface is covered with craters, and it has almost no atmosphere to trap heat, causing extreme temperature variations between day and night.";
      info = {
        "Distance from Sun (km):": "57,909,227",
        "Length of Day (hours):": "1,407.60",
        "Orbital Period (years):": "0.24",
        "Radius (km):": "2,439.70",
        "Mass (kg):": "3.301 × 10^23",
        "Gravity (m/s²):": "3.7",
      };
    } else if (selectedPlanetName == "jupiter") {
      title = "Jupiter";
      subtitle = "Jupiter: The Gas Giant";
      imagePath = "assets/image/jupiter.png";
      about =
      "Jupiter is the largest planet in our solar system, a gas giant composed primarily of hydrogen and helium. Its Great Red Spot, a massive storm that has been raging for centuries, is a testament to its turbulent atmosphere. Jupiter has a strong magnetic field and numerous moons, including Europa, which is believed to have a subsurface ocean that could potentially harbor life.";
      info = {
        "Distance from Sun (km):": "778,547,669",
        "Length of Day (hours):": "9.92",
        "Orbital Period (years):": "11.86",
        "Radius (km):": "69,911",
        "Mass (kg):": "1.898 × 10^27",
        "Gravity (m/s²):": "24.79",
      };
    }

    return Scaffold(
      backgroundColor: AppColor.black,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                Image.asset(
                  'assets/image/Rectangle 4.png',
                  height: 200,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
                SafeArea(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 10,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        GestureDetector(
                          onTap: () {

                            Navigator.pop(context);
                          },
                          child: Container(
                            decoration: const BoxDecoration(
                              color: AppColor.black,
                              shape: BoxShape.circle,
                            ),
                            padding: const EdgeInsets.all(8),
                            child: const Icon(
                              Icons.arrow_back,
                              color: AppColor.white,
                            ),
                          ),
                        ),
                        const SizedBox(height: 30),
                        Text(
                          title,
                          style: const TextStyle(
                            color: AppColor.white,
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          subtitle,
                          style: const TextStyle(color: AppColor.white, fontSize: 16),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            if (imagePath.isNotEmpty) Center(child: Image.asset(imagePath, height: 400)),
            const SizedBox(height: 20),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.0),
              child: Text(
                "About",
                style: TextStyle(
                  color: AppColor.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const SizedBox(height: 10),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Text(
                about,
                style: const TextStyle(
                  color: AppColor.white,
                  fontSize: 14,
                  height: 1.5,
                ),
              ),
            ),
            const SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: info.entries.map((entry) {
                  return InfoText(title: entry.key, value: entry.value);
                }).toList(),
              ),
            ),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}


class InfoText extends StatelessWidget {
  final String title;
  final String value;

  const InfoText({super.key, required this.title, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6.0),
      child: RichText(
        text: TextSpan(
          children: [
            TextSpan(
              text: "$title ",
              style: const TextStyle(
                color: AppColor.white,
                fontSize: 14,
                fontWeight: FontWeight.bold,
              ),
            ),
            TextSpan(
              text: value,
              style: const TextStyle(color: Colors.white70, fontSize: 14),
            ),
          ],
        ),
      ),
    );
  }
}