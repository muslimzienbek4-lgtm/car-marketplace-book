import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../models/car.dart';
import '../models/car_repository.dart';
import '../models/favorites_manager.dart';
import '../models/recently_viewed_manager.dart';

class CarDetailScreen extends StatefulWidget {
  const CarDetailScreen({
    super.key,
    required this.car,
  });

  final Car car;

  @override
  State<CarDetailScreen> createState() => _CarDetailScreenState();
}

class _CarDetailScreenState extends State<CarDetailScreen> {
  double loanYears = 3;

  @override
  void initState() {
    super.initState();
    RecentlyViewedManager.addCar(widget.car);
  }

  void toggleFavorite() {
    FavoritesManager.toggleFavorite(widget.car);

    final isFav = FavoritesManager.isFavorite(widget.car);

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          isFav
              ? '${widget.car.name} added to favorites'
              : '${widget.car.name} removed from favorites',
        ),
        duration: const Duration(seconds: 1),
      ),
    );
  }

  void showSellerActions() {
    final isFavorite = FavoritesManager.isFavorite(widget.car);

    showModalBottomSheet(
      context: context,
      builder: (context) {
        return SafeArea(
          child: Wrap(
            children: [
              ListTile(
                leading: const Icon(Icons.call),
                title: const Text('Call seller'),
                onTap: () => Navigator.pop(context),
              ),
              ListTile(
                leading: const Icon(Icons.message),
                title: const Text('Message seller'),
                onTap: () {
                  Navigator.pop(context);
                  context.push('/chat', extra: widget.car);
                },
              ),
              ListTile(
                leading: const Icon(Icons.favorite),
                title: Text(
                  isFavorite ? 'Remove from favorites' : 'Add to favorites',
                ),
                onTap: () {
                  Navigator.pop(context);
                  toggleFavorite();
                },
              ),
              ListTile(
                leading: const Icon(Icons.place),
                title: const Text('View location'),
                onTap: () {
                  Navigator.pop(context);
                  context.push('/map', extra: widget.car);
                },
              ),
              ListTile(
                leading: const Icon(Icons.directions_car),
                title: const Text('Book test drive'),
                onTap: () {
                  Navigator.pop(context);
                  context.push('/booking', extra: widget.car);
                },
              ),
            ],
          ),
        );
      },
    );
  }

  void shareCar() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Share link copied for ${widget.car.name}'),
        duration: const Duration(seconds: 1),
      ),
    );
  }

  Widget buildTrimCard(String title, String subtitle) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: const Icon(Icons.car_repair_outlined),
        title: Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final car = widget.car;
    final monthlyPayment = (car.price / (loanYears * 12)).round();
    final similarCars = CarRepository.cars
        .where((c) => c.brand == car.brand && c.id != car.id)
        .toList();

    return Scaffold(
      appBar: AppBar(
        title: Text(car.name),
        actions: [
          IconButton(
            onPressed: shareCar,
            icon: const Icon(Icons.share_outlined),
          ),
          StreamBuilder<List<Car>>(
            stream: FavoritesManager.favoritesStream,
            builder: (context, snapshot) {
              final favorites = snapshot.data ?? [];
              final isFavorite =
              favorites.any((c) => c.id == widget.car.id);

              return IconButton(
                onPressed: toggleFavorite,
                icon: Icon(
                  isFavorite ? Icons.favorite : Icons.favorite_border,
                  color: isFavorite ? Colors.red : null,
                ),
              );
            },
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () async {
          await Future.delayed(const Duration(seconds: 1));
          setState(() {});
        },
        child: ListView(
          children: [
            GestureDetector(
              onDoubleTap: toggleFavorite,
              onLongPress: showSellerActions,
              child: Image.network(
                car.imageUrl,
                height: 260,
                width: double.infinity,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    height: 260,
                    color: Colors.grey[300],
                    child: const Center(
                      child: Icon(Icons.directions_car, size: 50),
                    ),
                  );
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Text(
                car.name,
                style: Theme.of(context).textTheme.headlineSmall,
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  Text(
                    '${car.price} ₸',
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Theme.of(context).colorScheme.primary,
                    ),
                  ),
                  const SizedBox(width: 10),
                  if (car.oldPrice != null)
                    Text(
                      '${car.oldPrice} ₸',
                      style: const TextStyle(
                        fontSize: 18,
                        decoration: TextDecoration.lineThrough,
                        color: Colors.grey,
                      ),
                    ),
                ],
              ),
            ),
            if (car.oldPrice != null)
              const Padding(
                padding: EdgeInsets.fromLTRB(16, 8, 16, 0),
                child: Row(
                  children: [
                    Icon(Icons.arrow_downward, color: Colors.green, size: 18),
                    SizedBox(width: 6),
                    Text(
                      'Price dropped!',
                      style: TextStyle(
                        color: Colors.green,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
              child: Row(
                children: [
                  const Icon(Icons.star, color: Colors.amber),
                  const SizedBox(width: 6),
                  Text(
                    '${car.rating} (${car.reviews} reviews)',
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            ListTile(
              leading: const Icon(Icons.calendar_today),
              title: const Text('Year'),
              subtitle: Text('${car.year}'),
            ),
            ListTile(
              leading: const Icon(Icons.speed),
              title: const Text('Mileage'),
              subtitle: Text('${car.mileage} km'),
            ),
            ListTile(
              leading: const Icon(Icons.settings),
              title: const Text('Transmission'),
              subtitle: Text(car.transmission),
            ),
            ListTile(
              leading: const Icon(Icons.palette),
              title: const Text('Color'),
              subtitle: Text(car.color),
            ),
            ListTile(
              leading: const Icon(Icons.storefront),
              title: const Text('Seller'),
              subtitle: Text(car.sellerName),
            ),
            ListTile(
              leading: const Icon(Icons.place),
              title: const Text('Location'),
              subtitle: Text(car.location),
              trailing: TextButton(
                onPressed: () {
                  context.push('/map', extra: car);
                },
                child: const Text('View'),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Text(car.description),
            ),
            const Padding(
              padding: EdgeInsets.fromLTRB(16, 8, 16, 0),
              child: Text(
                'Menu',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: car.trims.map((trim) {
                  return buildTrimCard(
                    trim['title'] ?? '',
                    trim['desc'] ?? '',
                  );
                }).toList(),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Text('Loan term: ${loanYears.round()} years'),
            ),
            Slider(
              min: 1,
              max: 7,
              divisions: 6,
              value: loanYears,
              onChanged: (value) {
                setState(() {
                  loanYears = value;
                });
              },
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Text(
                'Monthly payment: $monthlyPayment ₸',
                style: const TextStyle(fontSize: 18),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: FilledButton.icon(
                onPressed: showSellerActions,
                icon: const Icon(Icons.contact_phone),
                label: const Text('Contact Seller'),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
              child: OutlinedButton.icon(
                onPressed: () {
                  context.push('/chat', extra: car);
                },
                icon: const Icon(Icons.chat_bubble_outline),
                label: const Text('Chat with seller'),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
              child: OutlinedButton.icon(
                onPressed: () {
                  context.push('/booking', extra: car);
                },
                icon: const Icon(Icons.event),
                label: const Text('Book Test Drive'),
              ),
            ),
            if (similarCars.isNotEmpty) ...[
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
                child: Text(
                  'You may also like',
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
              ),
              SizedBox(
                height: 120,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: similarCars.length,
                  itemBuilder: (context, index) {
                    final item = similarCars[index];
                    return GestureDetector(
                      onTap: () {
                        context.push('/car/${item.id}');
                      },
                      child: Container(
                        width: 220,
                        margin: const EdgeInsets.only(
                          left: 16,
                          right: 4,
                          bottom: 12,
                        ),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(18),
                          color: Theme.of(context)
                              .colorScheme
                              .surfaceContainerHighest,
                        ),
                        child: Row(
                          children: [
                            ClipRRect(
                              borderRadius: const BorderRadius.horizontal(
                                left: Radius.circular(18),
                              ),
                              child: Image.network(
                                item.imageUrl,
                                width: 90,
                                height: 120,
                                fit: BoxFit.cover,
                                errorBuilder: (_, __, ___) => Container(
                                  width: 90,
                                  height: 120,
                                  color: Colors.grey[300],
                                  child: const Icon(Icons.directions_car),
                                ),
                              ),
                            ),
                            Expanded(
                              child: Padding(
                                padding: const EdgeInsets.all(10),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      item.name,
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                      style: const TextStyle(
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    const SizedBox(height: 6),
                                    Text(
                                      '${item.price} ₸',
                                      style: TextStyle(
                                        color: Theme.of(context)
                                            .colorScheme
                                            .primary,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
            const SizedBox(height: 12),
          ],
        ),
      ),
    );
  }
}