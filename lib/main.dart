import 'package:flutter/material.dart';
void main() {
  runApp(const FitNovaApp());
}

class FitNovaApp extends StatelessWidget {
  const FitNovaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'FitNova',
      home: const Dashboard(),
    );
  }
}

class Dashboard extends StatelessWidget {
  const Dashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF101820),
      appBar: AppBar(
        title: const Text('FITNOVA'),
        backgroundColor: const Color(0xFF172B24),
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Welcome Back!',
              style: TextStyle(
                color: Colors.white,
                fontSize: 26,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),
            const Text(
              'Your Fitness Dashboard',
              style: TextStyle(color: Colors.white70),
            ),
            const SizedBox(height: 25),

            fitnessCard('Daily Steps', '4500',
                Icons.directions_walk),

            fitnessCard('Calories Burned', '250 kcal',
                Icons.local_fire_department),

            fitnessCard('Water Intake', '3 Glasses',
                Icons.water_drop),

            fitnessCard('Workout Time', '30 Minutes',
                Icons.timer),

          ],
        ),
      ),
    );
  }

  Widget fitnessCard(String title, String value, IconData icon) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 15),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFF263C32),
        borderRadius: BorderRadius.circular(15),
      ),
      child: Row(
        children: [
          Icon(icon, color: Colors.greenAccent, size: 32),
          const SizedBox(width: 20),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title,
                  style: const TextStyle(
                    color: Colors.white70,
                    fontSize: 16,
                  )),
              Text(value,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 21,
                    fontWeight: FontWeight.bold,
                  )),
            ],
          ),
        ],
      ),
    );
  }
}