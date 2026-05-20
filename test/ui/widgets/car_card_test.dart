import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

class CarCard extends StatelessWidget {
  final String brand;
  final String model;
  final int price;
  final VoidCallback onTap;

  const CarCard({
    super.key,
    required this.brand,
    required this.model,
    required this.price,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        title: Text(brand),
        subtitle: Text(model),
        trailing: Text('$price ₸'),
        onTap: onTap,
      ),
    );
  }
}

Widget buildTestableWidget(Widget child) {
  return MaterialApp(
    home: Scaffold(
      body: child,
    ),
  );
}

void main() {
  group('CarCard widget tests', () {
    testWidgets('displays car information', (tester) async {
      await tester.pumpWidget(
        buildTestableWidget(
          CarCard(
            brand: 'Toyota',
            model: 'Camry',
            price: 12000000,
            onTap: () {},
          ),
        ),
      );

      expect(find.text('Toyota'), findsOneWidget);
      expect(find.text('Camry'), findsOneWidget);
      expect(find.text('12000000 ₸'), findsOneWidget);
    });

    testWidgets('calls onTap when tapped', (tester) async {
      var tapped = false;

      await tester.pumpWidget(
        buildTestableWidget(
          CarCard(
            brand: 'BMW',
            model: 'X5',
            price: 35000000,
            onTap: () {
              tapped = true;
            },
          ),
        ),
      );

      await tester.tap(find.byType(ListTile));
      await tester.pump();

      expect(tapped, true);
    });
  });
}