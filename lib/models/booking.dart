class Booking {
  final String carName;
  final String date;
  final String time;
  final String status;

  const Booking({
    required this.carName,
    required this.date,
    required this.time,
    required this.status,
  });

  static const List<Booking> samples = [
    Booking(
      carName: 'Toyota Camry 70',
      date: '25 April 2026',
      time: '14:00',
      status: 'Confirmed',
    ),
    Booking(
      carName: 'BMW X5',
      date: '27 April 2026',
      time: '11:30',
      status: 'Pending',
    ),
  ];
}