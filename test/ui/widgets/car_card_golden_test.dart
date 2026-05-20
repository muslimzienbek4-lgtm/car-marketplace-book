import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

class CarCard extends StatelessWidget {
  final String brand;
  final String model;
  final int price;

  const CarCard({
    super.key,
    required this.brand,
    required this.model,
    required this.price,
  });

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        body: Center(
          child: Card(
            child: ListTile(
              title: Text(brand),
              subtitle: Text(model),
              trailing: Text('$price ₸'),
            ),
          ),
        ),
      ),
    );
  }
}

void main() {
  testWidgets('CarCard golden test', (tester) async {
    await tester.pumpWidget(
      const CarCard(
        brand: 'Toyota',
        model: 'Camry',
        price: 12000000,
      ),
    );

    await expectLater(
      find.byType(CarCard),
      matchesGoldenFile('goldens/light_car_card.png'),
    );
  });
}