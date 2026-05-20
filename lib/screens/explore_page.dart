import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../models/activity_item.dart';
import '../models/app_settings.dart';
import '../models/car.dart';
import '../models/car_repository.dart';
import '../models/category_item.dart';
import '../models/compare_manager.dart';
import '../models/recently_viewed_manager.dart';
import '../widgets/activity_card.dart';
import '../widgets/car_card.dart';
import '../widgets/category_card.dart';

class ExplorePage extends StatefulWidget {
  const ExplorePage({super.key});

  @override
  State<ExplorePage> createState() => _ExplorePageState();
}

class _ExplorePageState extends State<ExplorePage> {
  String selectedBrand = 'All';
  double maxPrice = 30000000;
  String searchQuery = '';
  String sortBy = 'Default';
  bool isLoaded = false;

  final List<String> brands = [
    'All',
    'Toyota',
    'Hyundai',
    'BMW',
    'Kia',
  ];

  final List<String> sortOptions = [
    'Default',
    'Price ↑',
    'Price ↓',
    'Year',
  ];

  @override
  void initState() {
    super.initState();
    loadFilters();
  }

  Future<void> loadFilters() async {
    selectedBrand = await AppSettings.loadSelectedBrand();
    maxPrice = await AppSettings.loadMaxPrice();
    sortBy = await AppSettings.loadSortBy();

    if (!mounted) return;
    setState(() {
      isLoaded = true;
    });
  }

  void refreshPage() {
    setState(() {});
  }

  Future<void> updateBrand(String brand) async {
    await AppSettings.saveSelectedBrand(brand);
    setState(() {
      selectedBrand = brand;
    });
  }

  Future<void> updateMaxPrice(double value) async {
    await AppSettings.saveMaxPrice(value);
    setState(() {
      maxPrice = value;
    });
  }

  Future<void> updateSortBy(String value) async {
    await AppSettings.saveSortBy(value);
    setState(() {
      sortBy = value;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (!isLoaded) {
      return const Center(child: CircularProgressIndicator());
    }

    final filteredCars = CarRepository.cars.where((car) {
      final matchesBrand = selectedBrand == 'All' || car.brand == selectedBrand;
      final matchesPrice = car.price <= maxPrice;
      final matchesSearch =
          car.name.toLowerCase().contains(searchQuery.toLowerCase()) ||
              car.brand.toLowerCase().contains(searchQuery.toLowerCase());

      return matchesBrand && matchesPrice && matchesSearch;
    }).toList();

    if (sortBy == 'Price ↑') {
      filteredCars.sort((a, b) => a.price.compareTo(b.price));
    } else if (sortBy == 'Price ↓') {
      filteredCars.sort((a, b) => b.price.compareTo(a.price));
    } else if (sortBy == 'Year') {
      filteredCars.sort((a, b) => b.year.compareTo(a.year));
    }

    final featuredCars = filteredCars.where((car) => car.isFeatured).toList();
    final recentCars = RecentlyViewedManager.recentCars;

    return RefreshIndicator(
      onRefresh: () async {
        await Future.delayed(const Duration(seconds: 1));
        setState(() {});
      },
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          TextField(
            onChanged: (value) {
              setState(() {
                searchQuery = value;
              });
            },
            decoration: InputDecoration(
              hintText: 'Search cars...',
              prefixIcon: const Icon(Icons.search),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(18),
              ),
            ),
          ),
          const SizedBox(height: 16),
          Text(
            'Brand Filter',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 8),
          SizedBox(
            height: 44,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: brands.length,
              itemBuilder: (context, index) {
                final brand = brands[index];
                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: ChoiceChip(
                    label: Text(brand),
                    selected: selectedBrand == brand,
                    onSelected: (_) {
                      updateBrand(brand);
                    },
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 12),
          Text(
            'Maximum Price: ${maxPrice.round()} ₸',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          Slider(
            min: 5000000,
            max: 30000000,
            divisions: 25,
            value: maxPrice,
            onChanged: (value) {
              updateMaxPrice(value);
            },
          ),
          const SizedBox(height: 12),
          DropdownButtonFormField<String>(
            value: sortBy,
            decoration: InputDecoration(
              labelText: 'Sort by',
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16),
              ),
            ),
            items: sortOptions.map((item) {
              return DropdownMenuItem(
                value: item,
                child: Text(item),
              );
            }).toList(),
            onChanged: (value) {
              if (value != null) {
                updateSortBy(value);
              }
            },
          ),
          const SizedBox(height: 16),
          if (CompareManager.selectedCars.isNotEmpty)
            Card(
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        'Selected for compare: ${CompareManager.selectedCars.length}/2',
                        style: const TextStyle(fontWeight: FontWeight.w600),
                      ),
                    ),
                    TextButton(
                      onPressed: () {
                        CompareManager.clear();
                        setState(() {});
                      },
                      child: const Text('Clear'),
                    ),
                    FilledButton(
                      onPressed: CompareManager.selectedCars.length == 2
                          ? () {
                        context.push('/compare');
                      }
                          : null,
                      child: const Text('Compare'),
                    ),
                  ],
                ),
              ),
            ),
          const SizedBox(height: 8),
          Text(
            'Cars near me',
            style: Theme.of(context).textTheme.headlineSmall,
          ),
          const SizedBox(height: 12),
          if (featuredCars.isEmpty)
            Container(
              padding: const EdgeInsets.all(24),
              alignment: Alignment.center,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(18),
                color: Theme.of(context).colorScheme.surfaceContainerHighest,
              ),
              child: const Text(
                'No cars found',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
              ),
            )
          else
            SizedBox(
              height: 320,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: featuredCars.length,
                itemBuilder: (context, index) {
                  final car = featuredCars[index];
                  return SizedBox(
                    width: 260,
                    child: Padding(
                      padding: const EdgeInsets.only(right: 12),
                      child: CarCard(
                        car: car,
                        onTap: () {
                          context.push('/car/${car.id}');
                        },
                        onRefresh: refreshPage,
                      ),
                    ),
                  );
                },
              ),
            ),
          const SizedBox(height: 20),
          if (recentCars.isNotEmpty) ...[
            Text(
              'Recently Viewed',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 12),
            SizedBox(
              height: 320,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: recentCars.length,
                itemBuilder: (context, index) {
                  final car = recentCars[index];
                  return SizedBox(
                    width: 260,
                    child: Padding(
                      padding: const EdgeInsets.only(right: 12),
                      child: CarCard(
                        car: car,
                        onTap: () {
                          context.push('/car/${car.id}');
                        },
                        onRefresh: refreshPage,
                      ),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 20),
          ],
          Text(
            'Market Activity',
            style: Theme.of(context).textTheme.headlineSmall,
          ),
          const SizedBox(height: 12),
          SizedBox(
            height: 110,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: ActivityItem.samples.length,
              itemBuilder: (context, index) {
                final item = ActivityItem.samples[index];
                return SizedBox(
                  width: 290,
                  child: Padding(
                    padding: const EdgeInsets.only(right: 12),
                    child: ActivityCard(item: item),
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 20),
          Text(
            'Categories',
            style: Theme.of(context).textTheme.headlineSmall,
          ),
          const SizedBox(height: 12),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: CategoryItem.samples.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 1.0,
            ),
            itemBuilder: (context, index) {
              final category = CategoryItem.samples[index];
              return CategoryCard(category: category);
            },
          ),
        ],
      ),
    );
  }
}