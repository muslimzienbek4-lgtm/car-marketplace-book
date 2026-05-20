import 'package:flutter/material.dart';
import '../models/booking.dart';

class OrdersPage extends StatelessWidget {
  const OrdersPage({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Booking> bookings = Booking.samples;

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: bookings.length,
      itemBuilder: (context, index) {
        final booking = bookings[index];

        return Card(
          margin: const EdgeInsets.only(bottom: 12),
          child: ListTile(
            leading: const Icon(Icons.event_available),
            title: Text(booking.carName),
            subtitle: Text(
              '${booking.date} • ${booking.time}\nStatus: ${booking.status}',
            ),
            isThreeLine: true,
          ),
        );
      },
    );
  }
}