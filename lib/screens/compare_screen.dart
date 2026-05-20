import 'package:flutter/material.dart';
import '../models/car.dart';
import '../models/compare_manager.dart';

class CompareScreen extends StatelessWidget {
  const CompareScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cars = CompareManager.selectedCars;

    if (cars.length < 2) {
      return Scaffold(
        appBar: AppBar(
          title: const Text('Compare Cars'),
        ),
        body: const Center(
          child: Text(
            'Select 2 cars to compare',
            style: TextStyle(fontSize: 20),
          ),
        ),
      );
    }

    final Car car1 = cars[0];
    final Car car2 = cars[1];

    Widget buildRow(String label, String value1, String value2) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 10),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              flex: 2,
              child: Text(
                label,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
            Expanded(
              flex: 3,
              child: Text(value1),
            ),
            Expanded(
              flex: 3,
              child: Text(value2),
            ),
          ],
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Compare Cars'),
        actions: [
          IconButton(
            onPressed: () {
              CompareManager.clear();
              Navigator.pop(context);
            },
            icon: const Icon(Icons.delete_outline),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: Column(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(16),
                        child: Image.network(
                          car1.imageUrl,
                          height: 140,
                          fit: BoxFit.cover,
                          errorBuilder: (_, __, ___) => Container(
                            height: 140,
                            color: Colors.grey[300],
                            child: const Icon(Icons.directions_car, size: 40),
                          ),
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        car1.name,
                        textAlign: TextAlign.center,
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(16),
                        child: Image.network(
                          car2.imageUrl,
                          height: 140,
                          fit: BoxFit.cover,
                          errorBuilder: (_, __, ___) => Container(
                            height: 140,
                            color: Colors.grey[300],
                            child: const Icon(Icons.directions_car, size: 40),
                          ),
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        car2.name,
                        textAlign: TextAlign.center,
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),
            Expanded(
              child: ListView(
                children: [
                  buildRow('Price', '${car1.price} ₸', '${car2.price} ₸'),
                  buildRow('Year', '${car1.year}', '${car2.year}'),
                  buildRow('Mileage', '${car1.mileage} km', '${car2.mileage} km'),
                  buildRow('Transmission', car1.transmission, car2.transmission),
                  buildRow('Color', car1.color, car2.color),
                  buildRow('Brand', car1.brand, car2.brand),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}