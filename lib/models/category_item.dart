class CategoryItem {
  final String title;
  final String imageUrl;
  final String subtitle;

  const CategoryItem({
    required this.title,
    required this.imageUrl,
    required this.subtitle,
  });

  static const List<CategoryItem> samples = [
    CategoryItem(
      title: 'Sedans',
      imageUrl:
      'https://images.unsplash.com/photo-1494976388531-d1058494cdd8?q=80&w=1000&auto=format&fit=crop',
      subtitle: 'City and family cars',
    ),
    CategoryItem(
      title: 'SUV',
      imageUrl:
      'https://images.unsplash.com/photo-1519641471654-76ce0107ad1b?q=80&w=1000&auto=format&fit=crop',
      subtitle: 'Large and practical',
    ),
    CategoryItem(
      title: 'Luxury',
      imageUrl:
      'https://images.unsplash.com/photo-1503376780353-7e6692767b70?q=80&w=1000&auto=format&fit=crop',
      subtitle: 'Premium segment',
    ),
    CategoryItem(
      title: 'Budget',
      imageUrl:
      'https://images.unsplash.com/photo-1502877338535-766e1452684a?q=80&w=1000&auto=format&fit=crop',
      subtitle: 'Affordable offers',
    ),
  ];
}