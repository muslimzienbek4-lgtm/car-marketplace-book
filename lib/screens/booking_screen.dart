import 'package:flutter/material.dart';
import '../models/car.dart';

class BookingScreen extends StatefulWidget {
  const BookingScreen({
    super.key,
    required this.car,
  });

  final Car car;

  @override
  State<BookingScreen> createState() => _BookingScreenState();
}

class _BookingScreenState extends State<BookingScreen> {
  final _nameController = TextEditingController();
  final _phoneController = TextEditingController();

  DateTime? selectedDate;
  TimeOfDay? selectedTime;

  String selectedCity = 'Almaty';
  String contactMethod = 'Call';
  bool needCallback = false;

  final List<String> cities = ['Almaty', 'Astana', 'Shymkent', 'Karaganda'];

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  Future<void> pickDate() async {
    final date = await showDatePicker(
      context: context,
      initialDate: DateTime.now().add(const Duration(days: 1)),
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365)),
    );

    if (date != null) {
      setState(() {
        selectedDate = date;
      });
    }
  }

  Future<void> pickTime() async {
    final time = await showTimePicker(
      context: context,
      initialTime: const TimeOfDay(hour: 12, minute: 0),
    );

    if (time != null) {
      setState(() {
        selectedTime = time;
      });
    }
  }

  void submitBooking() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Booking Submitted'),
          content: Text(
            'Your test drive request for ${widget.car.name} has been submitted.',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('OK'),
            )
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final dateText = selectedDate == null
        ? 'Choose date'
        : '${selectedDate!.day}.${selectedDate!.month}.${selectedDate!.year}';

    final timeText = selectedTime == null
        ? 'Choose time'
        : selectedTime!.format(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Book Test Drive'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(
            widget.car.name,
            style: Theme.of(context).textTheme.headlineSmall,
          ),
          const SizedBox(height: 16),
          TextField(
            controller: _nameController,
            decoration: const InputDecoration(
              labelText: 'Full name',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 16),
          TextField(
            controller: _phoneController,
            decoration: const InputDecoration(
              labelText: 'Phone number',
              border: OutlineInputBorder(),
            ),
            keyboardType: TextInputType.phone,
          ),
          const SizedBox(height: 16),
          DropdownButtonFormField<String>(
            value: selectedCity,
            decoration: const InputDecoration(
              labelText: 'City',
              border: OutlineInputBorder(),
            ),
            items: cities.map((city) {
              return DropdownMenuItem(
                value: city,
                child: Text(city),
              );
            }).toList(),
            onChanged: (value) {
              setState(() {
                selectedCity = value!;
              });
            },
          ),
          const SizedBox(height: 16),
          Card(
            child: Column(
              children: [
                RadioListTile<String>(
                  value: 'Call',
                  groupValue: contactMethod,
                  title: const Text('Call'),
                  onChanged: (value) {
                    setState(() {
                      contactMethod = value!;
                    });
                  },
                ),
                RadioListTile<String>(
                  value: 'Message',
                  groupValue: contactMethod,
                  title: const Text('Message'),
                  onChanged: (value) {
                    setState(() {
                      contactMethod = value!;
                    });
                  },
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          ListTile(
            leading: const Icon(Icons.date_range),
            title: Text(dateText),
            trailing: ElevatedButton(
              onPressed: pickDate,
              child: const Text('Pick date'),
            ),
          ),
          ListTile(
            leading: const Icon(Icons.access_time),
            title: Text(timeText),
            trailing: ElevatedButton(
              onPressed: pickTime,
              child: const Text('Pick time'),
            ),
          ),
          SwitchListTile(
            title: const Text('Need callback'),
            value: needCallback,
            onChanged: (value) {
              setState(() {
                needCallback = value;
              });
            },
          ),
          const SizedBox(height: 16),
          FilledButton(
            onPressed: submitBooking,
            child: const Text('Submit booking'),
          ),
        ],
      ),
    );
  }
}